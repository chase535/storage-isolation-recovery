package rikka.storageisolation;

import android.os.IVold;
import android.os.RemoteException;
import java.util.HashSet;

public final class l1 extends IVold.Stub implements g0<IVold> {
    public static final HashSet b = h1.a(IVold.Stub.class, l1.class);
    public final IVold a;

    public l1(IVold iVold) {
        this.a = iVold;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return b.contains(Integer.valueOf(i));
    }

    @g1
    public final void remountUid(int i, int i2) throws RemoteException {
        if (!a1.a.contains(Integer.valueOf(i))) {
            this.a.remountUid(i, i2);
        }
    }
}
