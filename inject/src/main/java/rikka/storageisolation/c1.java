package rikka.storageisolation;

import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import rikka.storageisolation.d1;

public final class c1 implements IBinder.DeathRecipient {
    public final /* synthetic */ IBinder a;

    public c1(IBinder iBinder) {
        this.a = iBinder;
    }

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        this.a.unlinkToDeath(this, 0);
        Log.v(m0.b.a, "Storage Isolation stopped");
        Handler handler = d1.handler();
        if (handler != null) {
            handler.postDelayed(d1.c, 1000L);
        }
        d1.a.clear();
    }
}
