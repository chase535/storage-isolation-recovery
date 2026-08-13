package rikka.storageisolation;

import android.content.pm.IPackageManager;

/** Semantic reconstruction of DEX class {@code w0}. */
public final class PackageManagerHolder {
    public static final LazyServiceBinder<IPackageManager> PACKAGE_MANAGER =
            new LazyServiceBinder<>(IPackageManager.Stub::asInterface);

    private PackageManagerHolder() {
    }
}
