package rikka.storageisolation;

import android.app.ActivityThread;
import android.app.ContextImpl;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.UserHandle;
import android.util.Log;

/** Recovered synthetic runnable that registers the package-change receiver. */
public final class e1 implements Runnable {
    public e1() {
    }

    @Override
    public void run() {
        s0.a receiver = s0.a;
        ActivityThread activityThread = ActivityThread.currentActivityThread();
        if (activityThread == null) {
            m0.b.b("ActivityThread is null");
            return;
        }
        ContextImpl context = activityThread.getSystemContext();
        if (context == null) {
            m0.b.b("context is null");
            return;
        }
        UserHandle all;
        try {
            all = (UserHandle) UserHandle.class.getDeclaredField("ALL").get(null);
        } catch (Throwable error) {
            Log.w(m0.b.a, "UserHandle.ALL", error);
            return;
        }
        IntentFilter filter = new IntentFilter();
        filter.addAction("android.intent.action.PACKAGE_ADDED");
        filter.addAction("android.intent.action.PACKAGE_REMOVED");
        filter.addDataScheme("package");
        HandlerThread thread = new HandlerThread("sr-PackageReceiver");
        thread.start();
        Handler handler = new Handler(thread.getLooper());
        try {
            Context.class.getDeclaredMethod(
                            "registerReceiverAsUser",
                            BroadcastReceiver.class,
                            UserHandle.class,
                            IntentFilter.class,
                            String.class,
                            Handler.class)
                    .invoke(context, receiver, all, filter, null, handler);
            m0.b.getClass();
        } catch (Throwable error) {
            Log.w(m0.b.a, "registerReceiver failed", error);
        }
    }
}
