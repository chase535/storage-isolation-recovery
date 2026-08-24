package rikka.storageisolation;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.ResultReceiver;
import android.os.ShellCallback;
import java.io.FileDescriptor;

public class ForwardingBinder implements IBinder {
    public final IBinder original;

    public ForwardingBinder(IBinder original) {
        this.original = original;
    }

    @Override // android.os.IBinder
    public final void dump(FileDescriptor fileDescriptor, String[] arguments) throws RemoteException {
        this.original.dump(fileDescriptor, arguments);
    }

    @Override // android.os.IBinder
    public final void dumpAsync(FileDescriptor fileDescriptor, String[] arguments)
            throws RemoteException {
        this.original.dumpAsync(fileDescriptor, arguments);
    }

    @Override // android.os.IBinder
    public final String getInterfaceDescriptor() throws RemoteException {
        return this.original.getInterfaceDescriptor();
    }

    @Override // android.os.IBinder
    public final boolean isBinderAlive() {
        return this.original.isBinderAlive();
    }

    @Override // android.os.IBinder
    public final void linkToDeath(IBinder.DeathRecipient recipient, int flags)
            throws RemoteException {
        this.original.linkToDeath(recipient, flags);
    }

    @Override // android.os.IBinder
    public final boolean pingBinder() {
        return this.original.pingBinder();
    }

    @Override // android.os.IBinder
    public final IInterface queryLocalInterface(String descriptor) {
        return this.original.queryLocalInterface(descriptor);
    }

    @Override // android.os.IBinder
    public boolean transact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        return this.original.transact(transactionCode, data, reply, flags);
    }

    @Override
    public final void shellCommand(FileDescriptor input, FileDescriptor output,
                                   FileDescriptor error, String[] arguments,
                                   ShellCallback callback, ResultReceiver result)
            throws RemoteException {
        this.original.shellCommand(input, output, error, arguments, callback, result);
    }

    @Override // android.os.IBinder
    public final boolean unlinkToDeath(IBinder.DeathRecipient recipient, int flags) {
        return this.original.unlinkToDeath(recipient, flags);
    }
}
