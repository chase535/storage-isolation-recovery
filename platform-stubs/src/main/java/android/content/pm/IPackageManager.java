package android.content.pm;

import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

/**
 * Compile-only union of the pre-API 33 and API 33 package-manager signatures.
 * This class must never be included in a runtime artifact.
 */
public interface IPackageManager extends IInterface {
    ParceledListSlice getInstalledPackages(int flags, int userId) throws RemoteException;

    ParceledListSlice getInstalledPackages(long flags, int userId) throws RemoteException;

    ParceledListSlice getInstalledApplications(int flags, int userId) throws RemoteException;

    ParceledListSlice getInstalledApplications(long flags, int userId) throws RemoteException;

    abstract class Stub {
        private Stub() {
        }

        public static IPackageManager asInterface(IBinder binder) {
            throw new AssertionError("compile-only stub");
        }
    }
}
