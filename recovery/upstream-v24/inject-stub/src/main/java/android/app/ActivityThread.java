package android.app;

import android.os.Looper;

public class ActivityThread {

    public static ActivityThread currentActivityThread() {
        throw new RuntimeException("STUB");
    }

    public Looper getLooper() {
        throw new RuntimeException("STUB");
    }

    public Application getApplication() {
        throw new RuntimeException("STUB");
    }

    public ContextImpl getSystemContext() {
        throw new RuntimeException("STUB");
    }
}
