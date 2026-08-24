package rikka.storageisolation;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.util.Log;
import java.util.List;
import java.util.Locale;
import rikka.parcelablelist.ParcelableListSlice;

public abstract class StorageIsolationApplicationStub extends Binder implements IInterface {
    @SuppressWarnings("this-escape")
    public StorageIsolationApplicationStub() {
        attachInterface(this, "rikka.storageisolation.IStorageIsolationApplication");
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws android.os.RemoteException {
        Bundle payload;
        if (transactionCode == INTERFACE_TRANSACTION) {
            reply.writeString("rikka.storageisolation.IStorageIsolationApplication");
            return true;
        }
        switch (transactionCode) {
            case 2:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                payload = data.readInt() != 0 ? Bundle.CREATOR.createFromParcel(data) : null;
                if (payload != null) {
                    payload.setClassLoader(ParcelableListSlice.class.getClassLoader());
                    ParcelableListSlice configSlice =
                            (ParcelableListSlice) payload.getParcelable("a3");
                    if (configSlice == null) {
                        Logger.INSTANCE.warn("bindApplication: slice is null");
                    } else {
                        List<ModulePackageConfig> configs = configSlice.list;
                        if (configs == null) {
                            Logger.INSTANCE.warn("bindApplication: list is null");
                        } else {
                            for (ModulePackageConfig config : configs) {
                                String packageName = config.packageName;
                                ConfigServiceClient.configsByUid.put(
                                        ConfigServiceClient.configKeyForUid(config.uid), config);
                                Logger.debug("bindApplication: received config %s", config);
                            }
                            Log.v(Logger.INSTANCE.tag, String.format(Locale.ENGLISH,
                                    "bindApplication: received %d configs", configs.size()));
                        }
                    }
                }
                return true;
            case 3:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readLong();
                data.readLong();
                return true;
            case 4:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                payload = data.readInt() != 0 ? Bundle.CREATOR.createFromParcel(data) : null;
                if (payload != null) {
                    payload.setClassLoader(ParcelableListSlice.class.getClassLoader());
                    String changeType = payload.getString("a1");
                    String packageName = payload.getString("a3");
                    int uid = payload.getInt("a4");
                    if (packageName == null) {
                        Logger.INSTANCE.warn("onConfigurationChanged: package name is null");
                    } else if ("a1".equals(changeType)) {
                        boolean enabled = payload.getBoolean("a2", false);
                        String configKey = ConfigServiceClient.configKeyForUid(uid);
                        if (enabled) {
                            ModulePackageConfig config =
                                    (ModulePackageConfig) payload.getParcelable("a5");
                            if (config == null) {
                                Logger.INSTANCE.warn("onConfigurationChanged: config is null");
                            } else {
                                ConfigServiceClient.configsByUid.put(configKey, config);
                                Logger.debug("onConfigurationChanged: update config for %s",
                                        configKey);
                            }
                        } else {
                            ConfigServiceClient.configsByUid.remove(configKey);
                            Logger.debug("onConfigurationChanged: remove config %s", configKey);
                        }
                    } else if ("a2".equals(changeType)) {
                        int enabledFlags = payload.getInt("a2", 0);
                        int disabledFlags = payload.getInt("a6", 0);
                        String configKey = ConfigServiceClient.configKeyForUid(uid);
                        ModulePackageConfig config =
                                ConfigServiceClient.configsByUid.get(configKey);
                        if (config == null) {
                            Logger.INSTANCE.warn("onConfigurationChanged: config is null");
                        } else {
                            config.flags = enabledFlags | ((~disabledFlags) & config.flags);
                            Logger.debug("onConfigurationChanged: update flags for %s",
                                    configKey);
                        }
                    }
                }
                return true;
            case 5:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readInt();
                return true;
            case 6:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readInt();
                data.readInt();
                return true;
            case 7:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readInt();
                return true;
            case 8:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                return true;
            case 9:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readString();
                return true;
            case 10:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readString();
                return true;
            case 11:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readInt();
                data.readInt();
                return true;
            case 12:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                return true;
            case 13:
                data.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                data.readString();
                return true;
            default:
                return super.onTransact(transactionCode, data, reply, flags);
        }
    }
}
