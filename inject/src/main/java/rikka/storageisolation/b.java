package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.app.IActivityManager;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

public abstract class b extends h0 {
    public final a b;

    @SuppressWarnings("this-escape")
    public b(IBinder iBinder) {
        super(iBinder);
        IActivityManager iActivityManagerAsInterface = IActivityManager.Stub.asInterface(iBinder);
        this.b = iActivityManagerAsInterface == null ? null : new a(iActivityManagerAsInterface, this);
    }

    public abstract void a(ContentProviderHolder contentProviderHolder);

    @Override // rikka.storageisolation.h0, android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        a stub = this.b;
        if (stub == null || !stub.b(i)) {
            return super.transact(i, parcel, parcel2, i2);
        }
        stub.transact(i, parcel, parcel2, i2);
        return true;
    }
}
