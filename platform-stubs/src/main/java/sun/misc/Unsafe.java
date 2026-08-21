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
 */

package sun.misc;

import java.lang.reflect.Field;

/** Compile-only Android {@code Unsafe} signatures used by HiddenApiBypass. */
public class Unsafe {
    public native long getLong(Object object, long offset);

    public native void putLong(Object object, long offset, long value);

    public native int getInt(long address);

    public long objectFieldOffset(Field field) {
        throw new RuntimeException("Stub!");
    }
}
