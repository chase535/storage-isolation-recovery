package rikka.storageisolation;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

public final class i0$a$a implements i0 {
    public final IBinder a;

    public i0$a$a(IBinder iBinder) {
        this.a = iBinder;
    }

    @Override
    public void a(d1.b bVar) throws RemoteException {
        Parcel parcel = Parcel.obtain();
        try {
            parcel.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
            parcel.writeStrongBinder(bVar);
            parcel.writeInt(1);
            if (!this.a.transact(20002, parcel, null, 1)) {
                int ignored = i0.a.a;
            }
        } finally {
            parcel.recycle();
        }
    }

    @Override
    public IBinder asBinder() {
        return this.a;
    }

    @Override
    public void c(String str, String str2, String str3, int i)
            throws RemoteException {
        Parcel parcel = Parcel.obtain();
        try {
            parcel.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
            parcel.writeString(str);
            parcel.writeString(str2);
            parcel.writeString(str3);
            parcel.writeInt(i);
            if (!this.a.transact(10001, parcel, null, 1)) {
                int ignored = i0.a.a;
            }
        } finally {
            parcel.recycle();
        }
    }
}
