package rikka.storageisolation;

import android.os.Handler;
import android.os.Looper;

public final class d1$c {
    public static final Handler a;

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

    private d1$c() {
    }
}
