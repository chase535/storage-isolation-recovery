package android.os;

/** Compile-only API 30-37 minimum of the hidden IVold ABI used by the hook. */
public interface IVold extends IInterface {
    void remountUid(int uid, int remountMode) throws RemoteException;

    abstract class Stub extends Binder implements IVold {
        @Override
        public IBinder asBinder() {
            return this;
        }

        public static IVold asInterface(IBinder binder) {
            IInterface local = binder == null
                    ? null : binder.queryLocalInterface("android.os.IVold");
            return local instanceof IVold ? (IVold) local : null;
        }
    }
}
