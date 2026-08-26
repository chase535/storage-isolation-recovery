package android.content.pm;

import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;

/**
 * Compile-only union of the API 30-32 and API 33-36 package-manager signatures.
 * Android 17 changes the return descriptor of {@code getInstalledPackages} to
 * hidden {@code PackageInfoList}; that API 37 edge is invoked through the
 * runtime compatibility adapter rather than represented by an impossible
 * Java overload that differs only by return type. This class must never be
 * included in a runtime artifact.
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
