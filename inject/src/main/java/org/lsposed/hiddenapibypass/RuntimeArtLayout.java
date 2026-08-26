/*
 * Copyright (C) 2021-2025 LSPosed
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
 */

package org.lsposed.hiddenapibypass;

import android.os.Build;

import java.io.IOException;
import java.lang.invoke.MethodHandle;
import java.lang.reflect.Executable;

import rikka.storageisolation.HiddenApiClassMirror;
import rikka.storageisolation.HiddenApiExecutableMirror;

import sun.misc.Unsafe;

/** Resolves the live ART field layout without adding methods to the recovered bridge ABI. */
final class RuntimeArtLayout {
    private static Throwable initializationFailure;

    private RuntimeArtLayout() {
    }

    static long[] resolve(Unsafe unsafe) throws ReflectiveOperationException {
        // Preserve the recovered Android 11-15 path exactly. The DEX scanner is
        // needed only after Android 16 changed java.lang.Class's field layout.
        if (Build.VERSION.SDK_INT < 36) {
            return offsetsFromLayoutClasses(unsafe, HiddenApiExecutableMirror.class,
                    HiddenApiMethodHandleMirror.class, HiddenApiClassMirror.class);
        }

        Throwable dexLayoutFailure;
        try {
            DexFieldLayout scanner = new DexFieldLayout();
            scanner.scanPath(CoreRuntimeClassLoader.getCoreRuntimePath());
            return validateOffsets(new long[]{
                    scanner.layoutOf(DexFieldLayout.EXECUTABLE).offsetOf("artMethod"),
                    scanner.layoutOf(DexFieldLayout.METHOD_HANDLE)
                            .offsetOf("artFieldOrMethod"),
                    scanner.layoutOf(DexFieldLayout.CLASS).offsetOf("methods")});
        } catch (IOException | ReflectiveOperationException | RuntimeException
                | LinkageError error) {
            dexLayoutFailure = error;
        }

        try {
            CoreRuntimeClassLoader runtimeClassLoader = new CoreRuntimeClassLoader();
            Class<?> executableLayout = runtimeClassLoader.loadClass(Executable.class.getName());
            Class<?> methodHandleLayout = runtimeClassLoader.loadClass(MethodHandle.class.getName());
            Class<?> classLayout = runtimeClassLoader.loadClass(Class.class.getName());
            if (Build.VERSION.SDK_INT >= 36
                    && (executableLayout == HiddenApiExecutableMirror.class
                    || methodHandleLayout == HiddenApiMethodHandleMirror.class
                    || classLayout == HiddenApiClassMirror.class)) {
                throw new ClassNotFoundException(
                        "Android 16+ core runtime layout could not be loaded completely");
            }
            return offsetsFromLayoutClasses(
                    unsafe, executableLayout, methodHandleLayout, classLayout);
        } catch (ReflectiveOperationException | LinkageError | RuntimeException
                runtimeLayoutFailure) {
            if (Build.VERSION.SDK_INT >= 36) {
                ReflectiveOperationException failure =
                        runtimeLayoutFailure instanceof ReflectiveOperationException
                                ? (ReflectiveOperationException) runtimeLayoutFailure
                                : new ReflectiveOperationException(
                                        "Unable to load Android 16+ core runtime layout",
                                        runtimeLayoutFailure);
                failure.addSuppressed(dexLayoutFailure);
                throw failure;
            }
            return offsetsFromLayoutClasses(unsafe, HiddenApiExecutableMirror.class,
                    HiddenApiMethodHandleMirror.class, HiddenApiClassMirror.class);
        }
    }

    static void recordInitializationFailure(Throwable failure) {
        initializationFailure = failure;
    }

    static Throwable getInitializationFailure() {
        return initializationFailure;
    }

    private static long[] offsetsFromLayoutClasses(
            Unsafe unsafe, Class<?> executableLayout, Class<?> methodHandleLayout,
            Class<?> classLayout) throws NoSuchFieldException {
        long methodOffset = unsafe.objectFieldOffset(
                executableLayout.getDeclaredField("artMethod"));
        long artOffset = unsafe.objectFieldOffset(
                methodHandleLayout.getDeclaredField("artFieldOrMethod"));
        long methodsOffset = unsafe.objectFieldOffset(
                classLayout.getDeclaredField("methods"));
        return validateOffsets(new long[]{methodOffset, artOffset, methodsOffset});
    }

    private static long[] validateOffsets(long[] offsets) {
        if (offsets[0] <= 0L || offsets[1] <= 0L || offsets[2] <= 0L) {
            throw new IllegalStateException("Invalid core runtime field offsets");
        }
        return offsets;
    }
}
