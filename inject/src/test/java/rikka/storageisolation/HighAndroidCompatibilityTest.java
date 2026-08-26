package rikka.storageisolation;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import android.app.IApplicationThread;
import android.content.AttributionSource;
import android.content.ContentValues;
import android.content.pm.IPackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;

import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

import org.junit.jupiter.api.Test;

/** Contracts shared by Android 11 through Android 17 framework Binder implementations. */
final class HighAndroidCompatibilityTest {
    @Test
    void android11ProviderOperationsAllParticipateInTransactionDiscovery() throws Exception {
        assertIntercepted(ContentProviderStubApi30.class, "query",
                String.class, String.class, Uri.class, String[].class, Bundle.class,
                ICancellationSignal.class);
        assertIntercepted(ContentProviderStubApi30.class, "insert",
                String.class, String.class, Uri.class, ContentValues.class, Bundle.class);
        assertIntercepted(ContentProviderStubApi30.class, "bulkInsert",
                String.class, String.class, Uri.class, ContentValues[].class);
        assertIntercepted(ContentProviderStubApi30.class, "delete",
                String.class, String.class, Uri.class, Bundle.class);
        assertIntercepted(ContentProviderApi30TransactionFacade.class, "update",
                String.class, String.class, Uri.class, ContentValues.class, Bundle.class);
    }

    @Test
    void android12Through17UseTheStableAttributionSourceProviderAbi() throws Exception {
        assertIntercepted(ContentProviderStubApi31.class, "query",
                AttributionSource.class, Uri.class, String[].class, Bundle.class,
                ICancellationSignal.class);
        assertIntercepted(ContentProviderStubApi31.class, "insert",
                AttributionSource.class, Uri.class, ContentValues.class, Bundle.class);
        assertIntercepted(ContentProviderStubApi31.class, "bulkInsert",
                AttributionSource.class, Uri.class, ContentValues[].class);
        assertIntercepted(ContentProviderStubApi31.class, "delete",
                AttributionSource.class, Uri.class, Bundle.class);
        assertIntercepted(ContentProviderStubApi31.class, "update",
                AttributionSource.class, Uri.class, ContentValues.class, Bundle.class);
    }

    @Test
    void activityManagerAndVoldHooksRetainTheirStableHighAndroidSignatures()
            throws Exception {
        assertIntercepted(ActivityManagerInterceptor.class, "publishContentProviders",
                IApplicationThread.class, List.class);
        assertIntercepted(VoldInterceptor.class, "remountUid", Integer.TYPE, Integer.TYPE);
    }

    @Test
    void android12AndLaterVoldModesAreRecognized() {
        assertTrue(VoldBinderHook.MOUNT_MODES.containsValue("MOUNT_EXTERNAL_PASS_THROUGH"));
        assertTrue(VoldBinderHook.MOUNT_MODES.containsValue("MOUNT_EXTERNAL_ANDROID_WRITABLE"));
    }

    @Test
    void android17PackageQueryUsesTheRuntimeReturnDescriptor() throws Exception {
        AtomicReference<Method> invokedMethod = new AtomicReference<>();
        AtomicReference<Object[]> invokedArguments = new AtomicReference<>();
        IPackageManager packageManager = (IPackageManager) Proxy.newProxyInstance(
                IPackageManager.class.getClassLoader(),
                new Class<?>[]{IPackageManager.class},
                (proxy, method, arguments) -> {
                    invokedMethod.set(method);
                    invokedArguments.set(arguments == null ? null : arguments.clone());
                    return null;
                });

        long flags = 0x1_0000_0000L;
        assertNull(PackageManagerApi37.getInstalledPackages(packageManager, flags, 12));
        assertEquals("getInstalledPackages", invokedMethod.get().getName());
        assertEquals(flags, invokedArguments.get()[0]);
        assertEquals(12, invokedArguments.get()[1]);
    }

    private static void assertIntercepted(Class<?> owner, String methodName,
                                          Class<?>... parameterTypes) throws Exception {
        Method method = owner.getDeclaredMethod(methodName, parameterTypes);
        assertNotNull(method.getAnnotation(InterceptTransaction.class),
                owner.getSimpleName() + '#' + methodName);
    }
}
