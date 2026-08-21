package rikka.storageisolation;

import android.content.pm.IPackageManager;
import android.os.DeadObjectException;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.os.ResultReceiver;
import android.os.ShellCallback;
import java.io.FileDescriptor;

public final class f1<T extends IInterface> implements IBinder, IBinder.DeathRecipient {
    public final a<T> a;
    public IBinder b;
    public IPackageManager c;

    public interface a<T> {
    }

    public f1(v0 v0Var) {
        this.a = v0Var;
    }

    public final T a() {
        IPackageManager iPackageManager = this.c;
        if (iPackageManager != null) {
            return (T) iPackageManager;
        }
        IBinder iBinderC = c();
        if (iBinderC == null) {
            return null;
        }
        ((v0) this.a).getClass();
        IPackageManager iPackageManagerAsInterface = IPackageManager.Stub.asInterface(iBinderC);
        this.c = iPackageManagerAsInterface;
        return (T) iPackageManagerAsInterface;
    }

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        this.b.unlinkToDeath(this, 0);
        this.b = null;
        this.c = null;
    }

    public final IBinder c() {
        IBinder iBinder = this.b;
        if (iBinder != null) {
            return iBinder;
        }
        IBinder service = ServiceManager.getService("package");
        if (service == null) {
            return null;
        }
        try {
            service.linkToDeath(this, 0);
        } catch (Throwable unused) {
        }
        this.b = service;
        return service;
    }

    @Override // android.os.IBinder
    public final void dump(FileDescriptor fileDescriptor, String[] strArr) throws RemoteException {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            iBinderC.dump(fileDescriptor, strArr);
        }
    }

    @Override // android.os.IBinder
    public final void dumpAsync(FileDescriptor fileDescriptor, String[] strArr) throws RemoteException {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            iBinderC.dumpAsync(fileDescriptor, strArr);
        }
    }

    @Override // android.os.IBinder
    public final String getInterfaceDescriptor() throws RemoteException {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            return iBinderC.getInterfaceDescriptor();
        }
        return null;
    }

    @Override // android.os.IBinder
    public final boolean isBinderAlive() {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            return iBinderC.isBinderAlive();
        }
        return false;
    }

    @Override // android.os.IBinder
    public final void linkToDeath(IBinder.DeathRecipient deathRecipient, int i) throws RemoteException {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            iBinderC.linkToDeath(deathRecipient, i);
        }
    }

    @Override // android.os.IBinder
    public final boolean pingBinder() {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            return iBinderC.pingBinder();
        }
        return false;
    }

    @Override // android.os.IBinder
    public final IInterface queryLocalInterface(String str) {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            return iBinderC.queryLocalInterface(str);
        }
        return null;
    }

    @Override // android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2)
            throws RemoteException {
        IBinder iBinderC = c();
        if (iBinderC == null) {
            return false;
        }
        try {
            return iBinderC.transact(i, parcel, parcel2, i2);
        } catch (DeadObjectException unused) {
            this.b = null;
            if (c() != null) {
                return iBinderC.transact(i, parcel, parcel2, i2);
            }
            return false;
        }
    }

    @Override // android.os.IBinder
    public final boolean unlinkToDeath(IBinder.DeathRecipient deathRecipient, int i) {
        IBinder iBinderC = c();
        if (iBinderC != null) {
            return iBinderC.unlinkToDeath(deathRecipient, i);
        }
        return false;
    }

    @Override
    public final void shellCommand(FileDescriptor in, FileDescriptor out, FileDescriptor err,
                                   String[] args, ShellCallback callback, ResultReceiver result)
            throws RemoteException {
        IBinder binder = c();
        if (binder != null) {
            binder.shellCommand(in, out, err, args, callback, result);
        }
    }
}
