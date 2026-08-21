package rikka.storageisolation;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import android.content.IContentProvider;
import android.os.IBinder;

import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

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
    void fuseBridgeMatchesNativeJniLookups() throws Exception {
        assertStaticMethod(MediaProviderProcess.class, "onFuseInsert", int.class,
                String.class, int.class, int.class);
        assertStaticMethod(MediaProviderProcess.class, "onFuseOpenLegacy", int.class,
                String.class, int.class, int.class);
        assertStaticMethod(MediaProviderProcess.class, "onFuseOpen", Object.class,
                String.class, String.class, int.class, int.class, int.class,
                boolean.class, boolean.class, boolean.class, Object.class);
    }

    @Test
    void providerFacadeAndTransactionAdaptersRemainBinderCompatible() throws Exception {
        assertTrue(IContentProvider.class.isAssignableFrom(n.class));
        assertEquals(IBinder.class, n.class.getDeclaredMethod("asBinder").getReturnType());
        assertTrue(g0.class.isAssignableFrom(o.class));
        assertTrue(g0.class.isAssignableFrom(q.class));
        assertTrue(g0.class.isAssignableFrom(r.class));

        assertNotNull(o.class.getDeclaredMethod("insert", String.class,
                android.net.Uri.class, android.content.ContentValues.class));
        assertNotNull(q.class.getDeclaredMethod("insert", String.class, String.class,
                android.net.Uri.class, android.content.ContentValues.class,
                android.os.Bundle.class));
        assertNotNull(r.class.getDeclaredMethod("insert", android.content.AttributionSource.class,
                android.net.Uri.class, android.content.ContentValues.class,
                android.os.Bundle.class));

        assertNotNull(o.class.getDeclaredMethod("update", String.class,
                android.net.Uri.class, android.content.ContentValues.class,
                String.class, String[].class).getAnnotation(g1.class));
        assertNotNull(q.class.getDeclaredMethod("update", String.class, String.class,
                android.net.Uri.class, android.content.ContentValues.class,
                android.os.Bundle.class).getAnnotation(g1.class));
    }

    @Test
    void mediaRoutesMatchRecoveredCollectionAndItemBranches() throws Exception {
        Method collection = q0.class.getDeclaredMethod("isCollection", int.class);
        Method item = q0.class.getDeclaredMethod("isItem", int.class);
        collection.setAccessible(true);
        item.setAccessible(true);

        for (int route : new int[]{1, 100, 200, 700, 800}) {
            assertTrue((Boolean) collection.invoke(null, route), "collection route " + route);
            assertFalse((Boolean) item.invoke(null, route), "not an item route " + route);
        }
        for (int route : new int[]{2, 101, 201, 701, 801}) {
            assertFalse((Boolean) collection.invoke(null, route), "not a collection route " + route);
            assertTrue((Boolean) item.invoke(null, route), "item route " + route);
        }
    }

    @Test
    void hiddenApiBypassRetainsRecoveredArtLayoutAbi() throws Exception {
        Class<?> bypass = Class.forName("rikka.storageisolation.f0", false,
                RuntimeAbiTest.class.getClassLoader());
        for (String field : new String[]{"a", "b", "c", "d", "e"}) {
            assertNotNull(bypass.getDeclaredField(field));
        }
        assertStaticMethod(bypass, "a", Object.class,
                Class.class, Object.class, String.class, Object[].class);
        assertStaticMethod(bypass, "b", void.class, String[].class);
    }

    private static void assertStaticMethod(Class<?> owner, String name, Class<?> returnType,
                                           Class<?>... parameters) throws Exception {
        Method method = owner.getDeclaredMethod(name, parameters);
        assertTrue(Modifier.isPublic(method.getModifiers()), owner.getName() + '#' + name);
        assertTrue(Modifier.isStatic(method.getModifiers()), owner.getName() + '#' + name);
        assertEquals(returnType, method.getReturnType(), owner.getName() + '#' + name);
    }
}
