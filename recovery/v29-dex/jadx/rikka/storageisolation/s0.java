package rikka.storageisolation;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.IBinder;
import android.os.Parcel;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class s0 {
    public static final a a = new a();

    public class a extends BroadcastReceiver {
        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            Uri data = intent.getData();
            String schemeSpecificPart = data != null ? data.getSchemeSpecificPart() : null;
            int intExtra = intent.getIntExtra("android.intent.extra.UID", -1);
            boolean booleanExtra = intent.getBooleanExtra("android.intent.extra.REPLACING", false);
            m0 m0Var = m0.b;
            Object[] objArr = {intent.getAction(), schemeSpecificPart, Integer.valueOf(intExtra)};
            m0Var.getClass();
            m0.a("%s: %s (%d)", objArr);
            if (booleanExtra) {
                return;
            }
            String action = intent.getAction();
            IBinder iBinder = a1.c;
            if (iBinder == null) {
                m0.b.getClass();
                return;
            }
            Parcel parcelObtain = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
                parcelObtain.writeString(action);
                parcelObtain.writeString(schemeSpecificPart);
                parcelObtain.writeInt(intExtra);
                iBinder.transact(10004, parcelObtain, null, 1);
            } finally {
                try {
                } finally {
                }
            }
        }
    }
}
