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
import rikka.storageisolation.i0;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class d1 {
    public static i0 b;
    public static final Map<String, ModulePackageConfig> a = Collections.synchronizedMap(new HashMap());
    public static final a c = new a();
    public static final b d = new b();

    public class a implements Runnable {
        /* JADX DEBUG: Another duplicated slice has different insns count: {[]}, finally: {[INVOKE, INVOKE, MOVE_EXCEPTION, SGET, INVOKE, IGET, INVOKE, MOVE_EXCEPTION] complete} */
        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // java.lang.Runnable
        public final void run() {
            IBinder strongBinder;
            IBinder service = ServiceManager.getService("activity");
            if (service == null) {
                strongBinder = null;
            } else {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.app.IActivityManager");
                    parcelObtain.writeInt(2);
                    service.transact(1600082770, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    strongBinder = parcelObtain2.readStrongBinder();
                    if (strongBinder != null) {
                    }
                } finally {
                    try {
                    } finally {
                    }
                }
                strongBinder = null;
            }
            if (strongBinder == null) {
                Log.v(m0.b.a, "Storage Isolation not started, wait 1s");
                Handler handler = c.a;
                if (handler != null) {
                    handler.postDelayed(this, 1000L);
                    return;
                }
                return;
            }
            try {
                strongBinder.linkToDeath(new c1(strongBinder), 0);
                int i = i0.a.a;
                IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("moe.shizuku.redirectstorage.IService");
                i0 c0001a = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof i0)) ? new i0.a.C0001a(strongBinder) : (i0) iInterfaceQueryLocalInterface;
                d1.b = c0001a;
                c0001a.a(d1.d);
            } catch (Throwable th) {
                Log.e(m0.b.a, Log.getStackTraceString(th));
                Handler handler2 = c.a;
                if (handler2 != null) {
                    handler2.postDelayed(this, 1000L);
                }
            }
        }
    }

    public class b extends y0 {
    }

    public static class c {
        public static final Handler a;

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        static {
            Looper mainLooper = Looper.getMainLooper();
            if (mainLooper != null) {
                m0.b.getClass();
                a = new Handler(mainLooper);
            } else {
                m0.b.b("HandleHolder: looper is null, how could this happen?");
                a = null;
            }
        }
    }

    public interface d {
        void a(i0 i0Var);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static ModulePackageConfig a(int i) {
        ModulePackageConfig modulePackageConfig = a.get(b(i));
        if (modulePackageConfig == null || (modulePackageConfig.d & 2048) == 0) {
            return null;
        }
        return modulePackageConfig;
    }

    public static String b(int i) {
        return "" + i;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void c(final d dVar) {
        Handler handler = c.a;
        if (handler != null) {
            handler.post(new Runnable() { // from class: rikka.storageisolation.b1
                /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        dVar.a(d1.b);
                    } catch (Throwable th) {
                        m0 m0Var = m0.b;
                        Log.getStackTraceString(th);
                        m0Var.getClass();
                    }
                }
            });
        }
    }
}
