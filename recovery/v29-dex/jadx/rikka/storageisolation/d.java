package rikka.storageisolation;

import android.os.Binder;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.util.Log;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import rikka.parcelablelist.ParcelableListSlice;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public abstract class d<T> implements Parcelable {
    public final List<T> a;

    public class a extends Binder {
        public final /* synthetic */ Iterator a;
        public final /* synthetic */ int b;

        public a(Iterator it, int i) {
            this.a = it;
            this.b = i;
        }

        @Override // android.os.Binder
        public final boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) {
            if (i != 1 || parcel2 == null) {
                return false;
            }
            d.this.getClass();
            d.a(this.a, parcel2, this.b);
            return true;
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public d(List<T> list) {
        this.a = list;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void a(Iterator it, Parcel parcel, int i) {
        int iDataPosition = parcel.dataPosition();
        int i2 = 0;
        parcel.writeInt(0);
        while (it.hasNext() && parcel.dataSize() < 65536) {
            parcel.writeParcelable((Parcelable) it.next(), i);
            i2++;
        }
        int iDataPosition2 = parcel.dataPosition();
        parcel.setDataPosition(iDataPosition);
        parcel.writeInt(i2);
        parcel.setDataPosition(iDataPosition2);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        List<T> list = this.a;
        if (list == null) {
            parcel.writeInt(-1);
            return;
        }
        parcel.writeInt(list.size());
        Iterator<T> it = list.iterator();
        a(it, parcel, i);
        if (it.hasNext()) {
            parcel.writeStrongBinder(new a(it, i));
        }
    }

    public d(Parcel parcel) {
        int i = parcel.readInt();
        if (i == -1) {
            this.a = null;
            return;
        }
        ArrayList arrayList = new ArrayList(i);
        this.a = arrayList;
        int i2 = parcel.readInt();
        for (int i3 = 0; i3 < i2; i3++) {
            arrayList.add(parcel.readParcelable(ParcelableListSlice.class.getClassLoader()));
        }
        if (arrayList.size() >= i) {
            return;
        }
        IBinder strongBinder = parcel.readStrongBinder();
        do {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                try {
                    strongBinder.transact(1, parcelObtain, parcelObtain2, 0);
                    List<T> list = this.a;
                    int i4 = parcelObtain2.readInt();
                    for (int i5 = 0; i5 < i4; i5++) {
                        list.add(parcelObtain2.readParcelable(ParcelableListSlice.class.getClassLoader()));
                    }
                    parcelObtain.recycle();
                    parcelObtain2.recycle();
                } catch (RemoteException e) {
                    Log.w("ParcelableListSlice", "Failure retrieving array; only received " + this.a.size() + " of " + i, e);
                    parcelObtain.recycle();
                    parcelObtain2.recycle();
                    return;
                }
            } catch (Throwable th) {
                parcelObtain.recycle();
                parcelObtain2.recycle();
                throw th;
            }
        } while (this.a.size() < i);
    }
}
