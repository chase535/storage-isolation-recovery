package rikka.storageisolation;

import android.os.IVold;
import android.util.Log;
import java.util.HashSet;
import java.util.Locale;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class l1 extends IVold.Stub implements g0<IVold> {
    public static final HashSet b = h1.a(IVold.Stub.class, l1.class);
    public final IVold a;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public l1(IVold iVold) {
        this.a = iVold;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return b.contains(Integer.valueOf(i));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final void remountUid(int i, int i2) {
        String str = (String) m1.c.get(Integer.valueOf(i2));
        boolean z = true;
        if (str == null) {
            str = String.format(Locale.ENGLISH, "unknown (%d)", Integer.valueOf(i2));
        }
        m0 m0Var = m0.b;
        Object[] objArr = {Integer.valueOf(i), str};
        m0Var.getClass();
        Locale locale = Locale.ENGLISH;
        Log.v(m0Var.a, String.format(locale, "remountUid: uid=%d, remountMode=%s", objArr));
        if (a1.a.contains(Integer.valueOf(i))) {
            m0 m0Var2 = m0.b;
            Object[] objArr2 = {Integer.valueOf(i)};
            m0Var2.getClass();
            Log.i(m0Var2.a, String.format(locale, "remountUid: isolation is enabled for uid %d, skip", objArr2));
            z = false;
        } else {
            m0 m0Var3 = m0.b;
            Object[] objArr3 = {Integer.valueOf(i)};
            m0Var3.getClass();
            Log.v(m0Var3.a, String.format(locale, "remountUid: isolation is not enabled for uid %d", objArr3));
        }
        if (z) {
            this.a.remountUid(i, i2);
        }
    }
}
