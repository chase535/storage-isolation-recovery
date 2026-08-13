package rikka.storageisolation;

import android.util.Log;
import dalvik.system.VMRuntime;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import sun.misc.Unsafe;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class f0 {
    public static final Unsafe a;
    public static final long b;
    public static final long c;
    public static final long d;
    public static final long e;

    static {
        new HashSet();
        try {
            Unsafe unsafe = (Unsafe) Unsafe.class.getDeclaredMethod("getUnsafe", new Class[0]).invoke(null, new Object[0]);
            a = unsafe;
            b = unsafe.objectFieldOffset(z.class.getDeclaredField("artMethod"));
            unsafe.objectFieldOffset(z.class.getDeclaredField("declaringClass"));
            long jObjectFieldOffset = unsafe.objectFieldOffset(org.lsposed.hiddenapibypass.a.class.getDeclaredField("artFieldOrMethod"));
            unsafe.objectFieldOffset(c0.class.getDeclaredField("info"));
            long jObjectFieldOffset2 = unsafe.objectFieldOffset(y.class.getDeclaredField("methods"));
            c = jObjectFieldOffset2;
            long jObjectFieldOffset3 = unsafe.objectFieldOffset(y.class.getDeclaredField("iFields"));
            unsafe.objectFieldOffset(y.class.getDeclaredField("sFields"));
            unsafe.objectFieldOffset(a0.class.getDeclaredField("member"));
            Method declaredMethod = d0.class.getDeclaredMethod("a", new Class[0]);
            Method declaredMethod2 = d0.class.getDeclaredMethod("b", new Class[0]);
            declaredMethod.setAccessible(true);
            declaredMethod2.setAccessible(true);
            MethodHandle methodHandleUnreflect = MethodHandles.lookup().unreflect(declaredMethod);
            MethodHandle methodHandleUnreflect2 = MethodHandles.lookup().unreflect(declaredMethod2);
            long j = unsafe.getLong(methodHandleUnreflect, jObjectFieldOffset);
            long j2 = unsafe.getLong(methodHandleUnreflect2, jObjectFieldOffset);
            long j3 = unsafe.getLong(d0.class, jObjectFieldOffset2);
            long j4 = j2 - j;
            d = j4;
            e = (j - j3) - j4;
            Field declaredField = d0.class.getDeclaredField("i");
            Field declaredField2 = d0.class.getDeclaredField("j");
            declaredField.setAccessible(true);
            declaredField2.setAccessible(true);
            MethodHandle methodHandleUnreflectGetter = MethodHandles.lookup().unreflectGetter(declaredField);
            MethodHandle methodHandleUnreflectGetter2 = MethodHandles.lookup().unreflectGetter(declaredField2);
            unsafe.getLong(methodHandleUnreflectGetter, jObjectFieldOffset);
            unsafe.getLong(methodHandleUnreflectGetter2, jObjectFieldOffset);
            unsafe.getLong(d0.class, jObjectFieldOffset3);
        } catch (ReflectiveOperationException e2) {
            Log.e("HiddenApiBypass", "Initialize error", e2);
            throw new ExceptionInInitializerError(e2);
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Removed duplicated region for block: B:79:0x00e2 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x00e7 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static Object a(Class cls, Object obj, String str, Object... objArr) throws NoSuchMethodException, SecurityException {
        boolean z;
        if (obj != null && !cls.isInstance(obj)) {
            throw new IllegalArgumentException("this object is not an instance of the given class");
        }
        Method declaredMethod = b0.class.getDeclaredMethod("invoke", Object[].class);
        declaredMethod.setAccessible(true);
        Unsafe unsafe = a;
        long j = unsafe.getLong(cls, c);
        if (j == 0) {
            throw new NoSuchMethodException("Cannot find matching method");
        }
        int i = unsafe.getInt(j);
        for (int i2 = 0; i2 < i; i2++) {
            a.putLong(declaredMethod, b, (i2 * d) + j + e);
            if (str.equals(declaredMethod.getName())) {
                Class<?>[] parameterTypes = declaredMethod.getParameterTypes();
                if (parameterTypes.length != objArr.length) {
                    z = false;
                    if (!z) {
                        return declaredMethod.invoke(obj, objArr);
                    }
                } else {
                    for (int i3 = 0; i3 < parameterTypes.length; i3++) {
                        if (!parameterTypes[i3].isPrimitive()) {
                            Object obj2 = objArr[i3];
                            if (obj2 != null && !parameterTypes[i3].isInstance(obj2)) {
                                z = false;
                                break;
                            }
                        } else {
                            Class<?> cls2 = parameterTypes[i3];
                            if ((cls2 == Integer.TYPE && !(objArr[i3] instanceof Integer)) || ((cls2 == Byte.TYPE && !(objArr[i3] instanceof Byte)) || ((cls2 == Character.TYPE && !(objArr[i3] instanceof Character)) || ((cls2 == Boolean.TYPE && !(objArr[i3] instanceof Boolean)) || ((cls2 == Double.TYPE && !(objArr[i3] instanceof Double)) || ((cls2 == Float.TYPE && !(objArr[i3] instanceof Float)) || ((cls2 == Long.TYPE && !(objArr[i3] instanceof Long)) || (cls2 == Short.TYPE && !(objArr[i3] instanceof Short))))))))) {
                                z = false;
                                break;
                            }
                        }
                    }
                    z = true;
                    if (!z) {
                    }
                }
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    public static void b(String... strArr) {
        try {
            a(VMRuntime.class, a(VMRuntime.class, null, "getRuntime", new Object[0]), "setHiddenApiExemptions", strArr);
        } catch (Throwable th) {
            Log.w("HiddenApiBypass", "setHiddenApiExemptions", th);
        }
    }
}
