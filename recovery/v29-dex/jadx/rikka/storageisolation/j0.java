package rikka.storageisolation;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.util.Log;
import java.util.List;
import java.util.Locale;
import rikka.parcelablelist.ParcelableListSlice;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public abstract class j0 extends Binder implements IInterface {
    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public j0() {
        attachInterface(this, "rikka.storageisolation.IStorageIsolationApplication");
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // android.os.Binder
    public final boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) {
        Bundle bundle;
        if (i == 1598968902) {
            parcel2.writeString("rikka.storageisolation.IStorageIsolationApplication");
            return true;
        }
        switch (i) {
            case 2:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                bundle = parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null;
                if (bundle != null) {
                    bundle.setClassLoader(ParcelableListSlice.class.getClassLoader());
                    ParcelableListSlice parcelableListSlice = (ParcelableListSlice) bundle.getParcelable("a3");
                    if (parcelableListSlice == null) {
                        m0.b.b("bindApplication: slice is null");
                    } else {
                        List<T> list = parcelableListSlice.a;
                        if (list == 0) {
                            m0.b.b("bindApplication: list is null");
                        } else {
                            for (T t : list) {
                                String str = t.a;
                                d1.a.put(d1.b(t.b), t);
                                m0 m0Var = m0.b;
                                Object[] objArr = {t.toString()};
                                m0Var.getClass();
                                m0.a("bindApplication: received config %s", objArr);
                            }
                            m0 m0Var2 = m0.b;
                            Object[] objArr2 = {Integer.valueOf(list.size())};
                            m0Var2.getClass();
                            Log.v(m0Var2.a, String.format(Locale.ENGLISH, "bindApplication: received %d configs", objArr2));
                        }
                    }
                }
                return true;
            case 3:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readLong();
                parcel.readLong();
                return true;
            case 4:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                bundle = parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null;
                if (bundle != null) {
                    bundle.setClassLoader(ParcelableListSlice.class.getClassLoader());
                    String string = bundle.getString("a1");
                    String string2 = bundle.getString("a3");
                    int i3 = bundle.getInt("a4");
                    if (string2 == null) {
                        m0.b.b("onConfigurationChanged: package name is null");
                    } else if ("a1".equals(string)) {
                        boolean z = bundle.getBoolean("a2", false);
                        String strB = d1.b(i3);
                        if (z) {
                            ModulePackageConfig modulePackageConfig = (ModulePackageConfig) bundle.getParcelable("a5");
                            if (modulePackageConfig == null) {
                                m0.b.b("onConfigurationChanged: config is null");
                            } else {
                                d1.a.put(strB, modulePackageConfig);
                                m0.b.getClass();
                                m0.a("onConfigurationChanged: update config for %s", strB);
                            }
                        } else {
                            d1.a.remove(strB);
                            m0.b.getClass();
                            m0.a("onConfigurationChanged: remove config %s", strB);
                        }
                    } else if ("a2".equals(string)) {
                        int i4 = bundle.getInt("a2", 0);
                        int i5 = bundle.getInt("a6", 0);
                        String strB2 = d1.b(i3);
                        ModulePackageConfig modulePackageConfig2 = d1.a.get(strB2);
                        if (modulePackageConfig2 == null) {
                            m0.b.b("onConfigurationChanged: config is null");
                        } else {
                            modulePackageConfig2.d = i4 | ((~i5) & modulePackageConfig2.d);
                            m0.b.getClass();
                            m0.a("onConfigurationChanged: update flags for %s", strB2);
                        }
                    }
                }
                return true;
            case 5:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readInt();
                return true;
            case 6:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readInt();
                parcel.readInt();
                return true;
            case 7:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readInt();
                return true;
            case 8:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                return true;
            case 9:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readString();
                return true;
            case 10:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readString();
                return true;
            case 11:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readInt();
                parcel.readInt();
                return true;
            case 12:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                return true;
            case 13:
                parcel.enforceInterface("rikka.storageisolation.IStorageIsolationApplication");
                parcel.readString();
                return true;
            default:
                return super.onTransact(i, parcel, parcel2, i2);
        }
    }
}
