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

public final class VoldBinderHook extends ForwardingBinder {
    public static final LinkedHashMap<Integer, String> MOUNT_MODES = new LinkedHashMap<>();
    public final VoldInterceptor interceptor;

    static {
        Set<String> modeFields = new HashSet<>(Arrays.asList(
                "MOUNT_EXTERNAL_NONE", "MOUNT_EXTERNAL_DEFAULT", "MOUNT_EXTERNAL_READ",
                "MOUNT_EXTERNAL_WRITE", "MOUNT_EXTERNAL_LEGACY",
                "MOUNT_EXTERNAL_INSTALLER", "MOUNT_EXTERNAL_FULL"));
        modeFields.add("MOUNT_EXTERNAL_PASS_THROUGH");
        modeFields.add("MOUNT_EXTERNAL_ANDROID_WRITABLE");
        try {
            for (Field field : Class.forName("com.android.internal.os.Zygote").getDeclaredFields()) {
                String name = field.getName();
                if ((field.getModifiers() & 8) != 0 && modeFields.contains(name)) {
                    MOUNT_MODES.put(field.getInt(null), name);
                }
            }
        } catch (ClassNotFoundException | IllegalAccessException reflectionFailure) {
        }
        for (Map.Entry<Integer, String> entry : MOUNT_MODES.entrySet()) {
            Logger.debug("%s is %d", entry.getValue(), entry.getKey());
        }
    }

    public VoldBinderHook(IBinder original) {
        super(original);
        IVold vold = IVold.Stub.asInterface(original);
        this.interceptor = Build.VERSION.SDK_INT >= 28 && vold != null
                ? new VoldInterceptor(vold) : null;
    }

    @Override // ForwardingBinder, android.os.IBinder
    public final boolean transact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        VoldInterceptor stub = this.interceptor;
        if (stub == null || !stub.isTransactionIntercepted(transactionCode)) {
            return super.transact(transactionCode, data, reply, flags);
        }
        stub.transact(transactionCode, data, reply, flags);
        return true;
    }
}
