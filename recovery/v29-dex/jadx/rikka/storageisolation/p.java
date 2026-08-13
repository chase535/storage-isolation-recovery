package rikka.storageisolation;

import android.os.IBinder;
import java.lang.reflect.Constructor;
import java.util.HashSet;
import java.util.function.Function;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final /* synthetic */ class p implements Function {
    public final /* synthetic */ int a;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        RuntimeException runtimeException;
        switch (this.a) {
            case 0:
                IBinder iBinder = (IBinder) obj;
                try {
                    Constructor<?> constructor = Class.forName("android.content.ContentProviderProxy").getConstructor(IBinder.class);
                    constructor.setAccessible(true);
                    return constructor.newInstance(iBinder);
                } finally {
                }
            default:
                IBinder iBinder2 = (IBinder) obj;
                HashSet hashSet = r.c;
                try {
                    Constructor<?> constructor2 = Class.forName("android.content.ContentProviderProxy").getConstructor(IBinder.class);
                    constructor2.setAccessible(true);
                    return constructor2.newInstance(iBinder2);
                } finally {
                }
        }
    }
}
