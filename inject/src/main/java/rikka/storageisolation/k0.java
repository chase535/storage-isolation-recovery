package rikka.storageisolation;

import android.graphics.drawable.Icon;
import android.net.Uri;

public final /* synthetic */ class k0 {
    private k0() {
    }

    public static int a(Icon icon) {
        return icon.getResId();
    }

    public static Uri b(Icon icon) {
        return icon.getUri();
    }

    public static String c(Icon icon) {
        return icon.getResPackage();
    }

    public static int d(Icon icon) {
        return icon.getType();
    }
}
