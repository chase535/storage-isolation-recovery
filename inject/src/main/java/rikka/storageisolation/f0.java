/*
 * Copyright (C) 2021 LSPosed
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Modified for the Storage Isolation v29 source recovery.
 */

package rikka.storageisolation;

import android.util.Log;

import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

import dalvik.system.VMRuntime;
import sun.misc.Unsafe;

/**
 * HiddenApiBypass 4.3 subset retained by the v29 shrinker.
 *
 * <p>Ordinary reflection cannot enumerate blocked framework methods on Android
 * P and later. This implementation walks the ART method table through
 * {@link Unsafe}, matching the recovered DEX instead of relying on a direct
 * hidden-API call.</p>
 */
public final class f0 {
    public static final Unsafe a;
    public static final long b;
    public static final long c;
    public static final long d;
    public static final long e;

    static {
        try {
            Unsafe unsafe = (Unsafe) Unsafe.class.getDeclaredMethod("getUnsafe").invoke(null);
            a = unsafe;
            b = unsafe.objectFieldOffset(z.class.getDeclaredField("artMethod"));
            unsafe.objectFieldOffset(z.class.getDeclaredField("declaringClass"));
            long artOffset = unsafe.objectFieldOffset(
                    org.lsposed.hiddenapibypass.a.class.getDeclaredField("artFieldOrMethod"));
            unsafe.objectFieldOffset(c0.class.getDeclaredField("info"));
            long methodsOffset = unsafe.objectFieldOffset(y.class.getDeclaredField("methods"));
            c = methodsOffset;
            long instanceFieldsOffset = unsafe.objectFieldOffset(
                    y.class.getDeclaredField("iFields"));
            unsafe.objectFieldOffset(y.class.getDeclaredField("sFields"));
            unsafe.objectFieldOffset(a0.class.getDeclaredField("member"));

            Method first = d0.class.getDeclaredMethod("a");
            Method second = d0.class.getDeclaredMethod("b");
            first.setAccessible(true);
            second.setAccessible(true);
            MethodHandle firstHandle = MethodHandles.lookup().unreflect(first);
            MethodHandle secondHandle = MethodHandles.lookup().unreflect(second);
            long firstAddress = unsafe.getLong(firstHandle, artOffset);
            long secondAddress = unsafe.getLong(secondHandle, artOffset);
            long methodsAddress = unsafe.getLong(d0.class, methodsOffset);
            d = secondAddress - firstAddress;
            e = firstAddress - methodsAddress - d;

            Field firstField = d0.class.getDeclaredField("i");
            Field secondField = d0.class.getDeclaredField("j");
            firstField.setAccessible(true);
            secondField.setAccessible(true);
            MethodHandle firstGetter = MethodHandles.lookup().unreflectGetter(firstField);
            MethodHandle secondGetter = MethodHandles.lookup().unreflectGetter(secondField);
            unsafe.getLong(firstGetter, artOffset);
            unsafe.getLong(secondGetter, artOffset);
            unsafe.getLong(d0.class, instanceFieldsOffset);
        } catch (ReflectiveOperationException error) {
            Log.e("HiddenApiBypass", "Initialize error", error);
            throw new ExceptionInInitializerError(error);
        }
    }

    private f0() {
    }

    public static Object a(Class<?> owner, Object receiver, String name, Object... args)
            throws ReflectiveOperationException {
        if (receiver != null && !owner.isInstance(receiver)) {
            throw new IllegalArgumentException(
                    "this object is not an instance of the given class");
        }

        Method stub = b0.class.getDeclaredMethod("invoke", Object[].class);
        stub.setAccessible(true);
        long methods = a.getLong(owner, c);
        if (methods == 0) {
            throw new NoSuchMethodException("Cannot find matching method");
        }

        int count = a.getInt(methods);
        for (int index = 0; index < count; index++) {
            long method = methods + index * d + e;
            a.putLong(stub, b, method);
            if (name.equals(stub.getName())
                    && matches(stub.getParameterTypes(), args)) {
                return stub.invoke(receiver, args);
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    private static boolean matches(Class<?>[] parameters, Object[] args) {
        if (parameters.length != args.length) {
            return false;
        }
        for (int index = 0; index < parameters.length; index++) {
            Class<?> parameter = parameters[index];
            Object argument = args[index];
            if (parameter.isPrimitive()) {
                if (parameter == int.class && !(argument instanceof Integer)
                        || parameter == byte.class && !(argument instanceof Byte)
                        || parameter == char.class && !(argument instanceof Character)
                        || parameter == boolean.class && !(argument instanceof Boolean)
                        || parameter == double.class && !(argument instanceof Double)
                        || parameter == float.class && !(argument instanceof Float)
                        || parameter == long.class && !(argument instanceof Long)
                        || parameter == short.class && !(argument instanceof Short)) {
                    return false;
                }
            } else if (argument != null && !parameter.isInstance(argument)) {
                return false;
            }
        }
        return true;
    }

    public static void b(String... exemptions) {
        try {
            Object runtime = a(VMRuntime.class, null, "getRuntime");
            a(VMRuntime.class, runtime, "setHiddenApiExemptions", (Object) exemptions);
        } catch (Throwable error) {
            Log.w("HiddenApiBypass", "setHiddenApiExemptions", error);
        }
    }
}
