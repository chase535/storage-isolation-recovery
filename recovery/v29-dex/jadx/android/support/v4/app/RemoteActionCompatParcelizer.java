package android.support.v4.app;

import androidx.core.app.RemoteActionCompat;
import java.lang.reflect.InvocationTargetException;
import rikka.storageisolation.i1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class RemoteActionCompatParcelizer extends androidx.core.app.RemoteActionCompatParcelizer {
    public static RemoteActionCompat read(i1 i1Var) {
        return androidx.core.app.RemoteActionCompatParcelizer.read(i1Var);
    }

    public static void write(RemoteActionCompat remoteActionCompat, i1 i1Var) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        androidx.core.app.RemoteActionCompatParcelizer.write(remoteActionCompat, i1Var);
    }
}
