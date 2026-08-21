package rikka.storageisolation;

import android.os.SystemProperties;
import android.text.TextUtils;

public final class f {
    public static final /* synthetic */ int a = 0;

    static {
        try {
            TextUtils.isEmpty(SystemProperties.get("ro.miui.ui.version.name", (String) null));
        } catch (Throwable unused) {
        }
    }
}
