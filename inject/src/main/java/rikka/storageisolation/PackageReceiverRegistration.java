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
public final class PackageReceiverRegistration implements Runnable {
    public PackageReceiverRegistration() {
    }

    @Override
    public void run() {
        PackageReceiver.Receiver receiver = PackageReceiver.RECEIVER;
        ActivityThread activityThread = ActivityThread.currentActivityThread();
        if (activityThread == null) {
            Logger.INSTANCE.warn("ActivityThread is null");
            return;
        }
        ContextImpl context = activityThread.getSystemContext();
        if (context == null) {
            Logger.INSTANCE.warn("context is null");
            return;
        }
        UserHandle allUsers;
        try {
            allUsers = (UserHandle) UserHandle.class.getDeclaredField("ALL").get(null);
        } catch (Throwable error) {
            Log.w(Logger.INSTANCE.tag, "UserHandle.ALL", error);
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
                    .invoke(context, receiver, allUsers, filter, null, handler);
        } catch (Throwable error) {
            Log.w(Logger.INSTANCE.tag, "registerReceiver failed", error);
        }
    }
}
