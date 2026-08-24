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

public class ServiceManagerHook implements InvocationHandler {
    public IServiceManager originalServiceManager;

    public void onServiceAdded(String serviceName) throws InterruptedException {
    }

    public IBinder onServiceAdding(String serviceName, IBinder service) {
        return service;
    }

    public IBinder onServiceLookup(String serviceName, IBinder service) {
        return service;
    }

    @SuppressLint({"DiscouragedPrivateApi"})
    public synchronized void install() throws ReflectiveOperationException {
        if (this.originalServiceManager != null) {
            return;
        }
        Method getServiceManager =
                ServiceManager.class.getDeclaredMethod("getIServiceManager", new Class[0]);
        Field serviceManagerField = ServiceManager.class.getDeclaredField("sServiceManager");
        getServiceManager.setAccessible(true);
        serviceManagerField.setAccessible(true);
        this.originalServiceManager =
                (IServiceManager) getServiceManager.invoke(null, new Object[0]);
        serviceManagerField.set(null, Proxy.newProxyInstance(
                ServiceManagerHook.class.getClassLoader(),
                new Class[]{IServiceManager.class}, this));
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object proxy, Method method, Object[] arguments) throws Throwable {
        String methodName = method.getName();
        methodName.getClass();
        if (methodName.equals("getService")) {
            if (arguments.length < 1) {
                return method.invoke(this.originalServiceManager, arguments);
            }
            Object serviceNameArgument = arguments[0];
            if (!(serviceNameArgument instanceof String)) {
                return method.invoke(this.originalServiceManager, arguments);
            }
            String serviceName = (String) serviceNameArgument;
            Object result = method.invoke(this.originalServiceManager, arguments);
            return !(result instanceof IBinder)
                    ? result : onServiceLookup(serviceName, (IBinder) result);
        }
        if (!methodName.equals("addService")) {
            try {
                return method.invoke(this.originalServiceManager, arguments);
            } catch (InvocationTargetException invocationError) {
                Throwable targetException = invocationError.getTargetException();
                if (targetException != null) {
                    throw targetException;
                }
                throw invocationError;
            }
        }
        if (arguments.length < 2) {
            return method.invoke(this.originalServiceManager, arguments);
        }
        Object serviceNameArgument = arguments[0];
        if (!(serviceNameArgument instanceof String)) {
            return method.invoke(this.originalServiceManager, arguments);
        }
        Object serviceArgument = arguments[1];
        if (!(serviceArgument instanceof IBinder)) {
            return method.invoke(this.originalServiceManager, arguments);
        }
        String serviceName = (String) serviceNameArgument;
        arguments[1] = onServiceAdding(serviceName, (IBinder) serviceArgument);
        Object result = method.invoke(this.originalServiceManager, arguments);
        onServiceAdded(serviceName);
        return result;
    }
}
