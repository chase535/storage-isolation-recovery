package rikka.storageisolation;

import android.os.IBinder;

import java.lang.reflect.Constructor;
import java.util.function.Function;

/** Creates the platform's hidden ContentProviderProxy for transaction discovery. */
@SuppressWarnings("rawtypes")
public final class ReflectiveContentProviderFactory implements Function {
    public final int apiVariant;

    public ReflectiveContentProviderFactory(int apiVariant) {
        this.apiVariant = apiVariant;
    }

    @Override
    public Object apply(Object binderObject) {
        IBinder binder = (IBinder) binderObject;
        if (this.apiVariant != 0) {
            Object transactionCodesInitializationTrigger =
                    ContentProviderStubApi31.INTERCEPTED_TRANSACTION_CODES;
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
