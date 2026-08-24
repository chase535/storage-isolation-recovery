package rikka.storageisolation;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.IBinder;
import android.os.Parcel;

public final class PackageReceiver {
    public static final PackageReceiver.Receiver RECEIVER = new PackageReceiver.Receiver();

    public static class Receiver extends BroadcastReceiver {
        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            Uri data = intent.getData();
            String schemeSpecificPart = data != null ? data.getSchemeSpecificPart() : null;
            int packageUid = intent.getIntExtra("android.intent.extra.UID", -1);
            boolean replacing = intent.getBooleanExtra("android.intent.extra.REPLACING", false);
            Logger.debug("%s: %s (%d)", intent.getAction(), schemeSpecificPart, packageUid);
            if (replacing) {
                return;
            }
            String action = intent.getAction();
            IBinder service = SystemServerBridge.coreService;
            if (service == null) {
                return;
            }
            Parcel dataParcel = Parcel.obtain();
            try {
                dataParcel.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
                dataParcel.writeString(action);
                dataParcel.writeString(schemeSpecificPart);
                dataParcel.writeInt(packageUid);
                service.transact(10004, dataParcel, null, 1);
            } catch (Throwable error) {
                Logger.INSTANCE.warn(error, "transact");
            } finally {
                dataParcel.recycle();
            }
        }
    }
}
