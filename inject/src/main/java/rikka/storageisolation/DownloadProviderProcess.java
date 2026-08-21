package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import rikka.storageisolation.d1;

public final class DownloadProviderProcess extends u0 {

    public class a extends b {
        public a(IBinder iBinder) {
            super(iBinder);
        }

        @Override // rikka.storageisolation.b
        public final void a(ContentProviderHolder contentProviderHolder) {
            Handler handler;
            if ("downloads".equals(contentProviderHolder.info.authority)) {
                contentProviderHolder.provider = new n(contentProviderHolder.provider, v.a);
                if (d1.b == null && (handler = d1.handler()) != null) {
                    d1.a aVar = d1.c;
                    handler.removeCallbacks(aVar);
                    handler.post(aVar);
                }
            }
        }
    }

    static {
        if (Build.VERSION.SDK_INT >= 28) {
            f0.b("L");
        }
    }

    public static void main(String[] strArr) {
        m0.b = new m0("SRMediaProvider");
        try {
            new DownloadProviderProcess().install();
        } catch (Throwable th) {
            m0.b.d(th, "install failed", new Object[0]);
        }
    }

    @Override // rikka.storageisolation.u0
    public final IBinder c(String str, IBinder iBinder) {
        if (!"activity".equals(str)) {
            return iBinder;
        }
        return new a(iBinder);
    }
}
