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
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import rikka.parcelablelist.ParcelableListSlice;

public final class SystemServerBridge {
    public static final Set<Integer> isolatedUids =
            Collections.synchronizedSet(new ArraySet());
    public static final AtomicBoolean serviceReady = new AtomicBoolean(false);
    public static IBinder coreService;

    public static boolean onTransact(Parcel data, Parcel reply) {
        long callingIdentity;
        List applicationList;
        ParceledListSlice installedApplications = null;
        List packageList;
        ParceledListSlice installedPackages = null;
        data.enforceInterface("android.app.IActivityManager");
        int action = data.readInt();
        Logger logger = Logger.INSTANCE;
        Object[] logArguments = {Integer.valueOf(action),
                Integer.valueOf(Binder.getCallingUid()),
                Integer.valueOf(Binder.getCallingPid())};
        logger.getClass();
        Logger.debug("sr from am: action=%d, callingUid=%d, callingPid=%d", logArguments);
        AtomicBoolean ready = serviceReady;
        if (action == 2) {
            if (!ready.get()) {
                Logger.INSTANCE.warn("get binder called while server is not ready");
                return false;
            }
            if (reply != null) {
                reply.writeNoException();
                Logger savedBinderLogger = Logger.INSTANCE;
                Object[] savedBinderArguments = {coreService};
                savedBinderLogger.getClass();
                Logger.debug("saved binder is %s", savedBinderArguments);
                reply.writeStrongBinder(coreService);
            }
            return true;
        }
        if (Binder.getCallingUid() != 0) {
            Logger.INSTANCE.warn("action %d called from non-root", Integer.valueOf(action));
            return false;
        }
        if (action == 1) {
            IBinder receivedService = data.readStrongBinder();
            callingIdentity = Binder.clearCallingIdentity();
            try {
                Logger.INSTANCE.getClass();
                Logger.debug("sendBinder: %s", receivedService);
                if (receivedService != null) {
                    coreService = receivedService;
                    try {
                        receivedService.linkToDeath(new CoreServiceDeathRecipient(), 0);
                    } catch (RemoteException linkFailure) {
                    }
                }
            } finally {
                Binder.restoreCallingIdentity(callingIdentity);
            }
            if (reply != null) {
                reply.writeNoException();
            }
            return true;
        }
        if (action == 3) {
            ready.set(true);
            Logger readyLogger = Logger.INSTANCE;
            Object[] readyArguments = {Boolean.toString(ready.get())};
            readyLogger.getClass();
            Log.i(readyLogger.tag,
                    String.format(Locale.ENGLISH, "notify started, %s", readyArguments));
            if (reply != null) {
                reply.writeNoException();
            }
            return true;
        }
        Set<Integer> isolatedUidSet = isolatedUids;
        if (action == 4) {
            int uid = data.readInt();
            boolean isolated = data.readByte() != 0;
            if (uid > 0) {
                if (isolated) {
                    isolatedUidSet.add(Integer.valueOf(uid));
                    Logger addLogger = Logger.INSTANCE;
                    Object[] addArguments = {Integer.valueOf(uid)};
                    addLogger.getClass();
                    Logger.debug("add isolated uid %d", addArguments);
                } else {
                    isolatedUidSet.remove(Integer.valueOf(uid));
                    Logger removeLogger = Logger.INSTANCE;
                    Object[] removeArguments = {Integer.valueOf(uid)};
                    removeLogger.getClass();
                    Logger.debug("remove isolated uid %d", removeArguments);
                }
            }
            if (reply != null) {
                reply.writeNoException();
            }
            return true;
        }
        if (action == 5) {
            int[] receivedUids = data.createIntArray();
            if (receivedUids != null) {
                for (int uid : receivedUids) {
                    isolatedUidSet.add(Integer.valueOf(uid));
                    Logger addLogger = Logger.INSTANCE;
                    Object[] addArguments = {Integer.valueOf(uid)};
                    addLogger.getClass();
                    Logger.debug("add isolated uid %d", addArguments);
                }
            }
            if (reply != null) {
                reply.writeNoException();
            }
            return true;
        }
        if (action == 6) {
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
        }
        LazyServiceBinder<IPackageManager> packageManager =
                PackageManagerHolder.PACKAGE_MANAGER;
        if (action == 7) {
            long flags = data.readLong();
            int userId = data.readInt();
            callingIdentity = Binder.clearCallingIdentity();
            try {
                try {
                    IPackageManager packageManagerService =
                            packageManager.getServiceInterface();
                    if (Build.VERSION.SDK_INT >= 37) {
                        installedPackages = PackageManagerApi37.getInstalledPackages(
                                packageManagerService, flags, userId);
                    } else if (Build.VERSION.SDK_INT >= 33) {
                        installedPackages = packageManagerService
                                .getInstalledPackages(flags, userId);
                    } else {
                        installedPackages = packageManagerService
                                .getInstalledPackages((int) flags, userId);
                    }
                    packageList = installedPackages == null
                            || installedPackages.getList() == null
                            ? Collections.emptyList() : installedPackages.getList();
                } catch (Throwable packageQueryFailure) {
                    packageList = Collections.emptyList();
                }
            } finally {
                Binder.restoreCallingIdentity(callingIdentity);
            }
            Logger packagesLogger = Logger.INSTANCE;
            Object[] packagesArguments = {Integer.valueOf(userId)};
            packagesLogger.getClass();
            Log.i(packagesLogger.tag, String.format(Locale.ENGLISH,
                    "getInstalledPackages returns list with size %d", packagesArguments));
            if (reply != null) {
                reply.writeNoException();
                new ParcelableListSlice(packageList).writeToParcel(reply, 0);
            }
            return true;
        }
        if (action != 8) {
            Logger.INSTANCE.warn("unknown action %d", Integer.valueOf(action));
            return false;
        }
        long flags = data.readLong();
        int userId = data.readInt();
        callingIdentity = Binder.clearCallingIdentity();
        try {
            try {
                installedApplications = Build.VERSION.SDK_INT >= 33
                        ? packageManager.getServiceInterface()
                                .getInstalledApplications(flags, userId)
                        : packageManager.getServiceInterface()
                                .getInstalledApplications((int) flags, userId);
                applicationList = installedApplications == null
                        || installedApplications.getList() == null
                        ? Collections.emptyList() : installedApplications.getList();
            } catch (Throwable applicationQueryFailure) {
                applicationList = Collections.emptyList();
            }
        } finally {
            Binder.restoreCallingIdentity(callingIdentity);
        }
        Logger applicationsLogger = Logger.INSTANCE;
        Object[] applicationsArguments = {Integer.valueOf(userId)};
        applicationsLogger.getClass();
        Log.i(applicationsLogger.tag, String.format(Locale.ENGLISH,
                "getInstalledApplications returns list with size %d", applicationsArguments));
        if (reply != null) {
            reply.writeNoException();
            new ParcelableListSlice(applicationList).writeToParcel(reply, 0);
        }
        return true;
    }

}
