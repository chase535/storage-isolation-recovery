package rikka.storageisolation;

import android.content.pm.IPackageManager;
import android.content.pm.ParceledListSlice;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.ArraySet;
import android.util.Log;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import rikka.parcelablelist.ParcelableListSlice;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class a1 {
    public static final Set<Integer> a = Collections.synchronizedSet(new ArraySet());
    public static final AtomicBoolean b = new AtomicBoolean(false);
    public static IBinder c;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static boolean a(Parcel parcel, Parcel parcel2) {
        long jClearCallingIdentity;
        List listEmptyList;
        ParceledListSlice installedApplications;
        List listEmptyList2;
        ParceledListSlice installedPackages;
        parcel.enforceInterface("android.app.IActivityManager");
        int i = parcel.readInt();
        m0 m0Var = m0.b;
        Object[] objArr = {Integer.valueOf(i), Integer.valueOf(Binder.getCallingUid()), Integer.valueOf(Binder.getCallingPid())};
        m0Var.getClass();
        m0.a("sr from am: action=%d, callingUid=%d, callingPid=%d", objArr);
        AtomicBoolean atomicBoolean = b;
        if (i == 2) {
            if (!atomicBoolean.get()) {
                m0.b.b("get binder called while server is not ready");
                return false;
            }
            if (parcel2 != null) {
                parcel2.writeNoException();
                m0 m0Var2 = m0.b;
                Object[] objArr2 = {c};
                m0Var2.getClass();
                m0.a("saved binder is %s", objArr2);
                parcel2.writeStrongBinder(c);
            }
            return true;
        }
        if (Binder.getCallingUid() != 0) {
            m0.b.c("action %d called from non-root", Integer.valueOf(i));
            return false;
        }
        if (i == 1) {
            IBinder strongBinder = parcel.readStrongBinder();
            jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                m0.b.getClass();
                m0.a("sendBinder: %s", strongBinder);
                if (strongBinder != null) {
                    c = strongBinder;
                    try {
                        strongBinder.linkToDeath(new IBinder.DeathRecipient() { // from class: rikka.storageisolation.z0
                            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                            @Override // android.os.IBinder.DeathRecipient
                            public final void binderDied() {
                                a1.c = null;
                                a1.b.set(false);
                                Log.i(m0.b.a, "service is dead");
                            }
                        }, 0);
                    } catch (RemoteException unused) {
                    }
                }
                if (parcel2 != null) {
                    parcel2.writeNoException();
                }
                return true;
            } finally {
            }
        }
        if (i == 3) {
            atomicBoolean.set(true);
            m0 m0Var3 = m0.b;
            Object[] objArr3 = {Boolean.toString(atomicBoolean.get())};
            m0Var3.getClass();
            Log.i(m0Var3.a, String.format(Locale.ENGLISH, "notify started, %s", objArr3));
            if (parcel2 != null) {
                parcel2.writeNoException();
            }
            return true;
        }
        Set<Integer> set = a;
        if (i == 4) {
            int i2 = parcel.readInt();
            boolean z = parcel.readByte() != 0;
            if (i2 > 0) {
                if (z) {
                    set.add(Integer.valueOf(i2));
                    m0 m0Var4 = m0.b;
                    Object[] objArr4 = {Integer.valueOf(i2)};
                    m0Var4.getClass();
                    m0.a("add isolated uid %d", objArr4);
                } else {
                    set.remove(Integer.valueOf(i2));
                    m0 m0Var5 = m0.b;
                    Object[] objArr5 = {Integer.valueOf(i2)};
                    m0Var5.getClass();
                    m0.a("remove isolated uid %d", objArr5);
                }
            }
            if (parcel2 != null) {
                parcel2.writeNoException();
            }
            return true;
        }
        if (i == 5) {
            int[] iArrCreateIntArray = parcel.createIntArray();
            if (iArrCreateIntArray != null) {
                for (int i3 : iArrCreateIntArray) {
                    set.add(Integer.valueOf(i3));
                    m0 m0Var6 = m0.b;
                    Object[] objArr6 = {Integer.valueOf(i3)};
                    m0Var6.getClass();
                    m0.a("add isolated uid %d", objArr6);
                }
            }
            if (parcel2 != null) {
                parcel2.writeNoException();
            }
            return true;
        }
        if (i == 6) {
            if (parcel2 != null) {
                parcel2.writeNoException();
                parcel2.writeString(g.d);
                parcel2.writeInt(g.c);
                parcel2.writeString(g.e);
            }
            return true;
        }
        f1<IPackageManager> f1Var = w0.a;
        if (i == 7) {
            long j = parcel.readLong();
            int i4 = parcel.readInt();
            jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                installedPackages = Build.VERSION.SDK_INT >= 33 ? f1Var.a().getInstalledPackages(j, i4) : f1Var.a().getInstalledPackages((int) j, i4);
            } catch (Throwable unused2) {
            }
            if (installedPackages == null || installedPackages.getList() == null) {
                try {
                    listEmptyList2 = Collections.emptyList();
                } finally {
                }
            } else {
                listEmptyList2 = installedPackages.getList();
            }
            Binder.restoreCallingIdentity(jClearCallingIdentity);
            m0 m0Var7 = m0.b;
            Object[] objArr7 = {Integer.valueOf(i4)};
            m0Var7.getClass();
            Log.i(m0Var7.a, String.format(Locale.ENGLISH, "getInstalledPackages returns list with size %d", objArr7));
            if (parcel2 != null) {
                parcel2.writeNoException();
                new ParcelableListSlice(listEmptyList2).writeToParcel(parcel2, 0);
            }
            return true;
        }
        if (i != 8) {
            m0.b.c("unknown action %d", Integer.valueOf(i));
            return false;
        }
        long j2 = parcel.readLong();
        int i5 = parcel.readInt();
        jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            installedApplications = Build.VERSION.SDK_INT >= 33 ? f1Var.a().getInstalledApplications(j2, i5) : f1Var.a().getInstalledApplications((int) j2, i5);
        } catch (Throwable unused3) {
        }
        if (installedApplications == null || installedApplications.getList() == null) {
            try {
                listEmptyList = Collections.emptyList();
            } finally {
            }
        } else {
            listEmptyList = installedApplications.getList();
        }
        Binder.restoreCallingIdentity(jClearCallingIdentity);
        m0 m0Var8 = m0.b;
        Object[] objArr8 = {Integer.valueOf(i5)};
        m0Var8.getClass();
        Log.i(m0Var8.a, String.format(Locale.ENGLISH, "getInstalledApplications returns list with size %d", objArr8));
        if (parcel2 != null) {
            parcel2.writeNoException();
            new ParcelableListSlice(listEmptyList).writeToParcel(parcel2, 0);
        }
        return true;
    }
}
