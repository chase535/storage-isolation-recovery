package rikka.storageisolation;

import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final /* synthetic */ class e0 {
    private e0() {
    }

    public static MethodHandle a(MethodHandles.Lookup lookup, Field field)
            throws IllegalAccessException {
        return lookup.unreflectGetter(field);
    }

    public static MethodHandle b(MethodHandles.Lookup lookup, Method method)
            throws IllegalAccessException {
        return lookup.unreflect(method);
    }

    public static MethodHandles.Lookup c() {
        return MethodHandles.lookup();
    }
}
