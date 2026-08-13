package rikka.storageisolation;

import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import rikka.storageisolation.d1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class c1 implements IBinder.DeathRecipient {
    public final /* synthetic */ IBinder a;

    /* JADX DEBUG: Incorrect args count in method signature: ()V */
    public c1(IBinder iBinder) {
        this.a = iBinder;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        this.a.unlinkToDeath(this, 0);
        Log.v(m0.b.a, "Storage Isolation stopped");
        Handler handler = d1.c.a;
        if (handler != null) {
            handler.postDelayed(d1.c, 1000L);
        }
        d1.a.clear();
    }
}
