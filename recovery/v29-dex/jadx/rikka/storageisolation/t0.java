package rikka.storageisolation;

import android.os.Parcel;
import java.lang.reflect.Method;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class t0 {
    public static Method a;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static Parcel a(long j) {
        RuntimeException runtimeException;
        if (j == 0) {
            return null;
        }
        if (a == null) {
            try {
                Method declaredMethod = Parcel.class.getDeclaredMethod("obtain", Long.TYPE);
                a = declaredMethod;
                declaredMethod.setAccessible(true);
            } finally {
            }
        }
        try {
            return (Parcel) a.invoke(null, Long.valueOf(j));
        } finally {
        }
    }
}
