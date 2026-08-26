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
 *
 * Adapted from AndroidHiddenApiBypass 6.1 for Storage Isolation.
 */

package org.lsposed.hiddenapibypass;

import dalvik.system.PathClassLoader;

import java.lang.invoke.MethodHandle;
import java.lang.reflect.Executable;

import rikka.storageisolation.HiddenApiClassMirror;
import rikka.storageisolation.HiddenApiExecutableMirror;

/** Loads layout-only copies of core ART classes from the running boot class path. */
final class CoreRuntimeClassLoader extends PathClassLoader {
    CoreRuntimeClassLoader() {
        super(getCoreRuntimePath(), null);
    }

    static String getCoreRuntimePath() {
        return firstBootClassPathEntry(System.getProperty("java.boot.class.path", ""));
    }

    static String firstBootClassPathEntry(String bootClassPath) {
        int separator = bootClassPath.indexOf(':');
        return separator < 0 ? bootClassPath : bootClassPath.substring(0, separator);
    }

    @Override
    public Class<?> loadClass(String name) throws ClassNotFoundException {
        if (Object.class.getName().equals(name)) {
            return Object.class;
        }
        try {
            return findClass(name);
        } catch (ClassNotFoundException ignored) {
            // Old core libraries may not contain loadable class definitions. The recovered
            // mirrors remain valid for the Android 11-15 layout family in that case.
        }
        if (Executable.class.getName().equals(name)) {
            return HiddenApiExecutableMirror.class;
        }
        if (MethodHandle.class.getName().equals(name)) {
            return HiddenApiMethodHandleMirror.class;
        }
        if (Class.class.getName().equals(name)) {
            return HiddenApiClassMirror.class;
        }
        return super.loadClass(name);
    }
}
