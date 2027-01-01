package com.resamp.game;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.format.Formatter;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONException;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

// what the icon opens: the servers, the nick, the settings, the last log. the game has a process of its own
public class LauncherActivity extends Activity {
    private static final int TAB_SAVED = 0;
    private static final int TAB_INTERNET = 1;
    private static final int TAB_SETTINGS = 2;
    private static final int TAB_LOG = 3;

    private static final int PICK_FOLDER = 1;
    private static final int UPDATE_INTERVAL = 2000;
    private static final long INTERNET_LIFETIME = 60000;            // the list is loaded anew after it
    private static final String NICK = "nick";
    private static final String TAB = "tab";
    private static final String PICKING = "picking";
    // sa-mp's own rule
    private static final String NICK_PATTERN = "[0-9A-Za-z\\[\\]()$@._=]{3,20}";

    private final Handler handler = new Handler(Looper.getMainLooper());
    private SharedPreferences preferences;
    private ServerLists lists;
    private ServerQuery query;

    private List<Server> internet = new ArrayList<>();
    private long internetLoaded;
    private boolean loadingInternet;
    private String filter = "";

    private int tab;
    private final TextView[] tabs = new TextView[4];
    private final View[] pages = new View[4];
    private EditText nick;
    private LinearLayout banner;
    private TextView bannerText;
    private Button bannerButton, bannerSecond;
    private ServerAdapter savedAdapter, internetAdapter;
    private TextView savedEmpty, internetEmpty;
    private LinearLayout settings;
    private boolean settingsLocked;
    private LogView log;
    private Button logRefresh, logCancel, logCopy;

    private Server shown;            // the dialog's
    private Runnable updateDialog;
    private boolean picking;            // a folder, once the access is given in the system's settings

