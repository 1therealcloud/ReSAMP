package com.resamp.game;

import android.os.Build;
import android.os.Bundle;

import org.libsdl.app.SDLActivity;

public class GameActivity extends SDLActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // the frame the system draws around the focused view once a key is pressed
        if (mSurface != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
            mSurface.setDefaultFocusHighlightEnabled(false);
    }

    // the command line: adb shell am start -n com.resamp.game/.GameActivity --es args "-h 192.168.0.2 -p 7777 -n Name"
    @Override
    protected String[] getArguments() {
        String args = getIntent().getStringExtra("args");
        return args == null || args.trim().isEmpty() ? new String[0] : args.trim().split("\\s+");
    }
}
