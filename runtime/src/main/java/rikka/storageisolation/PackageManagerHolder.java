package rikka.storageisolation;

import android.content.pm.IPackageManager;

/** Lazily reconnecting package-manager service holder. */
public final class PackageManagerHolder {
    public static final LazyServiceBinder<IPackageManager> PACKAGE_MANAGER =
            new LazyServiceBinder<>(IPackageManager.Stub::asInterface);

    private PackageManagerHolder() {
    }
}
