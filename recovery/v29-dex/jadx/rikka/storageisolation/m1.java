package rikka.storageisolation;

import android.os.Build;
import android.os.IBinder;
import android.os.IVold;
import android.os.Parcel;
import android.os.RemoteException;
import java.lang.reflect.Field;
import java.util.LinkedHashMap;
import java.util.Map;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class m1 extends h0 {
    public static final LinkedHashMap c = new LinkedHashMap();
    public final l1 b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0076  */
    static {
        char c2;
        try {
            for (Field field : Class.forName("com.android.internal.os.Zygote").getDeclaredFields()) {
                if ((field.getModifiers() & 8) != 0) {
                    String name = field.getName();
                    switch (name.hashCode()) {
                        case -1795142025:
                            if (name.equals("MOUNT_EXTERNAL_LEGACY")) {
                                c2 = 4;
                                break;
                            } else {
                                c2 = 65535;
                                break;
                            }
                        case -203539974:
                            if (name.equals("MOUNT_EXTERNAL_INSTALLER")) {
                                c2 = 5;
                                break;
                            }
                            break;
                        case 91188049:
                            if (name.equals("MOUNT_EXTERNAL_WRITE")) {
                                c2 = 3;
                                break;
                            }
                            break;
                        case 279532733:
                            if (name.equals("MOUNT_EXTERNAL_FULL")) {
                                c2 = 6;
                                break;
                            }
                            break;
                        case 279765350:
                            if (name.equals("MOUNT_EXTERNAL_NONE")) {
                                c2 = 0;
                                break;
                            }
                            break;
                        case 279874500:
                            if (name.equals("MOUNT_EXTERNAL_READ")) {
                                c2 = 2;
                                break;
                            }
                            break;
                        case 1674170675:
                            if (name.equals("MOUNT_EXTERNAL_DEFAULT")) {
                                c2 = 1;
                                break;
                            }
                            break;
                        default:
                            c2 = 65535;
                            break;
                    }
                    switch (c2) {
                        case 0:
                        case 1:
                        case 2:
                        case 3:
                        case 4:
                        case 5:
                        case 6:
                            c.put(Integer.valueOf(field.getInt(null)), name);
                            break;
                    }
                }
            }
        } catch (ClassNotFoundException | IllegalAccessException unused) {
        }
        for (Map.Entry entry : c.entrySet()) {
            m0 m0Var = m0.b;
            Object[] objArr = {entry.getValue(), entry.getKey()};
            m0Var.getClass();
            m0.a("%s is %d", objArr);
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public m1(IBinder iBinder) {
        IVold iVoldAsInterface;
        super(iBinder);
        this.b = (Build.VERSION.SDK_INT >= 28 && (iVoldAsInterface = IVold.Stub.asInterface(iBinder)) != null) ? new l1(iVoldAsInterface) : null;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h0, android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        IVold.Stub stub = this.b;
        if (stub == null || !stub.b(i)) {
            return super.transact(i, parcel, parcel2, i2);
        }
        stub.transact(i, parcel, parcel2, i2);
        return true;
    }
}
