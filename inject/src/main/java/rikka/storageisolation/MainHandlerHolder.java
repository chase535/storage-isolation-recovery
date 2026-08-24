package rikka.storageisolation;

import android.os.Handler;
import android.os.Looper;

public final class MainHandlerHolder {
    public static final Handler MAIN_HANDLER;

    static {
        Looper mainLooper = Looper.getMainLooper();
        if (mainLooper != null) {
            Logger.INSTANCE.getClass();
            MAIN_HANDLER = new Handler(mainLooper);
        } else {
            Logger.INSTANCE.warn("HandleHolder: looper is null, how could this happen?");
            MAIN_HANDLER = null;
        }
    }

    private MainHandlerHolder() {
    }
}
