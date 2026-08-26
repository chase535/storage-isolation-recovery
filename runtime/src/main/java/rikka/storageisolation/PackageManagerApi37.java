package rikka.storageisolation;

import android.content.pm.IPackageManager;
import android.content.pm.ParceledListSlice;

/** Android 17 package-manager return-descriptor bridge. */
final class PackageManagerApi37 {
    private PackageManagerApi37() {
    }

    /** Invokes the covariant package-list return without pinning its DEX descriptor. */
    static ParceledListSlice<?> getInstalledPackages(
            IPackageManager packageManager, long flags, int userId)
            throws ReflectiveOperationException {
        Object installedPackages = IPackageManager.class
                .getMethod("getInstalledPackages", Long.TYPE, Integer.TYPE)
                .invoke(packageManager, Long.valueOf(flags), Integer.valueOf(userId));
        return (ParceledListSlice<?>) installedPackages;
    }
}
