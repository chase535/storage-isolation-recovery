package rikka.storageisolation;

import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.ServiceManager;
import android.util.Log;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/** Connection and configuration state shared by provider-process hooks. */
public final class ConfigServiceClient {
    private static final int ACTIVITY_MANAGER_BRIDGE_TRANSACTION = 1600082770;
    private static final int ACTION_GET_BINDER = 2;
    private static final long RETRY_DELAY_MILLIS = 1_000L;

    public static final Map<String, ModulePackageConfig> configsByUid =
            Collections.synchronizedMap(new HashMap<>());
    public static CoreService service;
    public static final ConnectRunnable connectRunnable = new ConnectRunnable();
    public static final ConfigCallback configCallback = new ConfigCallback();

    private ConfigServiceClient() {
    }

    public static final class ConnectRunnable implements Runnable {
        @Override
        public void run() {
            IBinder bridge = requestBridgeBinder();
            if (bridge == null) {
                Log.v(Logger.INSTANCE.tag, "Storage Isolation not started, wait 1s");
                scheduleRetry();
                return;
            }

            try {
                bridge.linkToDeath(new ConfigServiceDeathRecipient(bridge), 0);
                IInterface local = bridge.queryLocalInterface(
                        "moe.shizuku.redirectstorage.IService");
                CoreService service = local instanceof CoreService
                        ? (CoreService) local : new CoreServiceProxy(bridge);
                ConfigServiceClient.service = service;
                service.registerApplication(ConfigServiceClient.configCallback);
            } catch (Throwable error) {
                Log.e(Logger.INSTANCE.tag, Log.getStackTraceString(error));
                scheduleRetry();
            }
        }

        private static IBinder requestBridgeBinder() {
            IBinder activity = ServiceManager.getService("activity");
            if (activity == null) {
                return null;
            }

            Parcel data = Parcel.obtain();
            Parcel reply = Parcel.obtain();
            try {
                data.writeInterfaceToken("android.app.IActivityManager");
                data.writeInt(ACTION_GET_BINDER);
                activity.transact(ACTIVITY_MANAGER_BRIDGE_TRANSACTION, data, reply, 0);
                reply.readException();
                return reply.readStrongBinder();
            } catch (Throwable error) {
                Log.e(Logger.INSTANCE.tag, Log.getStackTraceString(error));
                return null;
            } finally {
                data.recycle();
                reply.recycle();
            }
        }

        private void scheduleRetry() {
            Handler handler = MainHandlerHolder.MAIN_HANDLER;
            if (handler != null) {
                handler.postDelayed(this, RETRY_DELAY_MILLIS);
            }
        }
    }

    public static final class ConfigCallback extends StorageIsolationApplicationCallback {
    }

    public interface ServiceConsumer {
        void accept(CoreService service) throws android.os.RemoteException;
    }

    public static ModulePackageConfig getEnabledConfig(int uid) {
        ModulePackageConfig config = configsByUid.get(configKeyForUid(uid));
        return config != null && (config.flags & 2048) != 0 ? config : null;
    }

    public static String configKeyForUid(int uid) {
        return "" + uid;
    }

    public static void withService(final ServiceConsumer consumer) {
        Handler handler = MainHandlerHolder.MAIN_HANDLER;
        if (handler == null) {
            return;
        }
        handler.post(new ConfigServiceDispatchRunnable(consumer));
    }
}
