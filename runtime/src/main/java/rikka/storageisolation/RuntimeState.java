package rikka.storageisolation;

import android.os.Environment;

import java.io.File;
import java.util.Locale;

/** Runtime version metadata and external-storage path helpers. */
public final class RuntimeState {
    public static int moduleVersionCode = -1;
    public static String moduleVersionName = "";
    public static String moduleVariant = "";

    private static String externalStoragePath;

    private RuntimeState() {
    }

    public static String getExternalStoragePath() {
        if (externalStoragePath == null) {
            externalStoragePath =
                    Environment.getExternalStorageDirectory().getAbsolutePath();
        }
        return externalStoragePath;
    }

    public static String getExternalStoragePrefix() {
        return getExternalStoragePath() + File.separator;
    }

    public static boolean startsWithIgnoreCase(String value, String prefix) {
        return value != null
                && prefix != null
                && value.toLowerCase(Locale.getDefault())
                        .startsWith(prefix.toLowerCase(Locale.getDefault()));
    }
}
