package rikka.storageisolation;

import android.os.Environment;

import java.io.File;

/** Module version and external-storage state shared by injected processes. */
public final class RuntimeState {
    /** Shared zero-length arrays consolidated into this release utility by the v29 build. */
    public static final int[] EMPTY_INTS = new int[0];
    public static final Object[] EMPTY_OBJECTS = new Object[0];
    public static int moduleVersionCode = -1;
    public static String moduleVersionName = "";
    public static String moduleVariant = "";
    public static String externalStoragePath;

    private RuntimeState() {
    }

    public static String getExternalStoragePath() {
        if (externalStoragePath == null) {
            externalStoragePath = Environment.getExternalStorageDirectory().getAbsolutePath();
        }
        return externalStoragePath;
    }

    public static String getExternalStoragePrefix() {
        return getExternalStoragePath() + File.separator;
    }

    public static boolean startsWithIgnoreCase(String value, String prefix) {
        if (value == null || prefix == null) {
            return false;
        }
        return value.toLowerCase().startsWith(prefix.toLowerCase());
    }
}
