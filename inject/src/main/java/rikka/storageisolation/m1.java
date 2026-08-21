package rikka.storageisolation;

import android.os.Build;
import android.os.IBinder;
import android.os.IVold;
import android.os.Parcel;
import android.os.RemoteException;
import java.lang.reflect.Field;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public final class m1 extends h0 {
    public static final LinkedHashMap c = new LinkedHashMap();
    public final l1 b;

    static {
        Set<String> modeFields = new HashSet<>(Arrays.asList(
                "MOUNT_EXTERNAL_NONE", "MOUNT_EXTERNAL_DEFAULT", "MOUNT_EXTERNAL_READ",
                "MOUNT_EXTERNAL_WRITE", "MOUNT_EXTERNAL_LEGACY",
                "MOUNT_EXTERNAL_INSTALLER", "MOUNT_EXTERNAL_FULL"));
        try {
            for (Field field : Class.forName("com.android.internal.os.Zygote").getDeclaredFields()) {
                String name = field.getName();
                if ((field.getModifiers() & 8) != 0 && modeFields.contains(name)) {
                    c.put(field.getInt(null), name);
                }
            }
        } catch (ClassNotFoundException | IllegalAccessException unused) {
        }
        for (Object item : c.entrySet()) {
            Map.Entry entry = (Map.Entry) item;
            m0 m0Var = m0.b;
            Object[] objArr = {entry.getValue(), entry.getKey()};
            m0Var.getClass();
            m0.a("%s is %d", objArr);
        }
    }

    public m1(IBinder iBinder) {
        super(iBinder);
        IVold iVoldAsInterface = IVold.Stub.asInterface(iBinder);
        this.b = Build.VERSION.SDK_INT >= 28 && iVoldAsInterface != null
                ? new l1(iVoldAsInterface) : null;
    }

    @Override // rikka.storageisolation.h0, android.os.IBinder
    public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        l1 stub = this.b;
        if (stub == null || !stub.b(i)) {
            return super.transact(i, parcel, parcel2, i2);
        }
        stub.transact(i, parcel, parcel2, i2);
        return true;
    }
}
