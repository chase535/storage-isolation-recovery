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
        IBinder current = getBinder();
        if (current == null) {
            return null;
        }
        service = factory.asInterface(current);
        return service;
    }

    private IBinder getBinder() {
        if (binder != null) {
            return binder;
        }
        IBinder current = ServiceManager.getService("package");
        if (current == null) {
            return null;
        }
        try {
            current.linkToDeath(this, 0);
        } catch (Throwable ignored) {
        }
        binder = current;
        return current;
    }

    @Override
    public void binderDied() {
        binder.unlinkToDeath(this, 0);
        binder = null;
        service = null;
    }

    @Override
    public String getInterfaceDescriptor() throws RemoteException {
        IBinder current = getBinder();
        return current == null ? null : current.getInterfaceDescriptor();
    }

    @Override
    public boolean pingBinder() {
        IBinder current = getBinder();
        return current != null && current.pingBinder();
    }

    @Override
    public boolean isBinderAlive() {
        IBinder current = getBinder();
        return current != null && current.isBinderAlive();
    }

    @Override
    public IInterface queryLocalInterface(String descriptor) {
        IBinder current = getBinder();
        return current == null ? null : current.queryLocalInterface(descriptor);
    }

    @Override
    public void dump(FileDescriptor fd, String[] args) throws RemoteException {
        IBinder current = getBinder();
        if (current != null) {
            current.dump(fd, args);
        }
    }

    @Override
    public void dumpAsync(FileDescriptor fd, String[] args) throws RemoteException {
        IBinder current = getBinder();
        if (current != null) {
            current.dumpAsync(fd, args);
        }
    }

    /** Forwarding bridge required by modern framework compile stubs. */
    @Override
    public void shellCommand(
            FileDescriptor in,
            FileDescriptor out,
            FileDescriptor err,
            String[] args,
            ShellCallback callback,
            ResultReceiver resultReceiver) throws RemoteException {
        IBinder current = getBinder();
        if (current != null) {
            current.shellCommand(in, out, err, args, callback, resultReceiver);
        }
    }

    @Override
    public boolean transact(int code, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        IBinder current = getBinder();
        if (current == null) {
            return false;
        }
        try {
            return current.transact(code, data, reply, flags);
        } catch (DeadObjectException ignored) {
            binder = null;
            // Reconnect for future calls while preserving this transaction's
            // retry behavior.
            if (getBinder() != null) {
                return current.transact(code, data, reply, flags);
            }
            return false;
        }
    }

    @Override
    public void linkToDeath(DeathRecipient recipient, int flags)
            throws RemoteException {
        IBinder current = getBinder();
        if (current != null) {
            current.linkToDeath(recipient, flags);
        }
    }

    @Override
    public boolean unlinkToDeath(DeathRecipient recipient, int flags) {
        IBinder current = getBinder();
        return current != null && current.unlinkToDeath(recipient, flags);
    }
}
