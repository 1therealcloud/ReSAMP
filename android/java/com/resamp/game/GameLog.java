package com.resamp.game;

import android.content.Context;
import android.util.Log;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

// the last start's console.log
class GameLog {
    private static final int MAX_SIZE = 128 * 1024;            // the end of a longer one, the clipboard takes no more than about a megabyte

    private static File find(Context context) {
        // console2.log and on are of the copies that run at once
        File[] files = GameFiles.getUserFolder(context).listFiles((folder, name) -> name.startsWith("console") && name.endsWith(".log"));
        File last = null;
        if (files != null) {
            for (File file : files) {
                if (last == null || file.lastModified() > last.lastModified())
                    last = file;
            }
        }
        return last;
    }

    // empty if there's none
    static List<String> read(Context context) {
        File file = find(context);
        if (file == null)
            return Collections.emptyList();
        try (RandomAccessFile in = new RandomAccessFile(file, "r")) {
            long start = Math.max(0, in.length() - MAX_SIZE);
            byte[] data = new byte[(int) (in.length() - start)];
            in.seek(start);
            in.readFully(data);
            String text = new String(data, StandardCharsets.UTF_8).replace("\r", "");
            if (start > 0)
                text = text.substring(text.indexOf('\n') + 1);
            return text.isEmpty() ? Collections.emptyList() : Arrays.asList(text.split("\n"));
        } catch (IOException e) {
            Log.w("ReSAMP", "no log: " + e);
            return Collections.emptyList();
        }
    }

    // the console's: "[12:34:56] ! an error"
    static int getColor(String line) {
        int mark = line.startsWith("[") ? line.indexOf("] ") + 2 : 0;
        return line.startsWith("! ", mark) ? R.color.error : line.startsWith("~ ", mark) ? R.color.warning : R.color.text;
    }
}
