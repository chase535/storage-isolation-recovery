package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.app.IActivityManager;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public abstract class b extends h0 {
    public final a b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public b(IBinder iBinder) {
        super(iBinder);
        IActivityManager iActivityManagerAsInterface = IActivityManager.Stub.asInterface(iBinder);
        this.b = iActivityManagerAsInterface == null ? null : new a(iActivityManagerAsInterface, this);
    }

    public abstract void a(ContentProviderHolder contentProviderHolder);

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h0, android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        IActivityManager.Stub stub = this.b;
        if (stub == null || !stub.b(i)) {
            return super.transact(i, parcel, parcel2, i2);
        }
        stub.transact(i, parcel, parcel2, i2);
        return true;
    }
}
