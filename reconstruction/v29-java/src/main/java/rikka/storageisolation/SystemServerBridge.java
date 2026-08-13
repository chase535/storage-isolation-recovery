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

/**
 * Readable reconstruction of the {@code __SR} system_server bridge.
 *
 * <p>The descriptor, action numbers, field order and authorization decisions
 * are direct transcriptions of {@code a1.smali}.  Logging is simplified; it is
 * not part of the Binder protocol.</p>
 */
public final class SystemServerBridge {
    public static final String DESCRIPTOR = "android.app.IActivityManager";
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
                int[] uids = data.createIntArray();
                if (uids != null) {
                    for (int uid : uids) {
                        ISOLATED_UIDS.add(uid);
                    }
                }
                writeNoException(reply);
                return true;
            case ACTION_GET_VERSION:
                if (reply != null) {
                    reply.writeNoException();
                    reply.writeString(MergedRuntimeState.moduleVersionName);
                    reply.writeInt(MergedRuntimeState.moduleVersionCode);
                    reply.writeString(MergedRuntimeState.moduleVariant);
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

    private static boolean receiveCoreBinder(IBinder binder, Parcel reply) {
        long identity = Binder.clearCallingIdentity();
        try {
            if (binder != null) {
                coreService = binder;
                try {
                    binder.linkToDeath(() -> {
                        coreService = null;
                        SERVICE_READY.set(false);
                        Log.i(TAG, "service is dead");
                    }, 0);
                } catch (RemoteException ignored) {
                }
            }
        } finally {
            Binder.restoreCallingIdentity(identity);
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
            Parcel data, Parcel reply, boolean applications) {
        long queryFlags = data.readLong();
        int userId = data.readInt();
        List list;

        long identity = Binder.clearCallingIdentity();
        try {
            IPackageManager packageManager =
                    PackageManagerHolder.PACKAGE_MANAGER.getServiceInterface();
            ParceledListSlice slice;
            if (applications) {
                slice = Build.VERSION.SDK_INT >= 33
                        ? packageManager.getInstalledApplications(queryFlags, userId)
                        : packageManager.getInstalledApplications((int) queryFlags, userId);
            } else {
                slice = Build.VERSION.SDK_INT >= 33
                        ? packageManager.getInstalledPackages(queryFlags, userId)
                        : packageManager.getInstalledPackages((int) queryFlags, userId);
            }
            list = slice == null || slice.getList() == null
                    ? Collections.emptyList()
                    : slice.getList();
        } catch (Throwable ignored) {
            list = Collections.emptyList();
        } finally {
            Binder.restoreCallingIdentity(identity);
        }

        if (reply != null) {
            reply.writeNoException();
            new ParcelableListSlice(list).writeToParcel(reply, 0);
        }
    }

    private static void writeNoException(Parcel reply) {
        if (reply != null) {
            reply.writeNoException();
        }
    }
}
