package rikka.storageisolation;

import android.util.Log;

/** Recovered synthetic callback used to invoke the connected core service. */
public final class b1 implements Runnable {
    public final d1.d a;

    public b1(d1.d callback) {
        this.a = callback;
    }

    @Override
    public void run() {
        try {
            this.a.a(d1.b);
        } catch (Throwable error) {
            Log.getStackTraceString(error);
            m0.b.getClass();
        }
    }
}
