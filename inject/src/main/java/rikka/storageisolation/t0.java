package rikka.storageisolation;

import android.os.Parcel;

import java.lang.reflect.Method;

/** Wraps a native parcel pointer using Android's hidden Parcel.obtain(long). */
public final class t0 {
    public static Method a;

    private t0() {
    }

    public static Parcel a(long nativePointer) {
        if (nativePointer == 0) {
            return null;
        }
        try {
            if (a == null) {
                Method obtain = Parcel.class.getDeclaredMethod("obtain", long.class);
                obtain.setAccessible(true);
                a = obtain;
            }
            return (Parcel) a.invoke(null, nativePointer);
        } catch (Throwable error) {
            throw new RuntimeException(error);
        }
    }
}
