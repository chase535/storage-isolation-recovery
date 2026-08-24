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

public final class LazyServiceBinder<T extends IInterface> implements IBinder, IBinder.DeathRecipient {
    public final LazyServiceBinder.Factory<T> factory;
    public IBinder binder;
    public IPackageManager service;

    public interface Factory<T> {
    }

    public LazyServiceBinder(Factory<T> factory) {
        this.factory = factory;
    }

    public final T getServiceInterface() {
        IPackageManager cachedService = this.service;
        if (cachedService != null) {
            return (T) cachedService;
        }
        IBinder serviceBinder = getBinder();
        if (serviceBinder == null) {
            return null;
        }
        ((PackageManagerAsInterfaceFactory) this.factory).getClass();
        IPackageManager resolvedService = IPackageManager.Stub.asInterface(serviceBinder);
        this.service = resolvedService;
        return (T) resolvedService;
    }

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        this.binder.unlinkToDeath(this, 0);
        this.binder = null;
        this.service = null;
    }

    public final IBinder getBinder() {
        IBinder cachedBinder = this.binder;
        if (cachedBinder != null) {
            return cachedBinder;
        }
        IBinder resolvedBinder = ServiceManager.getService("package");
        if (resolvedBinder == null) {
            return null;
        }
        try {
            resolvedBinder.linkToDeath(this, 0);
        } catch (Throwable linkFailure) {
        }
        this.binder = resolvedBinder;
        return resolvedBinder;
    }

    @Override // android.os.IBinder
    public final void dump(FileDescriptor fileDescriptor, String[] arguments) throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.dump(fileDescriptor, arguments);
        }
    }

    @Override // android.os.IBinder
    public final void dumpAsync(FileDescriptor fileDescriptor, String[] arguments)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.dumpAsync(fileDescriptor, arguments);
        }
    }

    @Override // android.os.IBinder
    public final String getInterfaceDescriptor() throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            return serviceBinder.getInterfaceDescriptor();
        }
        return null;
    }

    @Override // android.os.IBinder
    public final boolean isBinderAlive() {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            return serviceBinder.isBinderAlive();
        }
        return false;
    }

    @Override // android.os.IBinder
    public final void linkToDeath(IBinder.DeathRecipient recipient, int flags)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.linkToDeath(recipient, flags);
        }
    }

    @Override // android.os.IBinder
    public final boolean pingBinder() {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            return serviceBinder.pingBinder();
        }
        return false;
    }

    @Override // android.os.IBinder
    public final IInterface queryLocalInterface(String descriptor) {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            return serviceBinder.queryLocalInterface(descriptor);
        }
        return null;
    }

    @Override // android.os.IBinder
    public final boolean transact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder == null) {
            return false;
        }
        try {
            return serviceBinder.transact(transactionCode, data, reply, flags);
        } catch (DeadObjectException deadBinderException) {
            this.binder = null;
            if (getBinder() != null) {
                return serviceBinder.transact(transactionCode, data, reply, flags);
            }
            return false;
        }
    }

    @Override // android.os.IBinder
    public final boolean unlinkToDeath(IBinder.DeathRecipient recipient, int flags) {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            return serviceBinder.unlinkToDeath(recipient, flags);
        }
        return false;
    }

    @Override
    public final void shellCommand(FileDescriptor input, FileDescriptor output,
                                   FileDescriptor error, String[] arguments,
                                   ShellCallback callback, ResultReceiver result)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.shellCommand(input, output, error, arguments, callback, result);
        }
    }
}
