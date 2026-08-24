package rikka.storageisolation;

import android.os.IBinder;
import android.util.Log;

/** Recovered death recipient for the module core service. */
public final class z0 implements IBinder.DeathRecipient {
    public z0() {
    }

    @Override
    public void binderDied() {
        a1.c = null;
        a1.b.set(false);
        Log.i(m0.b.a, "service is dead");
    }
}
