package rikka.storageisolation;

import android.os.SystemProperties;
import android.text.TextUtils;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class f {
    public static final /* synthetic */ int a = 0;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        try {
            TextUtils.isEmpty(SystemProperties.get("ro.miui.ui.version.name", (String) null));
        } catch (Throwable unused) {
        }
    }
}
