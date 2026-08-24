/* Copyright (C) 2021 LSPosed. Licensed under Apache-2.0.
 * Modified for the Storage Isolation v29 source recovery. */
package rikka.storageisolation;

public final class HiddenApiExecutableMirror extends HiddenApiAccessibleObjectMirror {
    private int accessFlags;
    private long artMethod;
    private HiddenApiClassMirror declaringClass;
    private HiddenApiClassMirror declaringClassOfOverriddenMethod;
    private Object[] parameters;
}
