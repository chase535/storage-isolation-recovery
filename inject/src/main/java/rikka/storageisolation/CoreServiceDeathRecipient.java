package rikka.storageisolation;

import android.os.IBinder;
import android.util.Log;

/** Recovered death recipient for the module core service. */
public final class CoreServiceDeathRecipient implements IBinder.DeathRecipient {
    public CoreServiceDeathRecipient() {
    }

    @Override
    public void binderDied() {
        SystemServerBridge.coreService = null;
        SystemServerBridge.serviceReady.set(false);
        Log.i(Logger.INSTANCE.tag, "service is dead");
    }
}
