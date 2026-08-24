package rikka.storageisolation;

import android.os.IVold;
import android.util.Log;
import android.os.RemoteException;
import java.util.HashSet;
import java.util.Locale;

public final class VoldInterceptor extends IVold.Stub implements InterceptableBinder<IVold> {
    public static final HashSet<Integer> INTERCEPTED_CODES =
            BinderTransactionCodeResolver.resolve(IVold.Stub.class, VoldInterceptor.class);
    public final IVold original;

    public VoldInterceptor(IVold original) {
        this.original = original;
    }

    @Override // InterceptableBinder
    public final boolean isTransactionIntercepted(int transactionCode) {
        return INTERCEPTED_CODES.contains(transactionCode);
    }

    @InterceptTransaction
    public final void remountUid(int uid, int remountMode) throws RemoteException {
        String modeName = VoldBinderHook.MOUNT_MODES.get(remountMode);
        boolean shouldRemount = true;
        if (modeName == null) {
            modeName = String.format(Locale.ENGLISH, "unknown (%d)", remountMode);
        }
        Locale locale = Locale.ENGLISH;
        Log.v(Logger.INSTANCE.tag, String.format(locale,
                "remountUid: uid=%d, remountMode=%s", uid, modeName));
        if (SystemServerBridge.isolatedUids.contains(uid)) {
            Log.i(Logger.INSTANCE.tag, String.format(locale,
                    "remountUid: isolation is enabled for uid %d, skip", uid));
            shouldRemount = false;
        } else {
            Log.v(Logger.INSTANCE.tag, String.format(locale,
                    "remountUid: isolation is not enabled for uid %d", uid));
        }
        if (shouldRemount) {
            this.original.remountUid(uid, remountMode);
        }
    }
}
