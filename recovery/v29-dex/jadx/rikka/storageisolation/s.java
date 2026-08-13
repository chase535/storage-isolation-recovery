package rikka.storageisolation;

import android.content.ContentProviderNative;
import android.content.IContentProvider;
import android.os.Binder;
import android.os.Build;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class s extends e {
    public final ContentProviderNative b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public s(IContentProvider iContentProvider, h hVar) {
        super((Binder) iContentProvider.asBinder());
        int i = Build.VERSION.SDK_INT;
        this.b = (i >= 31 || (i == 30 && Build.VERSION.PREVIEW_SDK_INT > 0)) ? new r(iContentProvider, hVar) : i >= 30 ? new q(iContentProvider, hVar) : i >= 26 ? new o(iContentProvider, hVar) : null;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.e, android.os.Binder
    public final boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        ContentProviderNative contentProviderNative = this.b;
        if (contentProviderNative == null || !contentProviderNative.b(i)) {
            return super.onTransact(i, parcel, parcel2, i2);
        }
        contentProviderNative.transact(i, parcel, parcel2, i2);
        return true;
    }
}
