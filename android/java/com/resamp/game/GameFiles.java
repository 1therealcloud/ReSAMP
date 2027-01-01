package com.resamp.game;

import android.Manifest;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.provider.Settings;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

// the game's files are in a folder the player picks, read in place. the app's own are in Android/data/com.resamp.game:
// files/client  sa-mp's files the launcher downloaded
// files/user    what the game writes: the settings, logs, screenshots
// cache         what it makes or downloads again: models/<server>, textures.bin, the shaders
class GameFiles {
    private static final String FOLDER = "folder";
    private static final String STORAGE_DOCUMENTS = "com.android.externalstorage.documents";

    static File getFolder(Context context) {
        String folder = context.getSharedPreferences("files", Context.MODE_PRIVATE).getString(FOLDER, null);
        // without a picked one the files may be in the app's own, put there from a computer
        return folder != null ? new File(folder) : context.getExternalFilesDir(null);
    }

    static boolean isPicked(Context context) {
        return context.getSharedPreferences("files", Context.MODE_PRIVATE).contains(FOLDER);
    }

    static void setFolder(Context context, File folder) {
        context.getSharedPreferences("files", Context.MODE_PRIVATE).edit().putString(FOLDER, folder.getPath()).apply();
    }

    // CFileMgr::GetCacheDirectory's
    static File getCacheFolder(Context context) {
        return context.getExternalCacheDir();
    }

    // CCustomModels'
    static File getModelsFolder(Context context) {
        return new File(getCacheFolder(context), "models");
    }

    // EtcCache's
    static File getTexturesFile(Context context) {
        return new File(getCacheFolder(context), "textures.bin");
    }

    // CFileMgr::GetUserDirectory's
    static File getUserFolder(Context context) {
        return new File(context.getExternalFilesDir(null), "user");
    }

    private static boolean exists(File folder, String path) {
        return new File(folder, path).exists() || new File(folder, path + ".zst").exists();
    }

    // the mobile game's, or the pc's
    static boolean isGame(File folder) {
        return new File(folder, "texdb/gta3.img").exists() || exists(folder, "models/gta3.img");
    }

    static boolean hasGame(Context context) {
        File folder = getFolder(context);
        return isGame(folder) && exists(folder, "data/gta.dat");
    }

    // of the folder's, for the ones who put them there themselves
    static List<String> getMissingClient(File folder) {
        List<String> missing = new ArrayList<>();
        for (String path : ClientFiles.getNames()) {
            if (!exists(folder, path))
                missing.add(path);
        }
        return missing;
    }

    static boolean hasClient(Context context) {
        return ClientFiles.isDownloaded(context) || getMissingClient(getFolder(context)).isEmpty();
    }

    static long getSize(File file) {
        File[] files = file.listFiles();
        if (files == null)
            return file.length();
        long size = 0;
        for (File inside : files)
            size += getSize(inside);
        return size;
    }

    static void delete(File file) {
        File[] files = file.listFiles();
        if (files != null) {
            for (File inside : files)
                delete(inside);
        }
        file.delete();
    }

    // the system's window for a folder, opened at the present one
    static Intent createPicker(Context context) {
        Intent picker = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).putExtra(Intent.EXTRA_LOCAL_ONLY, true);
        String storage = Environment.getExternalStorageDirectory().getPath() + "/";
        String folder = getFolder(context).getPath();
        if (folder.startsWith(storage) && !folder.contains("/Android/data/"))
            picker.putExtra(DocumentsContract.EXTRA_INITIAL_URI, DocumentsContract.buildDocumentUri(STORAGE_DOCUMENTS, "primary:" + folder.substring(storage.length())));
        return picker;
    }

    // the window gives a link, the game needs a path. null if it isn't in the phone's storage or on a card
    static File getPicked(Uri tree) {
        String[] id = DocumentsContract.getTreeDocumentId(tree).split(":", 2);
        if (id.length == 2 && id[0].equals("raw"))            // of Downloads
            return new File(id[1]);
        if (id.length != 2 || !STORAGE_DOCUMENTS.equals(tree.getAuthority()))
            return null;
        if (id[0].equals("primary"))
            return new File(Environment.getExternalStorageDirectory(), id[1]);
        if (id[0].equals("home"))
            return new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS), id[1]);
        return new File("/storage/" + id[0], id[1]);
    }

    // since android 11 the files of others are closed even for reading, but for this access
    static boolean hasAccess(Context context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R)
            return Environment.isExternalStorageManager();
        return context.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED;
    }

    static void askAccess(Activity activity) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            activity.requestPermissions(new String[] {Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE}, 0);
            return;
        }
        try {
            activity.startActivity(new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION, Uri.fromParts("package", activity.getPackageName(), null)));
        } catch (ActivityNotFoundException e) {
            // some makers have only the list of all apps
            activity.startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
        }
    }
}
