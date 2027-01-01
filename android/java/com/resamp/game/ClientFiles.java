package com.resamp.game;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.nio.file.Files;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

// sa-mp's own files, from where open.mp's launcher takes them. they come before the same ones in the game's folder (ResolveGamePath)
class ClientFiles {
    static final int DOWNLOAD_MEGABYTES = 16;
    static final int IDLE = -1;
    static final int UNPACKING = 101;

    private static final String ARCHIVE_URL = "https://assets.open.mp/samp_clients.7z";
    private static final String ARCHIVE_FOLDER = "shared/";
    private static final long MAX_SIZE = 64 << 20;
    // 0.3.7-R5's, and their md5
    private static final String[][] FILES = {
        {"samp.saa", "833af65bc94eea6f8503900ef597ad51"},
        {"sampgui.png", "1423c18dfa2064d967b397227960b93d"},
        {"mouse.png", "337ddcbe53be7dd8032fb8f6fe1b607b"},
        {"gtaweap3.ttf", "59cbae9fd42a9a4eea90af7f81e5e734"},
        {"sampaux3.ttf", "6a03a32076e76f6c1720cad6c6ea6915"},
        {"SAMP/SAMP.img", "c85eb523407583f602a2f48df572081f"},
        {"SAMP/SAMPCOL.img", "eb690e98b644fa584be6917d48ee6cbc"},
        {"SAMP/SAMP.ide", "9fc8a6769f18d3daceabbbed8632c68e"},
        {"SAMP/SAMP.ipl", "f5fc70efa49b43fc48fc71e3c680b50e"},
        {"SAMP/CUSTOM.ide", "d41d8cd98f00b204e9800998ecf8427e"},
        {"SAMP/custom.img", "8fc7f2ec79402a952d5b896b710b3a41"},
        {"SAMP/blanktex.txd", "00dc42d499f5ca6059e4683fd761f032"},
        {"SAMP/samaps.txd", "e0fdfd9fbe272baa9284e275fb426610"},
    };

    // the download goes on without the launcher's window, so it isn't the window's
    private static final Handler handler = new Handler(Looper.getMainLooper());
    private static volatile int progress = IDLE;            // percents
    private static volatile boolean failed;
    // the thread that loads. one that's cancelled isn't it any more and ends by itself, connecting can't be interrupted
    private static volatile Thread loader;
    private static Runnable listener;

    static File getFolder(Context context) {
        return new File(context.getExternalFilesDir(null), "client");
    }

    static String[] getNames() {
        String[] names = new String[FILES.length];
        for (int i = 0; i < names.length; i++)
            names[i] = FILES[i][0];
        return names;
    }

    // all or none: the folder gets its name once everything is in it
    static boolean isDownloaded(Context context) {
        return GameFiles.getMissingClient(getFolder(context)).isEmpty();
    }

    static int getProgress() {
        return progress;
    }

    static boolean hasFailed() {
        return failed;
    }

    // called on the ui thread. null for none
    static void setListener(Runnable changed) {
        listener = changed;
    }

    static synchronized void cancel() {
        loader = null;
        setProgress(IDLE);
    }

    static void download(Context activity) {
        if (progress != IDLE)
            return;
        Context context = activity.getApplicationContext();
        failed = false;
        loader = new Thread(() -> {
            // a cancelled one may still be at its own
            File archive = new File(context.getCacheDir(), "client" + Thread.currentThread().getId() + ".7z");
            File part = new File(getFolder(context).getPath() + ".part");
            try {
                load(archive);
                report(UNPACKING);
                GameFiles.delete(part);
                unpack(archive, part);
                GameFiles.delete(getFolder(context));
                if (!part.renameTo(getFolder(context)))
                    throw new IOException("the folder can't be renamed");
            } catch (IOException | LinkageError e) {
                Log.w("ReSAMP", "no sa-mp's files: " + e);
                failed = isCurrent();
            }
            archive.delete();
            if (isCurrent()) {
                GameFiles.delete(part);
                setProgress(IDLE);
            }
        }, "client files");
        setProgress(0);
        loader.start();
    }

    private static boolean isCurrent() {
        return Thread.currentThread() == loader;
    }

    private static synchronized void report(int value) throws IOException {
        if (!isCurrent())
            throw new IOException("cancelled");
        setProgress(value);
    }

    private static void setProgress(int value) {
        if (progress == value)
            return;
        progress = value;
        handler.post(() -> {
            if (listener != null)
                listener.run();
        });
    }

    private static void load(File archive) throws IOException {
        HttpURLConnection connection = Http.open(ARCHIVE_URL);
        try {
            long size = connection.getContentLengthLong();
            long loaded = 0;
            try (InputStream in = connection.getInputStream(); OutputStream out = Files.newOutputStream(archive.toPath())) {
                byte[] part = new byte[65536];
                for (int read; (read = in.read(part)) > 0; ) {
                    loaded += read;
                    if (loaded > MAX_SIZE)
                        throw new IOException("too big");
                    out.write(part, 0, read);
                    report(size > 0 ? (int) Math.min(100, loaded * 100 / size) : 0);
                }
            }
            if (size > 0 && loaded != size)
                throw new IOException("only " + loaded + " bytes of " + size);
        } finally {
            connection.disconnect();
        }
    }

    private static void unpack(File archive, File folder) throws IOException {
        String[] names = getNames();
        String[] paths = new String[names.length];
        for (int i = 0; i < names.length; i++) {
            File file = new File(folder, names[i]);
            Files.createDirectories(file.getParentFile().toPath());
            paths[i] = file.getPath();
            names[i] = ARCHIVE_FOLDER + names[i];
        }
        if (!Unpacker.unpack(archive.getPath(), names, paths))
            throw new IOException("the archive can't be unpacked");
        for (int i = 0; i < paths.length; i++) {
            if (!getMd5(paths[i]).equals(FILES[i][1]))
                throw new IOException(FILES[i][0] + " is another");
        }
    }

    private static String getMd5(String path) throws IOException {
        MessageDigest digest;
        try {
            digest = MessageDigest.getInstance("MD5");
        } catch (NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
        try (InputStream in = new DigestInputStream(new FileInputStream(path), digest)) {
            byte[] part = new byte[65536];
            while (in.read(part) > 0) {
            }
        }
        StringBuilder text = new StringBuilder();
        for (byte value : digest.digest())
            text.append(String.format("%02x", value));
        return text.toString();
    }
}
