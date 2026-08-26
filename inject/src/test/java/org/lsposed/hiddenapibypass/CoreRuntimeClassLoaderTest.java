package org.lsposed.hiddenapibypass;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;

import org.junit.jupiter.api.Test;

/** Host-side contracts for ART layout discovery and its safe-failure behavior. */
final class CoreRuntimeClassLoaderTest {
    @Test
    void selectsTheFirstAndroidBootClassPathEntry() {
        assertEquals(
                "/apex/com.android.art/javalib/core-oj.jar",
                CoreRuntimeClassLoader.firstBootClassPathEntry(
                        "/apex/com.android.art/javalib/core-oj.jar:"
                                + "/apex/com.android.art/javalib/core-libart.jar"));
        assertEquals("core-oj.jar",
                CoreRuntimeClassLoader.firstBootClassPathEntry("core-oj.jar"));
        assertEquals("", CoreRuntimeClassLoader.firstBootClassPathEntry(""));
    }

    @Test
    void unavailableArtLayoutProducesAnObservableInvocationFailure() {
        assertThrows(ReflectiveOperationException.class,
                () -> HiddenApiBypass.invokeBypass(Object.class, null, "toString"));
    }

    @Test
    void computesMethodsOffsetForAndroid15AndAndroid17ClassLayouts() throws Exception {
        DexFieldLayout.Layout android15 = layoutForFields(
                new String[]{
                        "accessFlags", "classFlags", "classLoader", "classSize",
                        "clinitThreadId", "componentType", "copiedMethodsOffset", "dexCache",
                        "dexClassDefIndex", "dexTypeIndex", "extData", "iFields", "ifTable",
                        "methods", "name", "numReferenceInstanceFields",
                        "numReferenceStaticFields", "objectSize", "objectSizeAllocFastPath",
                        "primitiveType", "referenceInstanceOffsets", "sFields", "status",
                        "superClass", "virtualMethodsOffset", "vtable"},
                new String[]{
                        "I", "I", "Ljava/lang/ClassLoader;", "I", "I", "Ljava/lang/Class;",
                        "S", "Ljava/lang/Object;", "I", "I", "Ljava/lang/Object;", "J",
                        "[Ljava/lang/Object;", "J", "Ljava/lang/String;", "I", "I", "I",
                        "I", "I", "I", "J", "I", "Ljava/lang/Class;", "S",
                        "Ljava/lang/Object;"});
        DexFieldLayout.Layout android17 = layoutForFields(
                new String[]{
                        "accessFlags", "classFlags", "classLoader", "classSize",
                        "clinitThreadIdOrHash", "componentType", "dexCache", "dexClassDefIndex",
                        "dexTypeIndex", "extData", "fields", "ifTable", "methods", "name",
                        "numReferenceInstanceFields", "numReferenceStaticFields", "objectSize",
                        "objectSizeAllocFastPath", "primitiveType", "referenceInstanceOffsets",
                        "status", "superClass", "vtable"},
                new String[]{
                        "I", "I", "Ljava/lang/ClassLoader;", "I", "I", "Ljava/lang/Class;",
                        "Ljava/lang/Object;", "I", "I", "Ljava/lang/Object;", "J",
                        "[Ljava/lang/Object;", "J", "Ljava/lang/String;", "I", "I", "I",
                        "I", "I", "I", "I", "Ljava/lang/Class;", "Ljava/lang/Object;"});

        assertEquals(48, android15.offsetOf("methods"));
        assertEquals(48, android17.offsetOf("methods"));
        assertEquals(40, android15.offsetOf("iFields"));
        assertEquals(40, android17.offsetOf("fields"));
    }

    private static DexFieldLayout.Layout layoutForFields(String[] names, String[] types)
            throws Exception {
        Class<?> fieldClass = Class.forName(
                "org.lsposed.hiddenapibypass.DexFieldLayout$DexField");
        Constructor<?> fieldConstructor = fieldClass.getDeclaredConstructor(
                Integer.TYPE, String.class, String.class);
        fieldConstructor.setAccessible(true);
        ArrayList<Object> fields = new ArrayList<>();
        for (int index = 0; index < names.length; index++) {
            fields.add(fieldConstructor.newInstance(index, names[index], types[index]));
        }

        Method linkFields = DexFieldLayout.class.getDeclaredMethod(
                "linkFields", Integer.TYPE, ArrayList.class);
        linkFields.setAccessible(true);
        return (DexFieldLayout.Layout) linkFields.invoke(null, 8, fields);
    }
}
