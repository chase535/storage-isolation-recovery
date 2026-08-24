package rikka.storageisolation;

import android.util.Log;
import java.util.Locale;

public final class Logger {
    public static Logger INSTANCE = new Logger("SRHook");
    public final String tag;

    public Logger(String tag) {
        this.tag = tag;
    }

    public static void debug(String format, Object... arguments) {
        String.format(Locale.ENGLISH, format, arguments);
    }

    public final void warn(String message) {
        Log.w(this.tag, message);
    }

    public final void warn(String format, Object... arguments) {
        Log.w(this.tag, String.format(Locale.ENGLISH, format, arguments));
    }

    public final void warn(Throwable error, String format, Object... arguments) {
        Log.w(this.tag, String.format(Locale.ENGLISH, format, arguments), error);
    }
}
