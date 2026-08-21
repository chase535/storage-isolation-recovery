package rikka.storageisolation;

import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.ServiceManager;
import android.util.Log;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/** Connection and configuration state shared by provider-process hooks. */
public final class d1 {
    private static final int ACTIVITY_MANAGER_BRIDGE_TRANSACTION = 1600082770;
    private static final int ACTION_GET_BINDER = 2;
    private static final long RETRY_DELAY_MILLIS = 1_000L;

    public static final Map<String, ModulePackageConfig> a =
            Collections.synchronizedMap(new HashMap<>());
    public static i0 b;
    public static final a c = new a();
    public static final b d = new b();

    private d1() {
    }

    public static Handler handler() {
        return HandlerHolder.INSTANCE;
    }

    public static final class a implements Runnable {
        @Override
        public void run() {
            IBinder bridge = requestBridgeBinder();
            if (bridge == null) {
                Log.v(m0.b.a, "Storage Isolation not started, wait 1s");
                scheduleRetry();
                return;
            }

            try {
                bridge.linkToDeath(new c1(bridge), 0);
                IInterface local = bridge.queryLocalInterface(
                        "moe.shizuku.redirectstorage.IService");
                i0 service = local instanceof i0
                        ? (i0) local : new i0.a.C0001a(bridge);
                d1.b = service;
                service.a(d1.d);
            } catch (Throwable error) {
                Log.e(m0.b.a, Log.getStackTraceString(error));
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
                if (!activity.transact(ACTIVITY_MANAGER_BRIDGE_TRANSACTION, data, reply, 0)) {
                    return null;
                }
                reply.readException();
                return reply.readStrongBinder();
            } catch (Throwable error) {
                Log.w(m0.b.a, "request bridge binder", error);
                return null;
            } finally {
                data.recycle();
                reply.recycle();
            }
        }

        private void scheduleRetry() {
            Handler handler = d1.handler();
            if (handler != null) {
                handler.removeCallbacks(this);
                handler.postDelayed(this, RETRY_DELAY_MILLIS);
            }
        }
    }

    public static final class b extends y0 {
    }

    private static final class HandlerHolder {
        private static final Handler INSTANCE = create();

        private static Handler create() {
            Looper looper = Looper.getMainLooper();
            if (looper == null) {
                m0.b.b("HandlerHolder: main looper is null");
                return null;
            }
            return new Handler(looper);
        }
    }

    public interface d {
        void a(i0 service) throws android.os.RemoteException;
    }

    public static ModulePackageConfig a(int uid) {
        ModulePackageConfig config = a.get(b(uid));
        return config != null && (config.d & 2048) != 0 ? config : null;
    }

    public static String b(int uid) {
        return Integer.toString(uid);
    }

    public static void c(final d callback) {
        Handler handler = handler();
        if (handler == null) {
            return;
        }
        handler.post(() -> {
            try {
                callback.a(d1.b);
            } catch (Throwable error) {
                Log.w(m0.b.a, "service callback", error);
            }
        });
    }
}
