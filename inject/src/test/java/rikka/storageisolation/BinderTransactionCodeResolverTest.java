package rikka.storageisolation;

import static org.junit.jupiter.api.Assertions.assertEquals;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;

import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Set;

import org.junit.jupiter.api.Test;

/** Verifies transaction discovery against the shape of generated framework proxies. */
final class BinderTransactionCodeResolverTest {
    private static final int REFERENCE_ARGUMENTS_TRANSACTION = 41;
    private static final int PRIMITIVE_ARGUMENTS_TRANSACTION = 73;
    private static final int API_30_UPDATE_TRANSACTION = 91;

    @Test
    void resolvesAllArgumentsThroughANonPublicGeneratedProxy() throws Exception {
        BinderTransactionCodeResolver resolver =
                new BinderTransactionCodeResolver(GeneratedServiceStub.class);

        assertEquals(
                Set.of(REFERENCE_ARGUMENTS_TRANSACTION, PRIMITIVE_ARGUMENTS_TRANSACTION,
                        API_30_UPDATE_TRANSACTION),
                resolver.resolveAnnotated(InterceptedOperations.class, "GeneratedService"));
    }

    @Test
    void android11ResolutionDoesNotLoadAttributionSource() throws Exception {
        ClassLoader android11ClassLoader = new ClassLoader(getClass().getClassLoader()) {
            @Override
            protected synchronized Class<?> loadClass(String name, boolean resolve)
                    throws ClassNotFoundException {
                if (name.equals("android.content.AttributionSource")) {
                    throw new ClassNotFoundException(name);
                }
                if (!name.startsWith(BinderTransactionCodeResolver.class.getName())) {
                    return super.loadClass(name, resolve);
                }
                Class<?> loadedClass = findLoadedClass(name);
                if (loadedClass == null) {
                    loadedClass = defineResolverClass(name);
                }
                if (resolve) {
                    resolveClass(loadedClass);
                }
                return loadedClass;
            }

            private Class<?> defineResolverClass(String name) throws ClassNotFoundException {
                String resourceName = name.replace('.', '/') + ".class";
                try (InputStream stream = getParent().getResourceAsStream(resourceName)) {
                    if (stream == null) {
                        throw new ClassNotFoundException(name);
                    }
                    byte[] classBytes = stream.readAllBytes();
                    return defineClass(name, classBytes, 0, classBytes.length);
                } catch (IOException error) {
                    throw new ClassNotFoundException(name, error);
                }
            }
        };

        Class<?> resolverClass = Class.forName(
                BinderTransactionCodeResolver.class.getName(), true, android11ClassLoader);
        Object resolver = resolverClass.getConstructor(Class.class)
                .newInstance(GeneratedServiceStub.class);
        Method resolveAnnotated = resolverClass.getMethod(
                "resolveAnnotated", Class.class, String.class);

        assertEquals(
                Set.of(REFERENCE_ARGUMENTS_TRANSACTION, PRIMITIVE_ARGUMENTS_TRANSACTION,
                        API_30_UPDATE_TRANSACTION),
                resolveAnnotated.invoke(resolver, InterceptedOperations.class,
                        "Android11GeneratedService"));
    }

    static final class GeneratedServiceStub {
        private GeneratedServiceStub() {
        }

        public static Object asInterface(IBinder binder) {
            return new GeneratedServiceProxy(binder);
        }
    }

    private static final class GeneratedServiceProxy {
        private final IBinder binder;

        private GeneratedServiceProxy(IBinder binder) {
            this.binder = binder;
        }

        public void referenceArguments(Object applicationThread, List<?> providers,
                                       Object callback, String[] names)
                throws RemoteException {
            binder.transact(REFERENCE_ARGUMENTS_TRANSACTION, null, null, 0);
        }

        public void primitiveArguments(boolean booleanValue, byte byteValue, short shortValue,
                                       int intValue, long longValue, float floatValue,
                                       double doubleValue, char charValue)
                throws RemoteException {
            binder.transact(PRIMITIVE_ARGUMENTS_TRANSACTION, null, null, 0);
        }

        public int update(String callingPackage, String attributionTag, Uri uri,
                          ContentValues values, Bundle extras) throws RemoteException {
            binder.transact(API_30_UPDATE_TRANSACTION, null, null, 0);
            return 0;
        }
    }

    static final class InterceptedOperations {
        private InterceptedOperations() {
        }

        @InterceptTransaction
        public void referenceArguments(Object applicationThread, List<?> providers,
                                       Object callback, String[] names) {
        }

        @InterceptTransaction
        public void primitiveArguments(boolean booleanValue, byte byteValue, short shortValue,
                                       int intValue, long longValue, float floatValue,
                                       double doubleValue, char charValue) {
        }

        @InterceptTransaction
        public int update(String callingPackage, String attributionTag, Uri uri,
                          ContentValues values, Bundle extras) {
            return 0;
        }
    }
}