    // the life cycle

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        picking = state != null && state.getBoolean(PICKING);
        preferences = getSharedPreferences("launcher", MODE_PRIVATE);
        lists = new ServerLists(this, preferences);
        internet = lists.loadCached();
        setContentView(createContent());
        sortInternet();
        showTab(preferences.getInt(TAB, lists.saved.isEmpty() ? TAB_INTERNET : TAB_SAVED));
    }

    @Override
    protected void onResume() {
        super.onResume();
        try {
            query = new ServerQuery(this::updateLists);
        } catch (IOException e) {
            Log.w("ReSAMP", "no queries: " + e);
        }
        // the game could have changed them
        fillSettings();
        if (tab == TAB_LOG)
            fillLog();
        update.run();
        ClientFiles.setListener(() -> {
            updateBanner();
            if (ClientFiles.getProgress() == ClientFiles.IDLE)
                fillSettings();
        });
        if (picking && GameFiles.hasAccess(this))
            pickFolder();
        picking = false;
    }

    @Override
    protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putBoolean(PICKING, picking);
    }

    @Override
    protected void onPause() {
        super.onPause();
        ClientFiles.setListener(null);
        handler.removeCallbacks(update);
        if (query != null)
            query.close();
        query = null;
        preferences.edit().putString(NICK, nick.getText().toString()).putInt(TAB, tab).apply();
        lists.save();
    }

    private final Runnable update = new Runnable() {
        @Override
        public void run() {
            updateBanner();
            updateLists();
            handler.postDelayed(this, UPDATE_INTERVAL);
        }
    };

    // drawing a row asks its server again
    private void updateLists() {
        savedAdapter.notifyDataSetChanged();
        internetAdapter.notifyDataSetChanged();
        if (updateDialog != null)
            updateDialog.run();
    }

    // the views

    private int dp(float size) {
        return Math.round(size * getResources().getDisplayMetrics().density);
    }

    private TextView createText(CharSequence text, float size, int color) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(size);
        view.setTextColor(getColor(color));
        return view;
    }

    private static LinearLayout.LayoutParams fill(int width, int height, float weight) {
        return new LinearLayout.LayoutParams(width, height, weight);
    }

    private LinearLayout createLayout(int orientation) {
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(orientation);
        return layout;
    }

    private Button createButton(int text, View.OnClickListener listener) {
        Button button = new Button(this, null, android.R.attr.borderlessButtonStyle);
        button.setText(text);
        button.setAllCaps(false);
        button.setTextColor(getColor(R.color.accent));
        button.setOnClickListener(listener);
        return button;
    }

    private EditText createInput(int hint, int type) {
        EditText input = new EditText(this);
        input.setHint(hint);
        input.setInputType(type);
        input.setSingleLine(true);
        input.setTextSize(16);
        return input;
    }

    private View createContent() {
        LinearLayout root = createLayout(LinearLayout.VERTICAL);
        root.setBackgroundColor(getColor(R.color.background));
        // the list has the focus, else the keyboard comes up for the nick
        root.setFocusableInTouchMode(true);

        LinearLayout header = createLayout(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(16), dp(8), dp(16), 0);
        TextView title = createText(getString(R.string.app_name), 22, R.color.accent);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        header.addView(title);
        nick = createInput(R.string.nick, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD);
        nick.setFilters(new InputFilter[] {new InputFilter.LengthFilter(20)});
        nick.setText(preferences.getString(NICK, ""));
        nick.setOnEditorActionListener((view, action, event) -> {
            hideKeyboard();
            return true;
        });
        LinearLayout.LayoutParams nickPlace = fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
        nickPlace.leftMargin = dp(20);
        header.addView(nick, nickPlace);
        root.addView(header);

        banner = createLayout(LinearLayout.HORIZONTAL);
        banner.setGravity(Gravity.CENTER_VERTICAL);
        banner.setPadding(dp(16), 0, dp(8), 0);
        banner.setBackgroundColor(getColor(R.color.banner));
        bannerText = createText("", 14, R.color.text);
        banner.addView(bannerText, fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        bannerButton = createButton(R.string.back_to_game, null);
        bannerSecond = createButton(R.string.quit_game, view -> quitGame());
        banner.addView(bannerButton);
        banner.addView(bannerSecond);
        banner.setVisibility(View.GONE);
        root.addView(banner, fill(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0));

        LinearLayout bar = createLayout(LinearLayout.HORIZONTAL);
        int[] names = {R.string.saved, R.string.internet, R.string.settings, R.string.log};
        for (int i = 0; i < tabs.length; i++) {
            int index = i;
            tabs[i] = createText(getString(names[i]), 15, R.color.dim);
            tabs[i].setGravity(Gravity.CENTER);
            tabs[i].setSingleLine(true);
            tabs[i].setOnClickListener(view -> showTab(index));
            bar.addView(tabs[i], fill(0, dp(44), 1));
        }
        root.addView(bar);

        FrameLayout content = new FrameLayout(this);
        pages[TAB_SAVED] = createSaved();
        pages[TAB_INTERNET] = createInternet();
        pages[TAB_SETTINGS] = createSettings();
        pages[TAB_LOG] = createLog();
        for (View page : pages)
            content.addView(page);
        root.addView(content, fill(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        return root;
    }

    // the focus goes to the root, away from the inputs
    private void hideKeyboard() {
        preferences.edit().putString(NICK, nick.getText().toString()).apply();
        View root = ((ViewGroup) findViewById(android.R.id.content)).getChildAt(0);
        root.requestFocus();
        ((InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE)).hideSoftInputFromWindow(root.getWindowToken(), 0);
    }

    private void showTab(int index) {
        if (index != tab)
            hideKeyboard();
        tab = index;
        for (int i = 0; i < tabs.length; i++) {
            pages[i].setVisibility(i == index ? View.VISIBLE : View.GONE);
            tabs[i].setTextColor(getColor(i == index ? R.color.accent : R.color.dim));
            tabs[i].setBackgroundResource(i == index ? R.drawable.tab : 0);
        }
        if (index == TAB_INTERNET && (internetLoaded == 0 || SystemClock.elapsedRealtime() - internetLoaded > INTERNET_LIFETIME))
            loadInternet();
        else if (index == TAB_SETTINGS)
            fillSettings();
        else if (index == TAB_LOG)
            fillLog();
    }

    // the servers

    private static class Row {
        TextView name, info, players, ping;
    }

    private class ServerAdapter extends BaseAdapter {
        List<Server> servers = new ArrayList<>();

        @Override
        public int getCount() {
            return servers.size();
        }

        @Override
        public Server getItem(int position) {
            return servers.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View view, ViewGroup parent) {
            Row row;
            if (view == null) {
                row = new Row();
                view = createRow(row);
                view.setTag(row);
            } else
                row = (Row) view.getTag();

            Server server = getItem(position);
            // the rows of a hidden list are only measured
            if (query != null && parent.isShown())
                query.refresh(server);
            row.name.setText(getTitle(server));
            String info = server.mode;
            if (!server.language.isEmpty())
                info += (info.isEmpty() ? "" : " \u00b7 ") + server.language;
            row.info.setText(info.isEmpty() && !server.name.isEmpty() ? server.getAddress() : info);
            row.players.setText(server.maxPlayers > 0 ? server.players + "/" + server.maxPlayers : "");
            row.ping.setText(getPing(server));
            return view;
        }
    }

    private String getTitle(Server server) {
        return (server.locked ? "\uD83D\uDD12 " : "") + (server.name.isEmpty() ? server.getAddress() : server.name);
    }

    private String getPing(Server server) {
        if (server.isOffline())
            return getString(R.string.offline);
        return server.ping < 0 ? "" : getString(R.string.ping, server.ping);
    }

    private View createRow(Row row) {
        LinearLayout view = createLayout(LinearLayout.HORIZONTAL);
        view.setGravity(Gravity.CENTER_VERTICAL);
        view.setPadding(dp(16), dp(9), dp(16), dp(9));
        LinearLayout left = createLayout(LinearLayout.VERTICAL);
        row.name = createText("", 15, R.color.text);
        row.info = createText("", 12, R.color.dim);
        for (TextView text : new TextView[] {row.name, row.info}) {
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            left.addView(text);
        }
        view.addView(left, fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        LinearLayout right = createLayout(LinearLayout.VERTICAL);
        right.setPadding(dp(12), 0, 0, 0);
        row.players = createText("", 14, R.color.accent);
        row.ping = createText("", 12, R.color.dim);
        for (TextView text : new TextView[] {row.players, row.ping}) {
            text.setSingleLine(true);
            text.setGravity(Gravity.END);
            right.addView(text, fill(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0));
        }
        view.addView(right);
        return view;
    }

    private View createList(LinearLayout page, ServerAdapter adapter, TextView empty) {
        ListView list = new ListView(this);
        list.setAdapter(adapter);
        list.setOnItemClickListener((parent, view, position, id) -> showServer(adapter.getItem(position)));
        FrameLayout place = new FrameLayout(this);
        place.addView(list);
        empty.setGravity(Gravity.CENTER);
        empty.setPadding(dp(32), dp(16), dp(32), dp(16));
        place.addView(empty);
        list.setEmptyView(empty);
        page.addView(place, fill(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        return page;
    }

    private View createSaved() {
        LinearLayout page = createLayout(LinearLayout.VERTICAL);
        LinearLayout tools = createLayout(LinearLayout.HORIZONTAL);
        Button offline = createButton(R.string.play_offline, view -> {
            if (canStart())
                startGame(new ArrayList<>());
        });
        // in line with the servers' names
        offline.setMinimumWidth(0);
        offline.setMinWidth(0);
        offline.setPadding(dp(16), offline.getPaddingTop(), dp(16), offline.getPaddingBottom());
        tools.addView(offline);
        tools.addView(new View(this), fill(0, 0, 1));
        tools.addView(createButton(R.string.add_server, view -> addServer()));
        page.addView(tools);
        savedAdapter = new ServerAdapter();
        savedAdapter.servers = lists.saved;
        savedEmpty = createText(getString(R.string.no_saved), 14, R.color.dim);
        return createList(page, savedAdapter, savedEmpty);
    }

    private View createInternet() {
        LinearLayout page = createLayout(LinearLayout.VERTICAL);
        LinearLayout tools = createLayout(LinearLayout.HORIZONTAL);
        tools.setGravity(Gravity.CENTER_VERTICAL);
        tools.setPadding(dp(12), 0, 0, 0);
        EditText search = createInput(R.string.search, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        search.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence text, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence text, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable text) {
                filter = text.toString().trim().toLowerCase();
                sortInternet();
            }
        });
        tools.addView(search, fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        tools.addView(createButton(R.string.refresh, view -> loadInternet()));
        page.addView(tools);
        internetAdapter = new ServerAdapter();
        internetEmpty = createText("", 14, R.color.dim);
        return createList(page, internetAdapter, internetEmpty);
    }

    // only by a new list or a search: the rows don't jump under the finger as the answers come
    private void sortInternet() {
        List<Server> found = new ArrayList<>();
        for (Server server : internet) {
            if (server.matches(filter))
                found.add(server);
        }
        Collections.sort(found, (a, b) -> b.players - a.players);
        internetAdapter.servers = found;
        internetAdapter.notifyDataSetChanged();
        internetEmpty.setText(loadingInternet ? R.string.loading : internet.isEmpty() ? R.string.no_internet : R.string.not_found);
    }

    private void loadInternet() {
        if (loadingInternet)
            return;
        loadingInternet = true;
        sortInternet();
        new Thread(() -> {
            List<Server> loaded = null;
            try {
                loaded = lists.download();
            } catch (IOException | JSONException e) {
                Log.w("ReSAMP", "no list of servers: " + e);
            }
            List<Server> result = loaded;
            handler.post(() -> {
                loadingInternet = false;
                if (result != null) {
                    internet = result;
                    internetLoaded = SystemClock.elapsedRealtime();
                } else if (!isDestroyed())
                    Toast.makeText(this, R.string.no_internet, Toast.LENGTH_SHORT).show();
                sortInternet();
            });
        }, "servers").start();
    }

    private void addServer() {
        EditText address = createInput(R.string.address, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        FrameLayout place = new FrameLayout(this);
        place.setPadding(dp(20), dp(8), dp(20), 0);
        place.addView(address);
        AlertDialog dialog = new AlertDialog.Builder(this).setTitle(R.string.add_server).setView(place)
                .setPositiveButton(R.string.add, null).setNegativeButton(android.R.string.cancel, null).create();
        dialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE);
        // the dialog's own window is gone by then
        dialog.setOnDismissListener(d -> handler.post(this::hideKeyboard));
        dialog.show();
        address.requestFocus();
        // stays open for a wrong one
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
            Server server = Server.parse(address.getText().toString());
            if (server == null) {
                address.setError(getString(R.string.wrong_address));
                return;
            }
            if (lists.findSaved(server) == null) {
                lists.saved.add(0, server);
                lists.save();
            }
            updateLists();
            dialog.dismiss();
        });
        address.setOnEditorActionListener((view, action, event) -> dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick());
    }

    private void showServer(Server server) {
        LinearLayout view = createLayout(LinearLayout.VERTICAL);
        view.setPadding(dp(24), dp(12), dp(24), 0);
        TextView info = createText("", 14, R.color.dim);
        info.setTextIsSelectable(true);
        view.addView(info);
        EditText password = createInput(R.string.password, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        Server saved = lists.findSaved(server);
        password.setText(saved != null ? saved.password : server.password);
        view.addView(password);
        TextView clients = createText("", 13, R.color.text);
        clients.setPadding(0, dp(8), 0, 0);
        view.addView(clients);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(view);

        AlertDialog dialog = new AlertDialog.Builder(this).setTitle(getTitle(server)).setView(scroll)
                .setPositiveButton(R.string.play, (d, which) -> play(server, password.getText().toString()))
                .setNeutralButton(saved != null ? R.string.remove : R.string.save, (d, which) -> toggleSaved(server, password.getText().toString()))
                .setNegativeButton(android.R.string.cancel, null).create();
        shown = server;
        long[] asked = new long[1];
        updateDialog = () -> {
            if (query != null) {
                query.refresh(server);
                if (asked[0] != server.asked && server.unanswered == 0) {
                    asked[0] = server.asked;
                    query.askClients(server);
                }
            }
            dialog.setTitle(getTitle(server));
            info.setText(describe(server));
            password.setVisibility(server.locked ? View.VISIBLE : View.GONE);
            StringBuilder names = new StringBuilder();
            for (Server.Client client : server.clients)
                names.append(client.name).append("  ").append(client.score).append('\n');
            clients.setText(names.toString().trim());
        };
        dialog.setOnDismissListener(d -> {
            if (shown == server) {
                shown = null;
                updateDialog = null;
            }
        });
        dialog.show();
        updateDialog.run();
    }

    private String describe(Server server) {
        List<String> lines = new ArrayList<>();
        lines.add(server.getAddress());
        String ping = getPing(server);
        if (server.maxPlayers > 0)
            lines.add(getString(R.string.players, server.players, server.maxPlayers) + (ping.isEmpty() ? "" : " \u00b7 " + ping));
        else if (!ping.isEmpty())
            lines.add(ping);
        for (String line : new String[] {server.mode, server.language, server.version}) {
            if (!line.isEmpty())
                lines.add(line);
        }
        return String.join("\n", lines);
    }

    private void toggleSaved(Server server, String password) {
        Server saved = lists.findSaved(server);
        if (saved != null)
            lists.saved.remove(saved);
        else {
            server.password = password;
            lists.saved.add(0, server);
            Toast.makeText(this, R.string.server_saved, Toast.LENGTH_SHORT).show();
        }
        lists.save();
        updateLists();
    }

    // the game

    private int findGame() {
        List<ActivityManager.RunningAppProcessInfo> processes = ((ActivityManager) getSystemService(Context.ACTIVITY_SERVICE)).getRunningAppProcesses();
        if (processes != null) {
            for (ActivityManager.RunningAppProcessInfo process : processes) {
                if (process.processName.endsWith(":game"))
                    return process.pid;
            }
        }
        return 0;
    }

    private void updateBanner() {
        int progress = ClientFiles.getProgress();
        if (findGame() != 0) {
            showBanner(getString(R.string.game_runs), R.string.back_to_game, () -> startActivity(new Intent(this, GameActivity.class)));
            bannerSecond.setVisibility(View.VISIBLE);
        } else if (progress == ClientFiles.UNPACKING)
            showBanner(getString(R.string.client_unpacking), 0, null);
        else if (progress != ClientFiles.IDLE)
            showBanner(getString(R.string.client_loading, progress), android.R.string.cancel, ClientFiles::cancel);
        else if (!GameFiles.hasGame(this))
            showBanner(getString(R.string.files_missing), R.string.more, this::showMissing);
        else if (!GameFiles.hasClient(this))
            showBanner(getString(ClientFiles.hasFailed() ? R.string.client_failed : R.string.client_missing), R.string.more, this::showMissing);
        else
            banner.setVisibility(View.GONE);
        boolean running = findGame() != 0;
        if (running != settingsLocked)
            fillSettings();
    }

    // button 0 for none
    private void showBanner(String text, int button, Runnable action) {
        banner.setVisibility(View.VISIBLE);
        bannerSecond.setVisibility(View.GONE);
        bannerText.setText(text);
        bannerButton.setVisibility(button == 0 ? View.INVISIBLE : View.VISIBLE);
        if (button != 0) {
            bannerButton.setText(button);
            bannerButton.setOnClickListener(view -> action.run());
        }
    }

    // the game leaves the server and writes its settings
    private void quitGame() {
        startService(new Intent(this, GameService.class).setAction(GameService.QUIT));
    }

    private void play(Server server, String password) {
        String name = nick.getText().toString();
        if (!name.matches(NICK_PATTERN)) {
            nick.setError(getString(R.string.wrong_nick));
            nick.requestFocus();
            return;
        }
        if (!canStart())
            return;
        Server saved = lists.findSaved(server);
        if (saved != null) {
            // the last played is the first
            saved.password = password;
            lists.saved.remove(saved);
            lists.saved.add(0, saved);
        }
        List<String> arguments = new ArrayList<>();
        Collections.addAll(arguments, "-c", "-h", server.host, "-p", String.valueOf(server.port), "-n", name);
        if (server.locked && !password.isEmpty())
            Collections.addAll(arguments, "-z", password);
        startGame(arguments);
    }

    private boolean canStart() {
        if (findGame() != 0)
            Toast.makeText(this, R.string.quit_first, Toast.LENGTH_LONG).show();
        else if (!GameFiles.hasGame(this) || !GameFiles.hasClient(this))
            showMissing();
        else if (GameFiles.isPicked(this) && !GameFiles.hasAccess(this))            // turned off later: the files are seen even so, but can't be read
            askAccess(false);
        else
            return true;
        return false;
    }

    // without a server's address it's offline
    private void startGame(List<String> arguments) {
        startActivity(new Intent(this, GameActivity.class).putExtra(GameActivity.ARGUMENTS, arguments.toArray(new String[0])));
    }

    // the files

    private void showMissing() {
        if (GameFiles.hasGame(this)) {
            showClientFiles();
            return;
        }
        new AlertDialog.Builder(this).setTitle(R.string.files_missing).setMessage(R.string.files_help)
                .setPositiveButton(R.string.pick_folder, (dialog, which) -> pickFolder())
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void showClientFiles() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this).setTitle(R.string.client_files).setNegativeButton(android.R.string.cancel, null);
        if (ClientFiles.getProgress() != ClientFiles.IDLE) {
            Toast.makeText(this, R.string.client_wait, Toast.LENGTH_SHORT).show();
            return;
        }
        if (ClientFiles.isDownloaded(this))
            builder.setMessage(R.string.client_delete).setPositiveButton(R.string.delete, (dialog, which) -> {
                GameFiles.delete(ClientFiles.getFolder(this));
                updateBanner();
                fillSettings();
            });
        else
            builder.setMessage(getString(R.string.client_help, ClientFiles.DOWNLOAD_MEGABYTES)).setPositiveButton(R.string.download, (dialog, which) -> ClientFiles.download(this));
        builder.show();
    }

    private void askDelete(int title, int question, File file) {
        new AlertDialog.Builder(this).setTitle(title).setMessage(question)
                .setPositiveButton(R.string.delete, (dialog, which) -> {
                    GameFiles.delete(file);
                    fillSettings();
                })
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    private void pickFolder() {
        if (!GameFiles.hasAccess(this)) {
            askAccess(true);
            return;
        }
        startActivityForResult(GameFiles.createPicker(this), PICK_FOLDER);
    }

    private void askAccess(boolean pick) {
        new AlertDialog.Builder(this).setTitle(R.string.access).setMessage(R.string.access_help)
                .setPositiveButton(R.string.allow, (dialog, which) -> {
                    picking = pick;
                    GameFiles.askAccess(this);
                })
                .setNegativeButton(android.R.string.cancel, null).show();
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        if (request != PICK_FOLDER || result != RESULT_OK || data == null)
            return;
        File folder = GameFiles.getPicked(data.getData());
        if (folder == null || !GameFiles.isGame(folder)) {
            new AlertDialog.Builder(this).setTitle(R.string.no_game_there).setMessage((folder == null ? "" : folder.getPath() + "\n\n") + getString(R.string.no_game_help))
                    .setPositiveButton(R.string.pick_folder, (dialog, which) -> pickFolder())
                    .setNegativeButton(android.R.string.cancel, null).show();
            return;
        }
        GameFiles.setFolder(this, folder);
        updateBanner();
        fillSettings();
        if (!GameFiles.hasClient(this))
            showMissing();
    }

    // the log

    private View createLog() {
        LinearLayout page = createLayout(LinearLayout.VERTICAL);
        LinearLayout tools = createLayout(LinearLayout.HORIZONTAL);
        tools.setGravity(Gravity.END);
        logRefresh = createButton(R.string.refresh, view -> fillLog());
        logCancel = createButton(android.R.string.cancel, view -> log.clearSelected());
        logCopy = createButton(R.string.copy, view -> {
            ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("ReSAMP", log.getText()));
            log.clearSelected();
            // the later ones say it themselves
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU)
                Toast.makeText(this, R.string.copied, Toast.LENGTH_SHORT).show();
        });
        tools.addView(logRefresh);
        tools.addView(logCancel);
        tools.addView(logCopy);
        tools.addView(createButton(R.string.share, view -> {
            Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, log.getText());
            startActivity(Intent.createChooser(send, null));
        }));
        page.addView(tools);
        log = new LogView(this, this::updateLogTools);
        TextView empty = createText(getString(R.string.no_log), 14, R.color.dim);
        empty.setPadding(dp(16), 0, dp(16), 0);
        log.setEmptyView(empty);
        page.addView(empty);
        page.addView(log, fill(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        updateLogTools();
        return page;
    }

    private void fillLog() {
        log.setLines(GameLog.read(this));
    }

    private void updateLogTools() {
        // the view's constructor is before it
        int selected = log == null ? 0 : log.getSelectedCount();
        logRefresh.setVisibility(selected == 0 ? View.VISIBLE : View.GONE);
        logCancel.setVisibility(selected == 0 ? View.GONE : View.VISIBLE);
        logCopy.setText(getString(R.string.copy) + (selected == 0 ? "" : " (" + selected + ")"));
    }

    @Override
    public void onBackPressed() {
        if (tab == TAB_LOG && log.getSelectedCount() != 0)
            log.clearSelected();
        else
            super.onBackPressed();
    }

    // the settings

    private View createSettings() {
        settings = createLayout(LinearLayout.VERTICAL);
        settings.setPadding(dp(16), dp(4), dp(16), dp(16));
        ScrollView scroll = new ScrollView(this);
        scroll.addView(settings);
        return scroll;
    }

    private void fillSettings() {
        settingsLocked = findGame() != 0;
        settings.removeAllViews();
        // the game would write its own over them
        if (settingsLocked) {
            settings.addView(createText(getString(R.string.settings_locked), 14, R.color.dim));
            return;
        }
        addValue(R.string.game_folder, GameFiles.getFolder(this).getPath(), this::pickFolder);
        String client = ClientFiles.isDownloaded(this) ? getString(R.string.client_downloaded, getSize(ClientFiles.getFolder(this)))
                                                       : getString(GameFiles.hasClient(this) ? R.string.client_in_game : R.string.client_none);
        addValue(R.string.client_files, client, this::showClientFiles);
        File models = GameFiles.getModelsFolder(this), textures = GameFiles.getTexturesFile(this);
        addValue(R.string.models, getSize(models), () -> askDelete(R.string.models, R.string.models_delete, models));
        addValue(R.string.textures, getSize(textures), () -> askDelete(R.string.textures, R.string.textures_delete, textures));
        GameConfig config = new GameConfig(this);
        // the rest are in the game's menu, these matter before a server is joined
        addChoice(config, R.string.charset, "cl_charset", "system",
                new String[] {"system", "CP1251", "CP1252", "CP1250", "CP1253", "CP1254", "CP1255", "CP1256", "CP1257", "CP1258", "CP874", "CP932",
                              "CP936", "CP949", "CP950", "UTF-8"},
                getResources().getStringArray(R.array.charsets));
        addSwitch(config, R.string.custom_models, "cl_custommodels", false);
    }

    private LinearLayout addSetting(int name) {
        LinearLayout row = createLayout(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(dp(52));
        row.addView(createText(getString(name), 15, R.color.text), fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        settings.addView(row);
        return row;
    }

    private void addValue(int name, String value, Runnable action) {
        LinearLayout row = addSetting(name);
        TextView text = createText(value, 13, R.color.dim);
        text.setGravity(Gravity.END);
        row.addView(text, fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.5f));
        row.setOnClickListener(view -> action.run());
    }

    private String getSize(File file) {
        return Formatter.formatShortFileSize(this, GameFiles.getSize(file));
    }

    private void addSwitch(GameConfig config, int name, String variable, boolean byDefault) {
        Switch view = new Switch(this);
        view.setChecked(!config.get(variable, byDefault ? "1" : "0").equals("0"));
        view.setOnCheckedChangeListener((button, on) -> config.set(variable, on ? "1" : "0"));
        addSetting(name).addView(view);
    }

    private void addChoice(GameConfig config, int name, String variable, String byDefault, String[] values, String[] names) {
        List<String> shownNames = new ArrayList<>(), shownValues = new ArrayList<>();
        Collections.addAll(shownNames, names);
        Collections.addAll(shownValues, values);
        // the console's may be any
        String value = config.get(variable, byDefault);
        int selected = -1;
        for (int i = 0; i < values.length; i++) {
            if (values[i].equalsIgnoreCase(value))
                selected = i;
        }
        if (selected < 0) {
            selected = shownValues.size();
            shownValues.add(value);
            shownNames.add(value);
        }
        ArrayAdapter<String> adapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, shownNames);
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        Spinner view = new Spinner(this);
        view.setAdapter(adapter);
        view.setSelection(selected, false);
        int[] current = {selected};
        view.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View item, int position, long id) {
                // the first one comes by itself
                if (position != current[0])
                    config.set(variable, shownValues.get(position));
                current[0] = position;
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
            }
        });
        // half of the row: the widest name would squeeze the setting's own
        addSetting(name).addView(view, fill(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
    }
}
