package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentValues;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.ResultReceiver;
import android.os.ShellCallback;
import java.io.FileDescriptor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Objects;

public final class BinderTransactionCodeResolver {
    public final Object generatedProxy;
    public final RecordingBinder recordingBinder;

    public static class RecordingBinder implements IBinder {
        public int lastTransactionCode;

        @Override // android.os.IBinder
        public final void dump(FileDescriptor fileDescriptor, String[] arguments) {
        }

        @Override // android.os.IBinder
        public final void dumpAsync(FileDescriptor fileDescriptor, String[] arguments) {
        }

        @Override // android.os.IBinder
        public final String getInterfaceDescriptor() {
            return "";
        }

        @Override // android.os.IBinder
        public final boolean isBinderAlive() {
            return false;
        }

        @Override // android.os.IBinder
        public final void linkToDeath(IBinder.DeathRecipient recipient, int flags) {
        }

        @Override // android.os.IBinder
        public final boolean pingBinder() {
            return false;
        }

        @Override // android.os.IBinder
        public final IInterface queryLocalInterface(String descriptor) {
            return null;
        }

        @Override // android.os.IBinder
        public final boolean transact(int transactionCode, Parcel data, Parcel reply, int flags) {
            this.lastTransactionCode = transactionCode;
            return true;
        }

        @Override // android.os.IBinder
        public final boolean unlinkToDeath(IBinder.DeathRecipient recipient, int flags) {
            return false;
        }

        @Override
        public final void shellCommand(FileDescriptor input, FileDescriptor output,
                                       FileDescriptor error, String[] arguments,
                                       ShellCallback callback,
                                       ResultReceiver result) {
        }
    }

    public BinderTransactionCodeResolver(Class<?> stubClass)
            throws ReflectiveOperationException, SecurityException {
        Method asInterfaceMethod = stubClass.getDeclaredMethod("asInterface", IBinder.class);
        asInterfaceMethod.setAccessible(true);
        RecordingBinder binder = new RecordingBinder();
        this.recordingBinder = binder;
        this.generatedProxy = asInterfaceMethod.invoke(null, binder);
    }

    public static HashSet resolve(Class stubClass, Class facadeClass) {
        try {
            return new BinderTransactionCodeResolver((Class<?>) stubClass)
                    .resolveAnnotated(facadeClass, stubClass.getName());
        } catch (Throwable error) {
            error.printStackTrace();
            return new HashSet<>();
        }
    }

    public final HashSet resolveAnnotated(Class facadeClass, String interfaceName)
            throws IllegalAccessException, NoSuchMethodException, SecurityException,
            IllegalArgumentException, InvocationTargetException {
        HashSet<Integer> transactionCodes = new HashSet<>();
        Method[] declaredMethods = facadeClass.getDeclaredMethods();
        for (Method method : declaredMethods) {
            if (method.getAnnotation(InterceptTransaction.class) != null) {
                String methodName = method.getName();
                Class<?> returnType = method.getReturnType();
                Class<?>[] parameterTypes = method.getParameterTypes();
                int transactionCode;
                try {
                    Method proxyMethod = generatedProxy.getClass()
                            .getDeclaredMethod(methodName, parameterTypes);
                    if (Objects.equals(returnType, proxyMethod.getReturnType())) {
                        // Framework-generated Binder proxies are private or package-private
                        // implementation classes. Their interface methods are public, but Java
                        // reflection still rejects invocation through the non-public declaring
                        // class unless accessibility is enabled first.
                        proxyMethod.setAccessible(true);
                        recordingBinder.lastTransactionCode = -1;
                        ArrayList<Object> arguments = new ArrayList<>();
                        Class<?>[] proxyParameterTypes = proxyMethod.getParameterTypes();
                        for (Class<?> parameterType : proxyParameterTypes) {
                            Object argument;
                            if (parameterType == Boolean.TYPE) {
                                argument = Boolean.FALSE;
                            } else if (parameterType == Byte.TYPE) {
                                argument = Byte.valueOf((byte) 0);
                            } else if (parameterType == Short.TYPE) {
                                argument = Short.valueOf((short) 0);
                            } else if (parameterType == Integer.TYPE) {
                                argument = Integer.valueOf(0);
                            } else if (parameterType == Long.TYPE) {
                                argument = Long.valueOf(0L);
                            } else if (parameterType == Float.TYPE) {
                                argument = Float.valueOf(0.0f);
                            } else if (parameterType == Double.TYPE) {
                                argument = Double.valueOf(0.0d);
                            } else if (parameterType == Character.TYPE) {
                                argument = Character.valueOf((char) 0);
                            } else if (parameterType == Uri.class) {
                                argument = Uri.fromParts("example", "example", null);
                            } else if (parameterType == ContentValues.class) {
                                argument = new ContentValues();
                            } else if (parameterType == ArrayList.class) {
                                argument = new ArrayList<>();
                            } else if ("android.content.AttributionSource"
                                    .equals(parameterType.getName())) {
                                int romInitializationSentinel =
                                        RomUtils.INITIALIZATION_SENTINEL;
                                int sdkVersion = Build.VERSION.SDK_INT;
                                if ((sdkVersion >= 31
                                        || (sdkVersion == 30
                                                && Build.VERSION.PREVIEW_SDK_INT > 0))
                                        && parameterType == AttributionSource.class) {
                                    argument = new AttributionSource.Builder(0)
                                            .setPackageName("example")
                                            .setAttributionTag("example")
                                            .build();
                                } else {
                                    argument = null;
                                }
                            } else {
                                argument = null;
                            }
                            arguments.add(argument);
                        }
                        try {
                            proxyMethod.invoke(generatedProxy, arguments.toArray());
                        } catch (IllegalAccessException error) {
                            Logger.INSTANCE.warn(error, "export %s", proxyMethod);
                        } catch (InvocationTargetException error) {
                            Logger.INSTANCE.warn(error.getCause(), "export %s", proxyMethod);
                        }
                        transactionCode = recordingBinder.lastTransactionCode;
                    } else {
                        transactionCode = -1;
                    }
                } catch (NoSuchMethodException error) {
                    Logger.INSTANCE.warn(error, "export %s", methodName);
                    transactionCode = -1;
                }
                if (transactionCode != -1) {
                    transactionCodes.add(Integer.valueOf(transactionCode));
                    Logger.debug("transact code for %s#%s is %d", interfaceName,
                            method.getName(), Integer.valueOf(transactionCode));
                } else {
                    Logger.INSTANCE.warn("transact code for %s#%s not found",
                            interfaceName, method.getName());
                }
            }
        }
        return transactionCodes;
    }

    public BinderTransactionCodeResolver(ReflectiveContentProviderFactory proxyFactory) {
        RecordingBinder binder = new RecordingBinder();
        this.recordingBinder = binder;
        this.generatedProxy = PackageManagerAsInterfaceFactory.createContentProviderProxy(
                proxyFactory, binder);
    }
}
