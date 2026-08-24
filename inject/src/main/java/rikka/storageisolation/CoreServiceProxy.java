package rikka.storageisolation;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

public final class CoreServiceProxy implements CoreService {
    public final IBinder remote;

    public CoreServiceProxy(IBinder remote) {
        this.remote = remote;
    }

    @Override
    public void registerApplication(ConfigServiceClient.ConfigCallback callback)
            throws RemoteException {
        Parcel data = Parcel.obtain();
        try {
            data.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
            data.writeStrongBinder(callback);
            data.writeInt(1);
            if (!this.remote.transact(20002, data, null, 1)) {
                int initializationSentinel = CoreService.Stub.INITIALIZATION_SENTINEL;
            }
        } finally {
            data.recycle();
        }
    }

    @Override
    public IBinder asBinder() {
        return this.remote;
    }

    @Override
    public void reportEvent(String packageName, String path, String event, int result)
            throws RemoteException {
        Parcel data = Parcel.obtain();
        try {
            data.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
            data.writeString(packageName);
            data.writeString(path);
            data.writeString(event);
            data.writeInt(result);
            if (!this.remote.transact(10001, data, null, 1)) {
                int initializationSentinel = CoreService.Stub.INITIALIZATION_SENTINEL;
            }
        } finally {
            data.recycle();
        }
    }
}
