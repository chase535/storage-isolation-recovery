package rikka.storageisolation;

import android.os.Parcel;

import java.lang.reflect.Method;

/** Creates a framework Parcel view over a native Parcel pointer. */
public final class NativeParcelCompat {
    private static Method obtainMethod;

    private NativeParcelCompat() {
    }

    public static Parcel obtainFromNativePointer(long nativePointer) {
        if (nativePointer == 0) {
            return null;
        }
        if (obtainMethod == null) {
            try {
                obtainMethod = Parcel.class.getDeclaredMethod("obtain", long.class);
                obtainMethod.setAccessible(true);
            } catch (Throwable error) {
                throw new RuntimeException(error);
            }
        }
        try {
            return (Parcel) obtainMethod.invoke(null, nativePointer);
        } catch (Throwable error) {
            throw new RuntimeException(error);
        }
    }
}
