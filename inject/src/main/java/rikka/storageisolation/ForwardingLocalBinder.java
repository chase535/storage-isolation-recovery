package rikka.storageisolation;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import java.io.FileDescriptor;

public class ForwardingLocalBinder extends Binder {
    public final Binder original;

    public ForwardingLocalBinder(Binder original) {
        this.original = original;
    }

    @Override // android.os.Binder
    public final void attachInterface(IInterface owner, String descriptor) {
        this.original.attachInterface(owner, descriptor);
    }

    @Override // android.os.Binder, android.os.IBinder
    public final void dump(FileDescriptor fileDescriptor, String[] arguments) {
        this.original.dump(fileDescriptor, arguments);
    }

    @Override // android.os.Binder, android.os.IBinder
    public final void dumpAsync(FileDescriptor fileDescriptor, String[] arguments) {
        this.original.dumpAsync(fileDescriptor, arguments);
    }

    @Override // android.os.Binder, android.os.IBinder
    public final String getInterfaceDescriptor() {
        return this.original.getInterfaceDescriptor();
    }

    @Override // android.os.Binder, android.os.IBinder
    public final boolean isBinderAlive() {
        return this.original.isBinderAlive();
    }

    @Override // android.os.Binder, android.os.IBinder
    public final void linkToDeath(IBinder.DeathRecipient recipient, int flags) {
        this.original.linkToDeath(recipient, flags);
    }

    @Override // android.os.Binder
    public boolean onTransact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws android.os.RemoteException {
        return this.original.transact(transactionCode, data, reply, flags);
    }

    @Override // android.os.Binder, android.os.IBinder
    public final boolean pingBinder() {
        return this.original.pingBinder();
    }

    @Override // android.os.Binder, android.os.IBinder
    public final IInterface queryLocalInterface(String descriptor) {
        return this.original.queryLocalInterface(descriptor);
    }

    @Override // android.os.Binder, android.os.IBinder
    public final boolean unlinkToDeath(IBinder.DeathRecipient recipient, int flags) {
        return this.original.unlinkToDeath(recipient, flags);
    }
}
