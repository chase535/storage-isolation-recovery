package rikka.storageisolation.core;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Platform-independent form of rikka.storageisolation.ModulePackageConfig. */
public final class PackageConfig {
    public static final int FLAG_ENHANCED_STORAGE_ISOLATION = 0x800;

    public final String packageName;
    public final int uid;
    public final int targetSdkVersion;
    // Mutable by callback transaction 4, matching ModulePackageConfig.d in v29.
    public int flags;
    public final String targetPath;
    public final List<String> accessibleFolders;
    public final List<PathPair> mounts;
    public final List<PathPair> observers;

    public PackageConfig(
            String packageName,
            int uid,
            int targetSdkVersion,
            int flags,
            String targetPath,
            List<String> accessibleFolders,
            List<PathPair> mounts,
            List<PathPair> observers) {
        this.packageName = packageName;
        this.uid = uid;
        this.targetSdkVersion = targetSdkVersion;
        this.flags = flags;
        this.targetPath = targetPath;
        this.accessibleFolders = immutableCopy(accessibleFolders);
        this.mounts = immutableCopy(mounts);
        this.observers = immutableCopy(observers);
    }

    public boolean enhancedIsolationEnabled() {
        return (flags & FLAG_ENHANCED_STORAGE_ISOLATION) != 0;
    }

    public PackageConfig withMaskedFlags(int value, int mask) {
        int merged = value | (~mask & flags);
        return new PackageConfig(
                packageName,
                uid,
                targetSdkVersion,
                merged,
                targetPath,
                accessibleFolders,
                mounts,
                observers);
    }

    public void applyMaskedFlags(int value, int mask) {
        flags = value | (~mask & flags);
    }

    private static <T> List<T> immutableCopy(List<T> values) {
        if (values == null || values.isEmpty()) {
            return Collections.emptyList();
        }
        return Collections.unmodifiableList(new ArrayList<T>(values));
    }
}
