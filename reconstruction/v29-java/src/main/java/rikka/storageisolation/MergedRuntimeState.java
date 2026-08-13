package rikka.storageisolation;

import android.os.Environment;

import java.io.File;
import java.util.Locale;

/**
 * Java-valid split point for DEX class {@code g}.
 *
 * <p>R8 merged AndroidX empty-array constants, module build information and
 * external-storage helpers into one class.  The grouping is therefore a DEX
 * optimizer artifact, not a claim about the lost source file layout.</p>
 */
public final class MergedRuntimeState {
    static final int[] EMPTY_INTS = new int[0];
    static final Object[] EMPTY_OBJECTS = new Object[0];

    public static int moduleVersionCode = -1;
    public static String moduleVersionName = "";
    public static String moduleVariant = "";

    private static String externalStoragePath;

    private MergedRuntimeState() {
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
