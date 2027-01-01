package com.resamp.game;

// android/unpack.c
class Unpacker {
    static {
        System.loadLibrary("unpack");
    }

    static native boolean unpack(String archive, String[] names, String[] paths);
}
