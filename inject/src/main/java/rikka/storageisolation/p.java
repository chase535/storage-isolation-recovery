package rikka.storageisolation;

import android.os.IBinder;

import java.lang.reflect.Constructor;
import java.util.function.Function;

/** Creates the platform's hidden ContentProviderProxy for transaction discovery. */
public final class p implements Function<IBinder, Object> {
    public final int a;

    public p(int variant) {
        this.a = variant;
    }

    @Override
    public Object apply(IBinder binder) {
        try {
            Constructor<?> constructor = Class.forName("android.content.ContentProviderProxy")
                    .getConstructor(IBinder.class);
            constructor.setAccessible(true);
            return constructor.newInstance(binder);
        } catch (ReflectiveOperationException error) {
            throw new IllegalStateException("Cannot create ContentProviderProxy", error);
        }
    }
}
