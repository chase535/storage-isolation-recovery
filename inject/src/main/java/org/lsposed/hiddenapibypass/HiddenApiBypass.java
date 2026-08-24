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

package org.lsposed.hiddenapibypass;

import rikka.storageisolation.HiddenApiClassMirror;
import rikka.storageisolation.HiddenApiExecutableMirror;
import rikka.storageisolation.HiddenApiHandleInfo;
import rikka.storageisolation.HiddenApiInvokeStub;
import rikka.storageisolation.HiddenApiMethodHandleImpl;
import rikka.storageisolation.HiddenApiNeverCall;
import rikka.storageisolation.MethodHandlesApiModelOutline;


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
public final class HiddenApiBypass {
    public static final Unsafe UNSAFE;
    public static final long METHOD_OFFSET;
    public static final long METHODS_OFFSET;
    public static final long ART_METHOD_SIZE;
    public static final long ART_METHOD_BIAS;

    static {
        try {
            Unsafe unsafe = (Unsafe) Unsafe.class.getDeclaredMethod("getUnsafe").invoke(null);
            UNSAFE = unsafe;
            METHOD_OFFSET = unsafe.objectFieldOffset(
                    HiddenApiExecutableMirror.class.getDeclaredField("artMethod"));
            unsafe.objectFieldOffset(HiddenApiExecutableMirror.class.getDeclaredField("declaringClass"));
            long artOffset = unsafe.objectFieldOffset(
                    HiddenApiMethodHandleMirror.class.getDeclaredField("artFieldOrMethod"));
            unsafe.objectFieldOffset(HiddenApiMethodHandleImpl.class.getDeclaredField("info"));
            long methodsOffset = unsafe.objectFieldOffset(HiddenApiClassMirror.class.getDeclaredField("methods"));
            METHODS_OFFSET = methodsOffset;
            long instanceFieldsOffset = unsafe.objectFieldOffset(
                    HiddenApiClassMirror.class.getDeclaredField("iFields"));
            unsafe.objectFieldOffset(HiddenApiClassMirror.class.getDeclaredField("sFields"));
            unsafe.objectFieldOffset(HiddenApiHandleInfo.class.getDeclaredField("member"));

            Method first = HiddenApiNeverCall.class.getDeclaredMethod("firstMethod");
            Method second = HiddenApiNeverCall.class.getDeclaredMethod("secondMethod");
            first.setAccessible(true);
            second.setAccessible(true);
            MethodHandles.Lookup lookup = MethodHandlesApiModelOutline.lookup();
            MethodHandle firstHandle = MethodHandlesApiModelOutline.unreflect(lookup, first);
            MethodHandle secondHandle = MethodHandlesApiModelOutline.unreflect(lookup, second);
            long firstAddress = unsafe.getLong(firstHandle, artOffset);
            long secondAddress = unsafe.getLong(secondHandle, artOffset);
            long methodsAddress = unsafe.getLong(HiddenApiNeverCall.class, methodsOffset);
            ART_METHOD_SIZE = secondAddress - firstAddress;
            ART_METHOD_BIAS = firstAddress - methodsAddress - ART_METHOD_SIZE;

            Field firstField = HiddenApiNeverCall.class.getDeclaredField("firstInstanceField");
            Field secondField = HiddenApiNeverCall.class.getDeclaredField("secondInstanceField");
            firstField.setAccessible(true);
            secondField.setAccessible(true);
            MethodHandle firstGetter = MethodHandlesApiModelOutline.unreflectGetter(lookup,
                    firstField);
            MethodHandle secondGetter = MethodHandlesApiModelOutline.unreflectGetter(lookup,
                    secondField);
            unsafe.getLong(firstGetter, artOffset);
            unsafe.getLong(secondGetter, artOffset);
            unsafe.getLong(HiddenApiNeverCall.class, instanceFieldsOffset);
        } catch (ReflectiveOperationException error) {
            Log.e("HiddenApiBypass", "Initialize error", error);
            throw new ExceptionInInitializerError(error);
        }
    }

    private HiddenApiBypass() {
    }

    public static Object invokeBypass(
            Class<?> declaringClass,
            Object receiver,
            String methodName,
            Object... arguments)
            throws ReflectiveOperationException {
        if (receiver != null && !declaringClass.isInstance(receiver)) {
            throw new IllegalArgumentException(
                    "this object is not an instance of the given class");
        }

        Method invocationStub =
                HiddenApiInvokeStub.class.getDeclaredMethod("invoke", Object[].class);
        invocationStub.setAccessible(true);
        long methodsAddress = UNSAFE.getLong(declaringClass, METHODS_OFFSET);
        if (methodsAddress == 0) {
            throw new NoSuchMethodException("Cannot find matching method");
        }

        int methodCount = UNSAFE.getInt(methodsAddress);
        for (int index = 0; index < methodCount; index++) {
            long artMethodAddress =
                    methodsAddress + index * ART_METHOD_SIZE + ART_METHOD_BIAS;
            UNSAFE.putLong(invocationStub, METHOD_OFFSET, artMethodAddress);
            if (methodName.equals(invocationStub.getName())
                    && matches(invocationStub.getParameterTypes(), arguments)) {
                return invocationStub.invoke(receiver, arguments);
            }
        }
        throw new NoSuchMethodException("Cannot find matching method");
    }

    private static boolean matches(Class<?>[] parameterTypes, Object[] arguments) {
        if (parameterTypes.length != arguments.length) {
            return false;
        }
        for (int index = 0; index < parameterTypes.length; index++) {
            Class<?> parameterType = parameterTypes[index];
            Object argument = arguments[index];
            if (parameterType.isPrimitive()) {
                if (parameterType == int.class && !(argument instanceof Integer)
                        || parameterType == byte.class && !(argument instanceof Byte)
                        || parameterType == char.class && !(argument instanceof Character)
                        || parameterType == boolean.class && !(argument instanceof Boolean)
                        || parameterType == double.class && !(argument instanceof Double)
                        || parameterType == float.class && !(argument instanceof Float)
                        || parameterType == long.class && !(argument instanceof Long)
                        || parameterType == short.class && !(argument instanceof Short)) {
                    return false;
                }
            } else if (argument != null && !parameterType.isInstance(argument)) {
                return false;
            }
        }
        return true;
    }

    public static void addHiddenApiExemptions(String... exemptions) {
        try {
            Object vmRuntime = invokeBypass(VMRuntime.class, null, "getRuntime");
            invokeBypass(VMRuntime.class, vmRuntime, "setHiddenApiExemptions",
                    (Object) exemptions);
        } catch (Throwable error) {
            Log.w("HiddenApiBypass", "setHiddenApiExemptions", error);
        }
    }
}
