package com.resamp.game;

import android.content.Context;
import android.util.Log;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;

// the game's console.cfg: a variable and its value on a line. the game writes it anew while it runs
class GameConfig {
    private final File file;
    private final List<String> lines = new ArrayList<>();

    GameConfig(Context context) {
        file = new File(GameFiles.getFolder(context), "user/GTA San Andreas User Files/console.cfg");
        try {
            for (String line : new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8).split("\r?\n")) {
                if (!line.isEmpty())
                    lines.add(line);
            }
        } catch (IOException e) {
            Log.i("ReSAMP", "no console.cfg yet");
        }
    }

    private int find(String name) {
        for (int i = 0; i < lines.size(); i++) {
            if (lines.get(i).startsWith(name + " "))
                return i;
        }
        return -1;
    }

    String get(String name, String byDefault) {
        int line = find(name);
        return line < 0 ? byDefault : lines.get(line).substring(name.length() + 1).trim();
    }

    void set(String name, String value) {
        int line = find(name);
        if (line < 0)
            lines.add(name + " " + value);
        else
            lines.set(line, name + " " + value);

        File part = new File(file.getPath() + ".part");
        try {
            Files.createDirectories(file.getParentFile().toPath());
            Files.write(part.toPath(), (String.join("\r\n", lines) + "\r\n").getBytes(StandardCharsets.UTF_8));
            Files.move(part.toPath(), file.toPath(), StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            Log.w("ReSAMP", "console.cfg isn't written: " + e);
        }
    }
}
