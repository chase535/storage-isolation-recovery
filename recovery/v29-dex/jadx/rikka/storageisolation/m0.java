package rikka.storageisolation;

import android.util.Log;
import java.util.Locale;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class m0 {
    public static m0 b = new m0("SRHook");
    public final String a;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public m0(String str) {
        this.a = str;
    }

    public static void a(String str, Object... objArr) {
        String.format(Locale.ENGLISH, str, objArr);
    }

    public final void b(String str) {
        Log.w(this.a, str);
    }

    public final void c(String str, Object... objArr) {
        Log.w(this.a, String.format(Locale.ENGLISH, str, objArr));
    }

    public final void d(Throwable th, String str, Object... objArr) {
        Log.w(this.a, String.format(Locale.ENGLISH, str, objArr), th);
    }
}
