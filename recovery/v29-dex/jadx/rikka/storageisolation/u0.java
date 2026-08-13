package rikka.storageisolation;

import android.annotation.SuppressLint;
import android.os.IBinder;
import android.os.IServiceManager;
import android.os.ServiceManager;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public class u0 implements InvocationHandler {
    public IServiceManager a;

    public void a(String str) {
    }

    public IBinder b(String str, IBinder iBinder) {
        return iBinder;
    }

    public IBinder c(String str, IBinder iBinder) {
        return iBinder;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @SuppressLint({"DiscouragedPrivateApi"})
    public synchronized void install() {
        if (this.a != null) {
            return;
        }
        Method declaredMethod = ServiceManager.class.getDeclaredMethod("getIServiceManager", new Class[0]);
        Field declaredField = ServiceManager.class.getDeclaredField("sServiceManager");
        declaredMethod.setAccessible(true);
        declaredField.setAccessible(true);
        this.a = (IServiceManager) declaredMethod.invoke(null, new Object[0]);
        declaredField.set(null, Proxy.newProxyInstance(u0.class.getClassLoader(), new Class[]{IServiceManager.class}, this));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
        String name = method.getName();
        name.getClass();
        if (name.equals("getService")) {
            if (objArr.length < 1) {
                return method.invoke(this.a, objArr);
            }
            Object obj2 = objArr[0];
            if (!(obj2 instanceof String)) {
                return method.invoke(this.a, objArr);
            }
            String str = (String) obj2;
            Object objInvoke = method.invoke(this.a, objArr);
            return !(objInvoke instanceof IBinder) ? objInvoke : c(str, (IBinder) objInvoke);
        }
        if (!name.equals("addService")) {
            try {
                return method.invoke(this.a, objArr);
            } catch (InvocationTargetException e) {
                Throwable targetException = e.getTargetException();
                if (targetException != null) {
                    throw targetException;
                }
                throw e;
            }
        }
        if (objArr.length < 2) {
            return method.invoke(this.a, objArr);
        }
        Object obj3 = objArr[0];
        if (!(obj3 instanceof String)) {
            return method.invoke(this.a, objArr);
        }
        Object obj4 = objArr[1];
        if (!(obj4 instanceof IBinder)) {
            return method.invoke(this.a, objArr);
        }
        String str2 = (String) obj3;
        objArr[1] = b(str2, (IBinder) obj4);
        Object objInvoke2 = method.invoke(this.a, objArr);
        a(str2);
        return objInvoke2;
    }
}
