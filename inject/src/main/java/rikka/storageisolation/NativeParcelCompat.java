package rikka.storageisolation;

import android.os.Parcel;

import java.lang.reflect.Method;

/** Wraps a native parcel pointer using Android's hidden Parcel.obtain(long). */
public final class NativeParcelCompat {
    public static Method obtainFromNativePointerMethod;

    private NativeParcelCompat() {
    }

    public static Parcel obtainFromNativePointer(long nativePointer) {
        if (nativePointer == 0) {
            return null;
        }
        try {
            if (obtainFromNativePointerMethod == null) {
                Method obtain = Parcel.class.getDeclaredMethod("obtain", long.class);
                obtain.setAccessible(true);
                obtainFromNativePointerMethod = obtain;
            }
            return (Parcel) obtainFromNativePointerMethod.invoke(null, nativePointer);
        } catch (Throwable error) {
            throw new RuntimeException(error);
        }
    }
}
