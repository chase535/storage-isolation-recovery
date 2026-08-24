package rikka.storageisolation;

import android.content.pm.IPackageManager;
public final class PackageManagerAsInterfaceFactory
        implements LazyServiceBinder.Factory<IPackageManager> {
    public static Object createContentProviderProxy(
            ReflectiveContentProviderFactory proxyFactory,
            BinderTransactionCodeResolver.RecordingBinder recordingBinder) {
        return proxyFactory.apply(recordingBinder);
    }

}
