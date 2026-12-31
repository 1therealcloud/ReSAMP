package com.resamp.game;

import org.libsdl.app.SDLActivity;

public class GameActivity extends SDLActivity {
    // the command line: adb shell am start -n com.resamp.game/.GameActivity --es args "-h 192.168.0.2 -p 7777 -n Name"
    @Override
    protected String[] getArguments() {
        String args = getIntent().getStringExtra("args");
        return args == null || args.trim().isEmpty() ? new String[0] : args.trim().split("\\s+");
    }
}
