package rikka.storageisolation;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import rikka.storageisolation.d1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public interface i0 extends IInterface {

    public static abstract class a extends Binder implements i0 {
        public static final /* synthetic */ int a = 0;

        /* renamed from: rikka.storageisolation.i0$a$a, reason: collision with other inner class name */
        public static class C0001a implements i0 {
            public final IBinder a;

            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
            public C0001a(IBinder iBinder) {
                this.a = iBinder;
            }

            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
            @Override // rikka.storageisolation.i0
            public final void a(d1.b bVar) {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
                    if (bVar == null) {
                        bVar = null;
                    }
                    parcelObtain.writeStrongBinder(bVar);
                    parcelObtain.writeInt(1);
                    if (!this.a.transact(20002, parcelObtain, null, 1)) {
                        int i = a.a;
                    }
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.a;
            }

            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
            @Override // rikka.storageisolation.i0
            public final void c(String str, String str2, String str3, int i) {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("moe.shizuku.redirectstorage.IService");
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    parcelObtain.writeInt(i);
                    if (!this.a.transact(10001, parcelObtain, null, 1)) {
                        int i2 = a.a;
                    }
                } finally {
                    parcelObtain.recycle();
                }
            }
        }
    }

    void a(d1.b bVar);

    void c(String str, String str2, String str3, int i);
}
