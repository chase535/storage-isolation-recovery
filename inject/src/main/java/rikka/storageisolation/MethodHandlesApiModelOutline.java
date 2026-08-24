package rikka.storageisolation;

import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final /* synthetic */ class MethodHandlesApiModelOutline {
    private MethodHandlesApiModelOutline() {
    }

    public static MethodHandle unreflectGetter(MethodHandles.Lookup lookup, Field field)
            throws IllegalAccessException {
        return lookup.unreflectGetter(field);
    }

    public static MethodHandle unreflect(MethodHandles.Lookup lookup, Method method)
            throws IllegalAccessException {
        return lookup.unreflect(method);
    }

    public static MethodHandles.Lookup lookup() {
        return MethodHandles.lookup();
    }
}
