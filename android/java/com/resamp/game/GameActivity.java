package com.resamp.game;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.system.ErrnoException;
import android.system.Os;
import android.util.Log;

import org.libsdl.app.SDLActivity;

public class GameActivity extends SDLActivity {
    static final String ARGUMENTS = "arguments";            // the launcher's
    static GameActivity instance;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        try {
            Os.setenv("RESAMP_FOLDER", GameFiles.getFolder(this).getPath(), true);
            Os.setenv("RESAMP_CACHE", GameFiles.getCacheFolder(this).getPath(), true);
        } catch (ErrnoException e) {
            Log.w("ReSAMP", "no folders for the game: " + e);
        }
        super.onCreate(savedInstanceState);
        instance = this;
        // the frame the system draws around the focused view once a key is pressed
        if (mSurface != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
            mSurface.setDefaultFocusHighlightEnabled(false);
    }

    // the game's end leads back to where it was started
    @Override
    public void finish() {
        if (getIntent().hasExtra(ARGUMENTS) && !isFinishing())
            startActivity(new Intent(this, LauncherActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        super.finish();
    }

    // the next game needs a new process, this one's variables have the old game
    @Override
    protected void onDestroy() {
        super.onDestroy();
        // else android takes the service for a crashed one and starts an empty process for it
        stopService(new Intent(this, GameService.class));
        Process.killProcess(Process.myPid());
    }

    // the game's thread calls it. on the way to the background: later android lets no service start
    public void keepRunning(boolean on) {
        Intent service = new Intent(this, GameService.class);
        try {
            if (on)
                startService(service);
            else
                stopService(service);
        } catch (IllegalStateException e) {
            Log.w("ReSAMP", "no service: " + e);
        }
    }

    // the command line: adb shell am start -n com.resamp.game/.GameActivity --es args "-h 192.168.0.2 -p 7777 -n Name"
    @Override
    protected String[] getArguments() {
        String[] arguments = getIntent().getStringArrayExtra(ARGUMENTS);
        if (arguments != null)
            return arguments;
        String args = getIntent().getStringExtra("args");
        return args == null || args.trim().isEmpty() ? new String[0] : args.trim().split("\\s+");
    }
}
