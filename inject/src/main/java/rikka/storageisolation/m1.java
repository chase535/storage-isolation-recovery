package rikka.storageisolation;

import android.os.Build;
import android.os.IBinder;
import android.os.IVold;
import android.os.Parcel;
import android.os.RemoteException;

public final class m1 extends h0 {
    public final l1 b;

    public m1(IBinder iBinder) {
        super(iBinder);
        IVold iVoldAsInterface = IVold.Stub.asInterface(iBinder);
        this.b = Build.VERSION.SDK_INT >= 28 && iVoldAsInterface != null
                ? new l1(iVoldAsInterface) : null;
    }

    @Override // rikka.storageisolation.h0, android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        l1 stub = this.b;
        if (stub == null || !stub.b(i)) {
            return super.transact(i, parcel, parcel2, i2);
        }
        stub.transact(i, parcel, parcel2, i2);
        return true;
    }
}
