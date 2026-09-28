package rikka.storageisolation;

import android.content.pm.IPackageManager;
import android.content.pm.ParceledListSlice;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.ArraySet;
import android.util.Log;

import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;

import rikka.parcelablelist.ParcelableListSlice;

/** Handles the private system-server Binder bridge. */
public final class SystemServerBridge {
    public static final String DESCRIPTOR = "android.app.IActivityManager";
    /** Compatibility transaction used by the external root management daemon. */
    public static final int TRANSACTION = 0x5f5f5352;

    public static final int ACTION_SEND_BINDER = 1;
    public static final int ACTION_GET_BINDER = 2;
    public static final int ACTION_NOTIFY_STARTED = 3;
    public static final int ACTION_SET_UID_ISOLATED = 4;
    public static final int ACTION_ADD_ISOLATED_UIDS = 5;
    public static final int ACTION_GET_VERSION = 6;
    public static final int ACTION_GET_INSTALLED_PACKAGES = 7;
    public static final int ACTION_GET_INSTALLED_APPLICATIONS = 8;

    public static final Set<Integer> ISOLATED_UIDS =
            Collections.synchronizedSet(new ArraySet<>());
    public static final AtomicBoolean SERVICE_READY = new AtomicBoolean(false);
    public static IBinder coreService;

    private static final String TAG = "SRSystemServer";

    public SystemServerBridge() {
    }

    public static boolean onTransact(Parcel data, Parcel reply) {
        data.enforceInterface(DESCRIPTOR);
        int action = data.readInt();

        // Action 2 is intentionally the only action available to non-root.
        if (action == ACTION_GET_BINDER) {
            if (!SERVICE_READY.get()) {
                Log.w(TAG, "get binder called while server is not ready");
                return false;
            }
            if (reply != null) {
                reply.writeNoException();
                reply.writeStrongBinder(coreService);
            }
            return true;
        }

        if (Binder.getCallingUid() != 0) {
            Log.w(TAG, "bridge action " + action + " called from non-root");
            return false;
        }

        switch (action) {
            case ACTION_SEND_BINDER:
                return receiveCoreBinder(data.readStrongBinder(), reply);
            case ACTION_NOTIFY_STARTED:
                SERVICE_READY.set(true);
                writeNoException(reply);
                return true;
            case ACTION_SET_UID_ISOLATED:
                setUidIsolated(data.readInt(), data.readByte() != 0);
                writeNoException(reply);
                return true;
            case ACTION_ADD_ISOLATED_UIDS:
                int[] receivedUids = data.createIntArray();
                if (receivedUids != null) {
                    for (int uid : receivedUids) {
                        ISOLATED_UIDS.add(uid);
                    }
                }
                writeNoException(reply);
                return true;
            case ACTION_GET_VERSION:
                if (reply != null) {
                    reply.writeNoException();
                    reply.writeString(RuntimeState.moduleVersionName);
                    reply.writeInt(RuntimeState.moduleVersionCode);
                    String variant = RuntimeState.moduleVariant;
                    int separator = variant.lastIndexOf(':');
                    reply.writeString(separator > 0
                            ? variant.substring(0, separator) : variant);
                }
                return true;
            case ACTION_GET_INSTALLED_PACKAGES:
                writeInstalledList(data, reply, false);
                return true;
            case ACTION_GET_INSTALLED_APPLICATIONS:
                writeInstalledList(data, reply, true);
                return true;
            default:
                Log.w(TAG, "unknown bridge action " + action);
                return false;
        }
    }

    private static boolean receiveCoreBinder(IBinder receivedBinder, Parcel reply) {
        long callingIdentity = Binder.clearCallingIdentity();
        try {
            if (receivedBinder != null) {
                coreService = receivedBinder;
                try {
                    receivedBinder.linkToDeath(() -> {
                        coreService = null;
                        SERVICE_READY.set(false);
                        Log.i(TAG, "service is dead");
                    }, 0);
                } catch (RemoteException linkFailure) {
                }
            }
        } finally {
            Binder.restoreCallingIdentity(callingIdentity);
        }
        writeNoException(reply);
        return true;
    }

    private static void setUidIsolated(int uid, boolean isolated) {
        if (uid <= 0) {
            return;
        }
        if (isolated) {
            ISOLATED_UIDS.add(uid);
        } else {
            ISOLATED_UIDS.remove(uid);
        }
    }

    @SuppressWarnings({"rawtypes", "unchecked"})
    private static void writeInstalledList(
            Parcel data, Parcel reply, boolean queryApplications) {
        long queryFlags = data.readLong();
        int userId = data.readInt();
        List installedItems;

        long callingIdentity = Binder.clearCallingIdentity();
        try {
            IPackageManager packageManager =
                    PackageManagerHolder.PACKAGE_MANAGER.getServiceInterface();
            ParceledListSlice installedSlice;
            if (queryApplications) {
                installedSlice = Build.VERSION.SDK_INT >= 33
                        ? packageManager.getInstalledApplications(queryFlags, userId)
                        : packageManager.getInstalledApplications((int) queryFlags, userId);
            } else if (Build.VERSION.SDK_INT >= 37) {
                installedSlice = PackageManagerApi37.getInstalledPackages(
                        packageManager, queryFlags, userId);
            } else if (Build.VERSION.SDK_INT >= 33) {
                installedSlice = packageManager.getInstalledPackages(queryFlags, userId);
            } else {
                installedSlice = packageManager.getInstalledPackages((int) queryFlags, userId);
            }
            installedItems = installedSlice == null || installedSlice.getList() == null
                    ? Collections.emptyList()
                    : installedSlice.getList();
        } catch (Throwable packageQueryFailure) {
            installedItems = Collections.emptyList();
        } finally {
            Binder.restoreCallingIdentity(callingIdentity);
        }

        if (reply != null) {
            reply.writeNoException();
            new ParcelableListSlice(installedItems).writeToParcel(reply, 0);
        }
    }

    private static void writeNoException(Parcel reply) {
        if (reply != null) {
            reply.writeNoException();
        }
    }

}
