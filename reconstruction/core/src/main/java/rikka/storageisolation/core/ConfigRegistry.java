package rikka.storageisolation.core;

import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/** Pure reducer for callback transactions 2 and 4. Synchronize in the Android adapter. */
public final class ConfigRegistry {
    private final Map<String, PackageConfig> configs = new HashMap<String, PackageConfig>();

    /** Mirrors callback transaction 2: received entries are merged; stale entries are not cleared. */
    public void bindApplication(Collection<PackageConfig> incoming) {
        if (incoming == null) {
            return;
        }
        for (PackageConfig config : incoming) {
            if (config != null) {
                configs.put(key(config.uid), config);
            }
        }
    }

    public void setEnabled(int uid, boolean enabled, PackageConfig config) {
        if (enabled) {
            if (config != null) {
                configs.put(key(uid), config);
            }
        } else {
            configs.remove(key(uid));
        }
    }

    public void updateFlags(int uid, int value, int mask) {
        String key = key(uid);
        PackageConfig config = configs.get(key);
        if (config != null) {
            // The DEX mutates ModulePackageConfig.flags in place. This matters to
            // callers retaining the same Parcelable instance.
            config.applyMaskedFlags(value, mask);
        }
    }

    /** Mirrors d1.a(uid): disabled configs are intentionally hidden from provider policy. */
    public PackageConfig getEnabled(int uid) {
        PackageConfig config = configs.get(key(uid));
        return config != null && config.enhancedIsolationEnabled() ? config : null;
    }

    public void clear() {
        configs.clear();
    }

    public int size() {
        return configs.size();
    }

    private static String key(int uid) {
        return Integer.toString(uid);
    }
}
