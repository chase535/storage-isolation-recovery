package rikka.storageisolation;

import android.os.SystemProperties;
import android.text.TextUtils;

public final class RomUtils {
    public static final int INITIALIZATION_SENTINEL;

    static {
        INITIALIZATION_SENTINEL = 0;
        try {
            TextUtils.isEmpty(SystemProperties.get("ro.miui.ui.version.name", (String) null));
        } catch (Throwable propertyAccessFailure) {
        }
    }
}
