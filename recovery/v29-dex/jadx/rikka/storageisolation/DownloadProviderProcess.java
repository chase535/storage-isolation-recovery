package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import java.util.Arrays;
import rikka.storageisolation.d1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class DownloadProviderProcess extends u0 {

    public class a extends b {
        public a(IBinder iBinder) {
            super(iBinder);
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // rikka.storageisolation.b
        public final void a(ContentProviderHolder contentProviderHolder) {
            Handler handler;
            if ("downloads".equals(contentProviderHolder.info.authority)) {
                contentProviderHolder.provider = new n(contentProviderHolder.provider, v.a);
                if (d1.b == null && (handler = d1.c.a) != null) {
                    d1.a aVar = d1.c;
                    handler.removeCallbacks(aVar);
                    handler.post(aVar);
                }
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        if (Build.VERSION.SDK_INT >= 28) {
            f0.b("L");
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void main(String[] strArr) {
        m0.b = new m0("SRMediaProvider");
        m0.a("main: %s", Arrays.toString(strArr));
        int i = -1;
        if (strArr != null) {
            for (String str : strArr) {
                if (str.startsWith("--version-code=")) {
                    try {
                        i = Integer.parseInt(str.substring(15));
                    } catch (Throwable unused) {
                    }
                }
            }
        }
        m0 m0Var = m0.b;
        Object[] objArr = {Integer.valueOf(i)};
        m0Var.getClass();
        m0.a("version code %d", objArr);
        try {
            new DownloadProviderProcess().install();
            Log.i(m0.b.a, "install");
        } catch (Throwable th) {
            m0.b.d(th, "install failed", new Object[0]);
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.u0
    public final IBinder c(String str, IBinder iBinder) {
        if (!"activity".equals(str)) {
            return iBinder;
        }
        m0.b.getClass();
        m0.a("getService %s %s", str, iBinder);
        return new a(iBinder);
    }
}
