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

/**
 * Readable reconstruction of DEX class {@code f1}.
 *
 * <p>R8 specialized its only instantiation to the package service.  The
 * factory method below restores the source-level abstraction implied by its
 * generic signature.</p>
 */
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

    /**
     * Newer compile stubs make this IBinder method abstract. The v29 DEX was
     * built with a stub where no concrete method was emitted, so this is a
     * source-compatibility forwarding bridge rather than a recovered DEX
     * method.
     */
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
            // This deliberately preserves v29 behavior: after reconnecting it
            // retries through the old local variable. See README Known quirks.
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
