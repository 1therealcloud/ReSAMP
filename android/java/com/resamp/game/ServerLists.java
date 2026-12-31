package com.resamp.game;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;

// the saved servers, and all of them from open.mp
class ServerLists {
    private static final String INTERNET_URL = "https://api.open.mp/servers";
    private static final String SAVED = "saved";

    private final SharedPreferences preferences;
    private final File cache;
    final List<Server> saved = new ArrayList<>();

    ServerLists(Context context, SharedPreferences preferences) {
        this.preferences = preferences;
        cache = new File(context.getCacheDir(), "servers.json");
        try {
            JSONArray array = new JSONArray(preferences.getString(SAVED, "[]"));
            for (int i = 0; i < array.length(); i++) {
                JSONObject object = array.getJSONObject(i);
                Server server = new Server(object.getString("host"), object.getInt("port"));
                server.name = object.optString("name");
                server.password = object.optString("password");
                saved.add(server);
            }
        } catch (JSONException e) {
            Log.w("ReSAMP", "the saved servers are broken: " + e);
        }
    }

    void save() {
        JSONArray array = new JSONArray();
        try {
            for (Server server : saved)
                array.put(new JSONObject().put("host", server.host).put("port", server.port).put("name", server.name).put("password", server.password));
        } catch (JSONException e) {
            throw new IllegalStateException(e);
        }
        preferences.edit().putString(SAVED, array.toString()).apply();
    }

    Server findSaved(Server server) {
        for (Server other : saved) {
            if (other.getAddress().equalsIgnoreCase(server.getAddress()))
                return other;
        }
        return null;
    }

    // the last answer, to show something at once and without the network. empty if there's none
    List<Server> loadCached() {
        try {
            return parse(Files.readAllBytes(cache.toPath()));
        } catch (IOException | JSONException e) {
            return new ArrayList<>();
        }
    }

    // not on the ui thread
    List<Server> download() throws IOException, JSONException {
        HttpURLConnection connection = (HttpURLConnection) new URL(INTERNET_URL).openConnection();
        connection.setConnectTimeout(10000);
        connection.setReadTimeout(15000);
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK)
                throw new IOException("http " + connection.getResponseCode());
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            try (InputStream in = connection.getInputStream()) {
                byte[] part = new byte[16384];
                for (int read; (read = in.read(part)) > 0; )
                    out.write(part, 0, read);
            }
            List<Server> servers = parse(out.toByteArray());
            Files.write(cache.toPath(), out.toByteArray());
            return servers;
        } finally {
            connection.disconnect();
        }
    }

    private static List<Server> parse(byte[] data) throws JSONException {
        JSONArray array = new JSONArray(new String(data, StandardCharsets.UTF_8));
        List<Server> servers = new ArrayList<>();
        for (int i = 0; i < array.length(); i++) {
            JSONObject object = array.getJSONObject(i);
            Server server = Server.parse(object.optString("ip"));
            if (server == null)
                continue;
            server.name = object.optString("hn").trim();
            server.mode = object.optString("gm").trim();
            server.language = object.optString("la").trim();
            server.version = object.optString("vn").trim();
            server.players = object.optInt("pc");
            server.maxPlayers = object.optInt("pm");
            server.locked = object.optBoolean("pa");
            servers.add(server);
        }
        return servers;
    }
}
