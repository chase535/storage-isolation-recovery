package androidx.core.app;

import android.app.PendingIntent;
import android.os.Parcelable;
import androidx.core.graphics.drawable.IconCompat;
import java.lang.reflect.InvocationTargetException;
import rikka.storageisolation.i1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public class RemoteActionCompatParcelizer {
    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static RemoteActionCompat read(i1 i1Var) {
        RemoteActionCompat remoteActionCompat = new RemoteActionCompat();
        Object objL = remoteActionCompat.a;
        if (i1Var.h(1)) {
            objL = i1Var.l();
        }
        remoteActionCompat.a = (IconCompat) objL;
        CharSequence charSequenceG = remoteActionCompat.b;
        if (i1Var.h(2)) {
            charSequenceG = i1Var.g();
        }
        remoteActionCompat.b = charSequenceG;
        CharSequence charSequenceG2 = remoteActionCompat.c;
        if (i1Var.h(3)) {
            charSequenceG2 = i1Var.g();
        }
        remoteActionCompat.c = charSequenceG2;
        Parcelable parcelableJ = remoteActionCompat.d;
        if (i1Var.h(4)) {
            parcelableJ = i1Var.j();
        }
        remoteActionCompat.d = (PendingIntent) parcelableJ;
        boolean zE = remoteActionCompat.e;
        if (i1Var.h(5)) {
            zE = i1Var.e();
        }
        remoteActionCompat.e = zE;
        boolean zE2 = remoteActionCompat.f;
        if (i1Var.h(6)) {
            zE2 = i1Var.e();
        }
        remoteActionCompat.f = zE2;
        return remoteActionCompat;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void write(RemoteActionCompat remoteActionCompat, i1 i1Var) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        i1Var.getClass();
        IconCompat iconCompat = remoteActionCompat.a;
        i1Var.m(1);
        i1Var.t(iconCompat);
        CharSequence charSequence = remoteActionCompat.b;
        i1Var.m(2);
        i1Var.p(charSequence);
        CharSequence charSequence2 = remoteActionCompat.c;
        i1Var.m(3);
        i1Var.p(charSequence2);
        PendingIntent pendingIntent = remoteActionCompat.d;
        i1Var.m(4);
        i1Var.r(pendingIntent);
        boolean z = remoteActionCompat.e;
        i1Var.m(5);
        i1Var.n(z);
        boolean z2 = remoteActionCompat.f;
        i1Var.m(6);
        i1Var.n(z2);
    }
}
