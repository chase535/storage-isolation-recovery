package rikka.storageisolation;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import android.content.IContentProvider;
import android.os.IBinder;

import androidx.collection.ArrayMap;

import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

import org.junit.jupiter.api.Test;

/** Guards the Java descriptors resolved directly by native and Binder code. */
final class RuntimeAbiTest {
    @Test
    void nativeEntryPointsKeepTheirDescriptors() throws Exception {
        assertStaticMethod(SystemProcess.class, "main", void.class, String[].class);
        assertStaticMethod(MediaProviderProcess.class, "main", void.class, String[].class);
        assertStaticMethod(DownloadProviderProcess.class, "main", void.class, String[].class);
        assertStaticMethod(ManagerApplicationProcess.class, "main", void.class, String[].class);
        assertStaticMethod(SystemProcess.class, "execTransact", boolean.class,
                int.class, long.class, long.class, int.class);
    }

    @Test
    void providerFacadeAndTransactionAdaptersRemainBinderCompatible() throws Exception {
        assertTrue(IContentProvider.class.isAssignableFrom(ContentProviderFacade.class));
        assertEquals(IBinder.class,
                ContentProviderFacade.class.getDeclaredMethod("asBinder").getReturnType());
        assertTrue(InterceptableBinder.class.isAssignableFrom(ContentProviderStubApi26.class));
        assertTrue(InterceptableBinder.class.isAssignableFrom(ContentProviderStubApi30.class));
        assertTrue(InterceptableBinder.class.isAssignableFrom(ContentProviderStubApi31.class));

        Set<String> providerOperations = Set.of("bulkInsert", "delete", "insert", "query", "update");
        long facadeOperations = java.util.Arrays.stream(
                        ContentProviderFacade.class.getDeclaredMethods())
                .filter(method -> providerOperations.contains(method.getName()))
                .peek(method -> {
                    assertTrue(Modifier.isPublic(method.getModifiers()));
                    assertTrue(Modifier.isFinal(method.getModifiers()));
                })
                .count();
        assertEquals(16, facadeOperations);

        assertNotNull(ContentProviderStubApi26.class.getDeclaredMethod("insert", String.class,
                android.net.Uri.class, android.content.ContentValues.class));
        assertNotNull(ContentProviderStubApi30.class.getDeclaredMethod(
                "insert", String.class, String.class,
                android.net.Uri.class, android.content.ContentValues.class,
                android.os.Bundle.class));
        assertNotNull(ContentProviderStubApi31.class.getDeclaredMethod(
                "insert", android.content.AttributionSource.class,
                android.net.Uri.class, android.content.ContentValues.class,
                android.os.Bundle.class));

    }

    @Test
    void providerPoliciesExposeSemanticSourceApi() throws Exception {
        assertStaticMethod(MediaProviderInterceptor.class, "getVolumeName", String.class,
                android.net.Uri.class);
        assertStaticMethod(MediaProviderInterceptor.class, "applyMutationPolicy", boolean.class,
                String.class, String.class, int.class, ModulePackageConfig.class,
                android.net.Uri.class, int.class, android.content.ContentValues.class);
        assertStaticMethod(MediaProviderInterceptor.class,
                "rewriteSelectionForVisibleFolders", void.class,
                ModulePackageConfig.class, String.class, int.class, String.class,
                String[].class, StringBuilder.class, java.util.ArrayList.class);
        assertStaticMethod(DownloadProviderInterceptor.class, "rewriteInsertHint", void.class,
                String.class, ModulePackageConfig.class, android.content.ContentValues.class);

        assertNotNull(MediaProviderInterceptor.MediaCursor.class.getDeclaredConstructor(
                android.database.Cursor.class,
                int.class, android.util.ArraySet.class, int.class));
        assertNotNull(DownloadProviderInterceptor.DownloadCursor.class.getDeclaredConstructor(
                android.database.Cursor.class,
                int.class, int.class, String[].class));
        assertTrue(Modifier.isStatic(MediaProviderInterceptor.MediaCursor.class.getModifiers()));
        assertTrue(Modifier.isStatic(
                DownloadProviderInterceptor.DownloadCursor.class.getModifiers()));
        assertNotNull(DownloadProviderProcess.ActivityManagerHook.class
                .getDeclaredConstructor(IBinder.class));
        assertNotNull(MediaProviderProcess.ActivityManagerHook.class
                .getDeclaredConstructor(IBinder.class));
        assertTrue(Modifier.isStatic(
                DownloadProviderProcess.ActivityManagerHook.class.getModifiers()));
        assertTrue(Modifier.isStatic(
                MediaProviderProcess.ActivityManagerHook.class.getModifiers()));
    }

    @Test
    void recoveredArrayMapKeepsAndroidxCollectionSemantics() {
        ArrayMap<CollisionKey, String> map = new ArrayMap<>();
        CollisionKey first = new CollisionKey("first");
        CollisionKey second = new CollisionKey("second");
        map.put(first, "one");
        map.put(second, "two");
        map.put(null, "null");

        assertEquals(3, map.size());
        assertEquals("one", map.get(first));
        assertEquals("two", map.get(second));
        assertEquals("null", map.get(null));

        Iterator<Map.Entry<CollisionKey, String>> iterator = map.entrySet().iterator();
        assertTrue(iterator.hasNext());
        iterator.next();
        iterator.remove();
        assertEquals(2, map.size());
    }

    @Test
    void hiddenApiBypassRetainsSemanticArtLayoutApi() throws Exception {
        Class<?> bypass = Class.forName("org.lsposed.hiddenapibypass.HiddenApiBypass", false,
                RuntimeAbiTest.class.getClassLoader());
        for (String field : new String[]{"UNSAFE", "METHOD_OFFSET", "METHODS_OFFSET",
                "ART_METHOD_SIZE", "ART_METHOD_BIAS"}) {
            assertNotNull(bypass.getDeclaredField(field));
        }
        assertNotNull(Class.forName(
                "org.lsposed.hiddenapibypass.CoreRuntimeClassLoader", false,
                RuntimeAbiTest.class.getClassLoader()));
        assertNotNull(Class.forName(
                "org.lsposed.hiddenapibypass.DexFieldLayout", false,
                RuntimeAbiTest.class.getClassLoader()));
        assertStaticMethod(bypass, "invokeBypass", Object.class,
                Class.class, Object.class, String.class, Object[].class);
        assertStaticMethod(bypass, "addHiddenApiExemptions", void.class, String[].class);
    }

    private static void assertStaticMethod(Class<?> owner, String name, Class<?> returnType,
                                           Class<?>... parameters) throws Exception {
        Method method = owner.getDeclaredMethod(name, parameters);
        assertTrue(Modifier.isPublic(method.getModifiers()), owner.getName() + '#' + name);
        assertTrue(Modifier.isStatic(method.getModifiers()), owner.getName() + '#' + name);
        assertEquals(returnType, method.getReturnType(), owner.getName() + '#' + name);
    }

    private static final class CollisionKey {
        private final String value;

        private CollisionKey(String value) {
            this.value = value;
        }

        @Override
        public int hashCode() {
            return 7;
        }

        @Override
        public boolean equals(Object other) {
            return other instanceof CollisionKey
                    && value.equals(((CollisionKey) other).value);
        }
    }
}
