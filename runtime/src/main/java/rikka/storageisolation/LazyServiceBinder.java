package rikka.storageisolation;

import android.os.DeadObjectException;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.ResultReceiver;
import android.os.ServiceManager;
import android.os.ShellCallback;

import java.io.FileDescriptor;

/** Reconnects a framework Binder service after process death. */
public final class LazyServiceBinder<T extends IInterface>
        implements IBinder, IBinder.DeathRecipient {

    public interface Factory<T extends IInterface> {
        T asInterface(IBinder binder);
    }

    private final Factory<T> factory;
    private IBinder binder;
    private T service;

    public LazyServiceBinder(Factory<T> factory) {
        this.factory = factory;
    }

    public T getServiceInterface() {
        if (service != null) {
            return service;
        }
        IBinder serviceBinder = getBinder();
        if (serviceBinder == null) {
            return null;
        }
        service = factory.asInterface(serviceBinder);
        return service;
    }

    private IBinder getBinder() {
        if (binder != null) {
            return binder;
        }
        IBinder serviceBinder = ServiceManager.getService("package");
        if (serviceBinder == null) {
            return null;
        }
        try {
            serviceBinder.linkToDeath(this, 0);
        } catch (Throwable linkFailure) {
        }
        binder = serviceBinder;
        return serviceBinder;
    }

    @Override
    public void binderDied() {
        binder.unlinkToDeath(this, 0);
        binder = null;
        service = null;
    }

    @Override
    public String getInterfaceDescriptor() throws RemoteException {
        IBinder serviceBinder = getBinder();
        return serviceBinder == null ? null : serviceBinder.getInterfaceDescriptor();
    }

    @Override
    public boolean pingBinder() {
        IBinder serviceBinder = getBinder();
        return serviceBinder != null && serviceBinder.pingBinder();
    }

    @Override
    public boolean isBinderAlive() {
        IBinder serviceBinder = getBinder();
        return serviceBinder != null && serviceBinder.isBinderAlive();
    }

    @Override
    public IInterface queryLocalInterface(String descriptor) {
        IBinder serviceBinder = getBinder();
        return serviceBinder == null ? null : serviceBinder.queryLocalInterface(descriptor);
    }

    @Override
    public void dump(FileDescriptor fileDescriptor, String[] arguments) throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.dump(fileDescriptor, arguments);
        }
    }

    @Override
    public void dumpAsync(FileDescriptor fileDescriptor, String[] arguments)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.dumpAsync(fileDescriptor, arguments);
        }
    }

    /** Forwarding bridge required by modern framework compile stubs. */
    @Override
    public void shellCommand(
            FileDescriptor input,
            FileDescriptor output,
            FileDescriptor error,
            String[] arguments,
            ShellCallback callback,
            ResultReceiver resultReceiver) throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.shellCommand(
                    input, output, error, arguments, callback, resultReceiver);
        }
    }

    @Override
    public boolean transact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder == null) {
            return false;
        }
        try {
            return serviceBinder.transact(transactionCode, data, reply, flags);
        } catch (DeadObjectException deadBinderException) {
            binder = null;
            // Reconnect for future calls while preserving this transaction's
            // retry behavior.
            if (getBinder() != null) {
                return serviceBinder.transact(transactionCode, data, reply, flags);
            }
            return false;
        }
    }

    @Override
    public void linkToDeath(DeathRecipient recipient, int flags)
            throws RemoteException {
        IBinder serviceBinder = getBinder();
        if (serviceBinder != null) {
            serviceBinder.linkToDeath(recipient, flags);
        }
    }

    @Override
    public boolean unlinkToDeath(DeathRecipient recipient, int flags) {
        IBinder serviceBinder = getBinder();
        return serviceBinder != null && serviceBinder.unlinkToDeath(recipient, flags);
    }
}
