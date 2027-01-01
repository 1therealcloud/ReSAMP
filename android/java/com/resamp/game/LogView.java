package com.resamp.game;

import android.content.Context;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ListView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

// the log's lines, selected whole as in the game's console: a hold starts, the drag goes on, past the edges it scrolls, a tap later moves the end
class LogView extends ListView {
    private static final int SCROLL_INTERVAL = 16;
    private static final int BAR_WIDTH = 28;            // the touched one, in dp

    private final List<String> lines = new ArrayList<>();
    private final Runnable listener;            // the selection is another
    private final float density;
    private int first = -1;            // the held one, the last may be above it
    private int last = -1;
    private boolean dragging;
    private float dragY;
    private boolean scrolling;            // by the bar
    private float scrollGrab;            // from the bar's top

    private final BaseAdapter adapter = new BaseAdapter() {
        @Override
        public int getCount() {
            return lines.size();
        }

        @Override
        public String getItem(int position) {
            return lines.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View view, ViewGroup parent) {
            TextView text = (TextView) view;
            if (text == null) {
                text = new TextView(getContext());
                text.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
                text.setPadding((int) (16 * density), (int) density, (int) (8 * density), (int) density);
            }
            String line = getItem(position);
            text.setText(line);
            text.setTextColor(getContext().getColor(GameLog.getColor(line)));
            boolean selected = first >= 0 && position >= Math.min(first, last) && position <= Math.max(first, last);
            text.setBackgroundResource(selected ? R.color.selection : 0);
            return text;
        }
    };

    private final Runnable edgeScroll = new Runnable() {
        @Override
        public void run() {
            if (!dragging)
                return;
            // the further, the faster
            float edge = 40 * density;
            float over = dragY < edge ? dragY - edge : Math.max(0, dragY - (getHeight() - edge));
            if (over != 0) {
                scrollListBy((int) (over / 4));
                selectTo(getLineAt(dragY));
            }
            postDelayed(this, SCROLL_INTERVAL);
        }
    };

    LogView(Context context, Runnable listener) {
        super(context);
        this.listener = listener;
        density = getResources().getDisplayMetrics().density;
        setDivider(null);
        setSelector(android.R.color.transparent);
        setVerticalScrollbarThumbDrawable(context.getDrawable(R.drawable.scroll_thumb));
        setScrollBarSize((int) (6 * density));
        setScrollbarFadingEnabled(false);
        setAdapter(adapter);
        setOnItemLongClickListener((parent, row, position, id) -> {
            first = position;
            dragging = true;
            dragY = row.getTop();
            selectTo(position);
            return true;
        });
        setOnItemClickListener((parent, row, position, id) -> {
            if (first >= 0)
                selectTo(position);
        });
    }

    void setLines(List<String> read) {
        if (read.equals(lines))
            return;
        lines.clear();
        lines.addAll(read);
        clearSelected();
        // what it ended with matters most. the view may be hidden till now
        post(() -> setSelection(lines.size() - 1));
    }

    int getSelectedCount() {
        return first < 0 ? 0 : Math.abs(last - first) + 1;
    }

    void clearSelected() {
        first = last = -1;
        dragging = false;
        adapter.notifyDataSetChanged();
        listener.run();
    }

    // the selected lines, without them all
    String getText() {
        return String.join("\n", first < 0 ? lines : lines.subList(Math.min(first, last), Math.max(first, last) + 1));
    }

    private void selectTo(int line) {
        if (line == last)
            return;
        last = line;
        adapter.notifyDataSetChanged();
        listener.run();
    }

    private int getLineAt(float y) {
        int line = pointToPosition(getWidth() / 2, (int) Math.max(0, Math.min(y, getHeight() - 1)));
        return line != INVALID_POSITION ? line : getLastVisiblePosition();
    }

    // android's bar is only to look at, its fast scroll jumps by lines
    private boolean touchBar(MotionEvent event) {
        int range = computeVerticalScrollRange(), extent = computeVerticalScrollExtent();
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN)
            scrolling = event.getX() > getWidth() - BAR_WIDTH * density && range > extent;
        if (!scrolling)
            return false;
        float size = (float) getHeight() * extent / range;
        if (action == MotionEvent.ACTION_DOWN) {
            float top = (getHeight() - size) * computeVerticalScrollOffset() / (range - extent);
            boolean held = event.getY() >= top && event.getY() <= top + size;
            scrollGrab = held ? event.getY() - top : size / 2;
            // a fling before it
            smoothScrollBy(0, 0);
        }
        float part = Math.max(0, Math.min(1, (event.getY() - scrollGrab) / (getHeight() - size)));
        if (part == 1)
            setSelection(lines.size() - 1);
        else {
            float line = part * (range - extent) / range * lines.size();
            setSelectionFromTop((int) line, -(int) ((line - (int) line) * getChildAt(0).getHeight()));
        }
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL)
            scrolling = false;
        return true;
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (!dragging && touchBar(event))
            return true;
        if (!dragging)
            return super.onTouchEvent(event);
        switch (event.getActionMasked()) {
        case MotionEvent.ACTION_MOVE:
            dragY = event.getY();
            selectTo(getLineAt(dragY));
            removeCallbacks(edgeScroll);
            post(edgeScroll);
            break;
        case MotionEvent.ACTION_UP:
        case MotionEvent.ACTION_CANCEL:
            dragging = false;
            // the list's own touch ends without a tap
            event.setAction(MotionEvent.ACTION_CANCEL);
            super.onTouchEvent(event);
            break;
        }
        return true;
    }
}
