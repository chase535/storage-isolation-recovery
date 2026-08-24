/* Copyright (C) 2021 LSPosed. Licensed under Apache-2.0.
 * Modified for the Storage Isolation v29 source recovery. */
package rikka.storageisolation;

public final class HiddenApiInvokeStub {
    private HiddenApiInvokeStub(Object... arguments) {
        throw new IllegalStateException("Failed to new a instance");
    }

    private static Object invoke(Object... arguments) {
        throw new IllegalStateException("Failed to invoke the method");
    }
}
