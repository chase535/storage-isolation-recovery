package rikka.storageisolation;

import android.app.ActivityThread;
import android.app.ContextImpl;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.UserHandle;
import android.util.Log;
import java.util.ArrayList;
import java.util.Arrays;
import rikka.storageisolation.PackageReceiver;

public final class SystemProcess extends ServiceManagerHook {
    public static final SystemServerBridge BRIDGE = new SystemServerBridge();
    public static final ArrayList<String> REQUIRED_SERVICES;
    public ArrayList<String> pendingServices = new ArrayList<>();

    static {
        ArrayList<String> serviceNames = new ArrayList<>();
        REQUIRED_SERVICES = serviceNames;
        serviceNames.add("package");
        serviceNames.add("user");
        serviceNames.add("activity");
        serviceNames.add("appops");
        serviceNames.add("mount");
        serviceNames.add("input");
        serviceNames.add("launcherapps");
        if (Build.VERSION.SDK_INT >= 30) {
            serviceNames.add("permissionmgr");
        }
    }

    public static boolean execTransact(
            int transactionCode, long dataPointer, long replyPointer, int flags) {
        boolean handled;
        Parcel data = NativeParcelCompat.obtainFromNativePointer(dataPointer);
        Parcel reply = NativeParcelCompat.obtainFromNativePointer(replyPointer);
        if (data == null) {
            return false;
        }
        int originalPosition = data.dataPosition();
        boolean authorized = true;
        try {
            data.enforceInterface("android.app.IActivityManager");
            if (data.readInt() == 2) {
                String variant = RuntimeState.moduleVariant;
                int separator = variant.lastIndexOf(':');
                authorized = separator > 0
                        && transactionCode == Integer.parseInt(
                                variant.substring(separator + 1));
            }
        } catch (Throwable malformedTransaction) {
            authorized = false;
        } finally {
            data.setDataPosition(originalPosition);
        }
        if (!authorized) {
            return false;
        }
        try {
            BRIDGE.getClass();
            handled = SystemServerBridge.onTransact(data, reply);
        } catch (Exception error) {
            if ((flags & IBinder.FLAG_ONEWAY) != 0) {
                Logger.INSTANCE.warn(error,
                        "Caught a Exception from the binder stub implementation.");
            } else {
                reply.setDataPosition(0);
                reply.writeException(error);
            }
            handled = true;
        }
        if (handled) {
            data.recycle();
            if (reply != null) {
                reply.recycle();
            }
        }
        return handled;
    }

    public static void main(String[] arguments) {
        Logger.INSTANCE = new Logger("SRSystemServer");
        Logger.debug("main: %s", Arrays.toString(arguments));
        if (arguments != null) {
            for (String argument : arguments) {
                if (argument.startsWith("--version-code=")) {
                    try {
                        RuntimeState.moduleVersionCode =
                                Integer.parseInt(argument.substring(15));
                    } catch (Throwable invalidVersionCode) {
                    }
                } else if (argument.startsWith("--version-name=")) {
                    RuntimeState.moduleVersionName = argument.substring(15);
                } else if (argument.startsWith("--variant=")) {
                    RuntimeState.moduleVariant = argument.substring(10);
                }
            }
        }
        Logger.debug("Module %s %s %d", RuntimeState.moduleVersionName,
                RuntimeState.moduleVariant, RuntimeState.moduleVersionCode);
        try {
            new SystemProcess().install();
            Log.i(Logger.INSTANCE.tag, "install");
        } catch (Throwable error) {
            Logger.INSTANCE.warn(error, "install failed");
        }
    }

    @Override // ServiceManagerHook
    public final void onServiceAdded(String serviceName) throws InterruptedException {
        if (this.pendingServices == null) {
            return;
        }
        ArrayList<String> requiredServices = REQUIRED_SERVICES;
        if (requiredServices.contains(serviceName)) {
            this.pendingServices.add(serviceName);
            if (this.pendingServices.containsAll(requiredServices)) {
                this.pendingServices = null;
                Log.v(Logger.INSTANCE.tag, "waiting for service...");
                int retriesRemaining = 20;
                while (retriesRemaining > 0) {
                    if (SystemServerBridge.coreService != null
                            && SystemServerBridge.serviceReady.get()) {
                        Log.i(Logger.INSTANCE.tag, "service is ready");
                        return;
                    }
                    if (SystemServerBridge.coreService != null) {
                        Logger.INSTANCE.warn("service is not ready, %d retries left...",
                                retriesRemaining);
                    } else {
                        Logger.INSTANCE.warn("service is not started, %d retries left...",
                                retriesRemaining);
                    }
                    retriesRemaining--;
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException error) {
                        Log.e(Logger.INSTANCE.tag, Log.getStackTraceString(error));
                    }
                }
            }
        }
    }

    @Override // ServiceManagerHook
    public final IBinder onServiceAdding(String serviceName, IBinder service) {
        Logger.debug("add service %s", serviceName);
        if ("activity".equals(serviceName)) {
            try {
                new Handler(Looper.getMainLooper()).post(new PackageReceiverRegistration());
            } catch (Throwable error) {
                Log.w(Logger.INSTANCE.tag, "post", error);
            }
        }
        return service;
    }

    @Override // ServiceManagerHook
    public final IBinder onServiceLookup(String serviceName, IBinder service) {
        if (!"vold".equals(serviceName)) {
            return service;
        }
        Logger.debug("getService %s %s", serviceName, service);
        return new VoldBinderHook(service);
    }
}
