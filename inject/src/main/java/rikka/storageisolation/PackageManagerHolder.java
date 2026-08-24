package rikka.storageisolation;

import android.content.pm.IPackageManager;

public final class PackageManagerHolder {
    public static final LazyServiceBinder<IPackageManager> PACKAGE_MANAGER =
            new LazyServiceBinder<>(new PackageManagerAsInterfaceFactory());
}
