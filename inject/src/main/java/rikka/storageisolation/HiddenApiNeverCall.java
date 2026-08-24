/* Copyright (C) 2021 LSPosed. Licensed under Apache-2.0.
 * Modified for the Storage Isolation v29 source recovery. */
package rikka.storageisolation;

public final class HiddenApiNeverCall {
    private static int firstStaticField;
    private static int secondStaticField;
    private int firstInstanceField;
    private int secondInstanceField;

    private static void firstMethod() {
    }

    private static void secondMethod() {
    }
}
