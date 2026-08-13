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
import rikka.storageisolation.s0;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class SystemProcess extends u0 {
    public static final a1 c = new a1();
    public static final ArrayList d;
    public ArrayList b = new ArrayList();

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        ArrayList arrayList = new ArrayList();
        d = arrayList;
        arrayList.add("package");
        arrayList.add("user");
        arrayList.add("activity");
        arrayList.add("appops");
        arrayList.add("mount");
        arrayList.add("input");
        arrayList.add("launcherapps");
        if (Build.VERSION.SDK_INT >= 30) {
            arrayList.add("permissionmgr");
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static boolean execTransact(int i, long j, long j2, int i2) {
        boolean zA;
        Parcel parcelA = t0.a(j);
        Parcel parcelA2 = t0.a(j2);
        if (parcelA == null) {
            return false;
        }
        try {
            c.getClass();
            zA = a1.a(parcelA, parcelA2);
        } catch (Exception e) {
            if ((i2 & 1) != 0) {
                m0.b.d(e, "Caught a Exception from the binder stub implementation.", new Object[0]);
            } else {
                parcelA2.setDataPosition(0);
                parcelA2.writeException(e);
            }
            zA = true;
        }
        if (zA) {
            parcelA.recycle();
            if (parcelA2 != null) {
                parcelA2.recycle();
            }
        }
        return zA;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void main(String[] strArr) {
        m0.b = new m0("SRSystemServer");
        m0.a("main: %s", Arrays.toString(strArr));
        if (strArr != null) {
            for (String str : strArr) {
                if (str.startsWith("--version-code=")) {
                    try {
                        g.c = Integer.parseInt(str.substring(15));
                    } catch (Throwable unused) {
                    }
                } else if (str.startsWith("--version-name=")) {
                    g.d = str.substring(15);
                } else if (str.startsWith("--variant=")) {
                    g.e = str.substring(10);
                }
            }
        }
        m0 m0Var = m0.b;
        Object[] objArr = {g.d, g.e, Integer.valueOf(g.c)};
        m0Var.getClass();
        m0.a("Module %s %s %d", objArr);
        try {
            new SystemProcess().install();
            Log.i(m0.b.a, "install");
        } catch (Throwable th) {
            m0.b.d(th, "install failed", new Object[0]);
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.u0
    public final void a(String str) throws InterruptedException {
        if (this.b == null) {
            return;
        }
        ArrayList arrayList = d;
        if (arrayList.contains(str)) {
            this.b.add(str);
            if (this.b.containsAll(arrayList)) {
                this.b = null;
                Log.v(m0.b.a, "waiting for service...");
                int i = 20;
                while (i > 0) {
                    if (a1.c != null && a1.b.get()) {
                        Log.i(m0.b.a, "service is ready");
                        return;
                    }
                    if (a1.c != null) {
                        m0.b.c("service is not ready, %d retries left...", Integer.valueOf(i));
                    } else {
                        m0.b.c("service is not started, %d retries left...", Integer.valueOf(i));
                    }
                    i--;
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException e) {
                        Log.e(m0.b.a, Log.getStackTraceString(e));
                    }
                }
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.u0
    public final IBinder b(String str, IBinder iBinder) {
        m0.b.getClass();
        m0.a("add service %s", str);
        if ("activity".equals(str)) {
            try {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: rikka.storageisolation.e1
                    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                    @Override // java.lang.Runnable
                    public final void run() {
                        s0.a aVar = s0.a;
                        ActivityThread activityThreadCurrentActivityThread = ActivityThread.currentActivityThread();
                        if (activityThreadCurrentActivityThread == null) {
                            m0.b.b("ActivityThread is null");
                            return;
                        }
                        ContextImpl systemContext = activityThreadCurrentActivityThread.getSystemContext();
                        if (systemContext == null) {
                            m0.b.b("context is null");
                            return;
                        }
                        try {
                            UserHandle userHandle = (UserHandle) UserHandle.class.getDeclaredField("ALL").get(null);
                            IntentFilter intentFilter = new IntentFilter();
                            intentFilter.addAction("android.intent.action.PACKAGE_ADDED");
                            intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
                            intentFilter.addDataScheme("package");
                            HandlerThread handlerThread = new HandlerThread("sr-PackageReceiver");
                            handlerThread.start();
                            try {
                                Context.class.getDeclaredMethod("registerReceiverAsUser", BroadcastReceiver.class, UserHandle.class, IntentFilter.class, String.class, Handler.class).invoke(systemContext, s0.a, userHandle, intentFilter, null, new Handler(handlerThread.getLooper()));
                                m0.b.getClass();
                            } catch (Throwable th) {
                                Log.w(m0.b.a, "registerReceiver failed", th);
                            }
                        } catch (Throwable th2) {
                            Log.w(m0.b.a, "UserHandle.ALL", th2);
                        }
                    }
                });
            } catch (Throwable th) {
                Log.w(m0.b.a, "post", th);
            }
        }
        return iBinder;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.u0
    public final IBinder c(String str, IBinder iBinder) {
        if (!"vold".equals(str)) {
            return iBinder;
        }
        m0.b.getClass();
        m0.a("getService %s %s", str, iBinder);
        return new m1(iBinder);
    }
}
