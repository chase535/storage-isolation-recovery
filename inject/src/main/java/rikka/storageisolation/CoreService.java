package rikka.storageisolation;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
public interface CoreService extends IInterface {

    public static abstract class Stub extends Binder implements CoreService {
        public static final /* synthetic */ int INITIALIZATION_SENTINEL;

        static {
            INITIALIZATION_SENTINEL = 0;
        }

    }

    void registerApplication(ConfigServiceClient.ConfigCallback callback) throws RemoteException;

    void reportEvent(String packageName, String path, String event, int result)
            throws RemoteException;
}
