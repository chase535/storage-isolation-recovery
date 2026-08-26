package android.app;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

import java.util.List;

/** Compile-only API 30-37 minimum of the hidden IActivityManager ABI used by the hook. */
public interface IActivityManager extends IInterface {
    void publishContentProviders(IApplicationThread caller, List<ContentProviderHolder> providers)
            throws RemoteException;

    abstract class Stub extends Binder implements IActivityManager {
        @Override
        public IBinder asBinder() {
            return this;
        }

        public static IActivityManager asInterface(IBinder binder) {
            IInterface local = binder == null
                    ? null : binder.queryLocalInterface("android.app.IActivityManager");
            return local instanceof IActivityManager ? (IActivityManager) local : null;
        }
    }
}
