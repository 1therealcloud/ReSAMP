package com.resamp.game;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

// the game's files in the app's folder: what's missing and copying them from a folder the player picks
class GameFiles {
    // the same as NetCheckClientFiles'
    private static final String[] REQUIRED = {
        "data/gta.dat", "sampgui.png", "mouse.png", "gtaweap3.ttf", "sampaux3.ttf", "samp.saa", "SAMP/SAMP.img", "SAMP/SAMPCOL.img", "SAMP/SAMP.ide",
        "SAMP/SAMP.ipl", "SAMP/CUSTOM.ide", "SAMP/custom.img", "SAMP/blanktex.txd", "SAMP/samaps.txd",
    };

    interface Progress {
        // false to stop
        boolean onProgress(String file, long done, long total);
    }

    static class NoSpaceException extends IOException {
    }

    private static class Entry {
        String id;
        String path;
        long size;
    }

    static File getFolder(Context context) {
        return context.getExternalFilesDir(null);
    }

    private static boolean exists(File folder, String path) {
        return new File(folder, path).exists() || new File(folder, path + ".zst").exists();
    }

    static List<String> getMissing(Context context) {
        File folder = getFolder(context);
        List<String> missing = new ArrayList<>();
        // the mobile game's, or the pc's
        if (!exists(folder, "models/gta3.img") && !new File(folder, "texdb/gta3.img").exists())
            missing.add("texdb/gta3.img");
        for (String path : REQUIRED) {
            if (!exists(folder, path))
                missing.add(path);
        }
        return missing;
    }

    private static boolean isNeeded(String path) {
        String name = path.toLowerCase(Locale.ROOT);
        return !name.equals("user") && !name.endsWith(".exe") && !name.endsWith(".dll") && !name.endsWith(".asi");
    }

    // the files go to out, the folders inside to folders
    private static void list(ContentResolver resolver, Uri tree, String folder, String path, List<Entry> out, List<Entry> folders) throws IOException {
        Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, folder);
        String[] columns = {Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE, Document.COLUMN_SIZE};
        try (Cursor cursor = resolver.query(children, columns, null, null, null)) {
            if (cursor == null)
                throw new IOException(path);
            while (cursor.moveToNext()) {
                Entry entry = new Entry();
                entry.id = cursor.getString(0);
                // never out of the folder
                String name = cursor.getString(1);
                if (name == null || name.contains("/") || name.equals("..") || name.equals("."))
                    continue;
                entry.path = path + name;
                entry.size = cursor.getLong(3);
                if (isNeeded(entry.path))
                    (Document.MIME_TYPE_DIR.equals(cursor.getString(2)) ? folders : out).add(entry);
            }
        }
    }

    private static boolean isGame(List<Entry> folders) {
        for (Entry folder : folders) {
            if (folder.path.equalsIgnoreCase("models") || folder.path.equalsIgnoreCase("texdb") || folder.path.equalsIgnoreCase("SAMP"))
                return true;
        }
        return false;
    }

    // not on the ui thread. FileNotFoundException: there's no game in the folder. what is there already isn't copied again
    static void copy(Context context, Uri tree, Progress progress) throws IOException {
        ContentResolver resolver = context.getContentResolver();
        List<Entry> files = new ArrayList<>(), folders = new ArrayList<>();
        list(resolver, tree, DocumentsContract.getTreeDocumentId(tree), "", files, folders);
        // the folder the game's is in may be picked too
        if (!isGame(folders)) {
            List<Entry> candidates = folders;
            boolean found = false;
            for (Entry candidate : candidates) {
                files = new ArrayList<>();
                folders = new ArrayList<>();
                list(resolver, tree, candidate.id, "", files, folders);
                found = isGame(folders);
                if (found)
                    break;
            }
            if (!found)
                throw new FileNotFoundException();
        }
        for (int i = 0; i < folders.size(); i++) {
            if (!progress.onProgress(folders.get(i).path, 0, 0))
                return;
            list(resolver, tree, folders.get(i).id, folders.get(i).path + "/", files, folders);
        }

        long total = 0, done = 0;
        long needed = 0;
        for (Entry entry : files) {
            total += entry.size;
            if (new File(getFolder(context), entry.path).length() != entry.size)
                needed += entry.size;
        }
        if (needed > getFolder(context).getUsableSpace())
            throw new NoSpaceException();
        byte[] buffer = new byte[1 << 20];
        for (Entry entry : files) {
            File target = new File(getFolder(context), entry.path);
            if (target.isFile() && target.length() == entry.size) {
                done += entry.size;
                continue;
            }
            if (!target.getParentFile().isDirectory() && !target.getParentFile().mkdirs())
                throw new IOException(entry.path);
            File part = new File(target.getPath() + ".part");
            boolean copied = false;
            try (InputStream in = resolver.openInputStream(DocumentsContract.buildDocumentUriUsingTree(tree, entry.id));
                 OutputStream out = new FileOutputStream(part)) {
                if (in == null)
                    throw new IOException(entry.path);
                for (int read; (read = in.read(buffer)) > 0; ) {
                    out.write(buffer, 0, read);
                    done += read;
                    if (!progress.onProgress(entry.path, done, total))
                        return;
                }
                copied = true;
            } finally {
                if (!copied)
                    part.delete();
            }
            if (!part.renameTo(target))
                throw new IOException(entry.path);
        }
    }
}
