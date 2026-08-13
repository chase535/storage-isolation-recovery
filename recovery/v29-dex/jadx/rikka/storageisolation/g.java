package rikka.storageisolation;

import android.os.Environment;
import java.io.File;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class g {
    public static final int[] a = new int[0];
    public static final Object[] b = new Object[0];
    public static int c = -1;
    public static String d = "";
    public static String e = "";
    public static String f;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static String a() {
        if (f == null) {
            f = Environment.getExternalStorageDirectory().getAbsolutePath();
        }
        return f;
    }

    public static String b() {
        return a() + File.separator;
    }

    public static boolean c(String str, String str2) {
        if (str == null || str2 == null) {
            return false;
        }
        return str.toLowerCase().startsWith(str2.toLowerCase());
    }
}
