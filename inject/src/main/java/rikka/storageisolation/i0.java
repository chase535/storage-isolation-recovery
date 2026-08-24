package rikka.storageisolation;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import rikka.storageisolation.d1;

public interface i0 extends IInterface {

    public static abstract class a extends Binder implements i0 {
        public static final /* synthetic */ int a;

        static {
            a = 0;
        }

    }

    void a(d1.b bVar) throws RemoteException;

    void c(String str, String str2, String str3, int i) throws RemoteException;
}
