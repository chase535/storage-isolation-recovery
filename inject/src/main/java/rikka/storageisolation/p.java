package rikka.storageisolation;

import android.os.IBinder;

import java.lang.reflect.Constructor;
import java.util.function.Function;

/** Creates the platform's hidden ContentProviderProxy for transaction discovery. */
@SuppressWarnings("rawtypes")
public final class p implements Function {
    public final int a;

    public p(int variant) {
        this.a = variant;
    }

    @Override
    public Object apply(Object value) {
        IBinder binder = (IBinder) value;
        if (this.a != 0) {
            Object ignored = r.c;
        }
        try {
            Constructor<?> constructor = Class.forName("android.content.ContentProviderProxy")
                    .getConstructor(IBinder.class);
            constructor.setAccessible(true);
            return constructor.newInstance(binder);
        } catch (Throwable error) {
            throw new RuntimeException(error);
        }
    }
}
