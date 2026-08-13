package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentValues;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.util.Log;
import java.io.FileDescriptor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Locale;
import java.util.Objects;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class h1 {
    public final Object a;
    public final a b;

    public static class a implements IBinder {
        public int a;

        @Override // android.os.IBinder
        public final void dump(FileDescriptor fileDescriptor, String[] strArr) {
        }

        @Override // android.os.IBinder
        public final void dumpAsync(FileDescriptor fileDescriptor, String[] strArr) {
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
        public final void linkToDeath(IBinder.DeathRecipient deathRecipient, int i) {
        }

        @Override // android.os.IBinder
        public final boolean pingBinder() {
            return false;
        }

        @Override // android.os.IBinder
        public final IInterface queryLocalInterface(String str) {
            return null;
        }

        @Override // android.os.IBinder
        public final boolean transact(int i, Parcel parcel, Parcel parcel2, int i2) {
            this.a = i;
            return true;
        }

        @Override // android.os.IBinder
        public final boolean unlinkToDeath(IBinder.DeathRecipient deathRecipient, int i) {
            return false;
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public h1(Class<?> cls) throws NoSuchMethodException, SecurityException {
        Method declaredMethod = cls.getDeclaredMethod("asInterface", IBinder.class);
        a aVar = new a();
        this.b = aVar;
        this.a = declaredMethod.invoke(null, aVar);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static HashSet a(Class cls, Class cls2) {
        try {
            return new h1((Class<?>) cls).b(cls2, cls.getName());
        } catch (Throwable th) {
            th.printStackTrace();
            return new HashSet();
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Type inference failed for: r5v18 */
    /* JADX WARN: Type inference failed for: r5v22 */
    /* JADX WARN: Type inference failed for: r5v9, types: [byte, char, int] */
    public final HashSet b(Class cls, String str) throws IllegalAccessException, NoSuchMethodException, SecurityException, IllegalArgumentException, InvocationTargetException {
        Method[] methodArr;
        boolean z;
        char c;
        int i;
        Method[] methodArr2;
        h1 h1Var = this;
        HashSet hashSet = new HashSet();
        Method[] declaredMethods = cls.getDeclaredMethods();
        int length = declaredMethods.length;
        boolean z2 = false;
        int i2 = 0;
        while (i2 < length) {
            Method method = declaredMethods[i2];
            if (method.getAnnotation(g1.class) != null) {
                String name = method.getName();
                Class<?> returnType = method.getReturnType();
                Class<?>[] parameterTypes = method.getParameterTypes();
                Object obj = h1Var.a;
                try {
                    Method declaredMethod = obj.getClass().getDeclaredMethod(name, parameterTypes);
                    if (Objects.equals(returnType, declaredMethod.getReturnType())) {
                        a aVar = h1Var.b;
                        aVar.a = -1;
                        ArrayList arrayList = new ArrayList();
                        Class<?>[] parameterTypes2 = declaredMethod.getParameterTypes();
                        int length2 = parameterTypes2.length;
                        int i3 = z2 ? 1 : 0;
                        ?? r5 = z2;
                        while (i3 < length2) {
                            Class<?> cls2 = parameterTypes2[i3];
                            if (cls2 == Integer.TYPE) {
                                arrayList.add(Integer.valueOf((int) r5));
                            } else if (cls2 == Long.TYPE) {
                                arrayList.add(0L);
                            } else if (cls2 == Float.TYPE) {
                                arrayList.add(Float.valueOf(0.0f));
                            } else if (cls2 == Double.TYPE) {
                                arrayList.add(Double.valueOf(0.0d));
                            } else if (cls2 == Character.TYPE) {
                                arrayList.add(Character.valueOf(r5));
                            } else if (cls2 == Byte.TYPE) {
                                arrayList.add(Byte.valueOf((byte) r5));
                            } else {
                                methodArr2 = declaredMethods;
                                if (cls2 == Uri.class) {
                                    arrayList.add(Uri.fromParts("example", "example", null));
                                } else if (cls2 == ContentValues.class) {
                                    arrayList.add(new ContentValues());
                                } else if (cls2 == ArrayList.class) {
                                    arrayList.add(new ArrayList());
                                } else {
                                    int i4 = f.a;
                                    int i5 = Build.VERSION.SDK_INT;
                                    if ((i5 >= 31 || (i5 == 30 && Build.VERSION.PREVIEW_SDK_INT > 0)) && cls2 == AttributionSource.class) {
                                        arrayList.add(new AttributionSource.Builder(0).setPackageName("example").setAttributionTag("example").build());
                                    } else {
                                        arrayList.add(null);
                                    }
                                }
                                i3++;
                                declaredMethods = methodArr2;
                                r5 = 0;
                            }
                            methodArr2 = declaredMethods;
                            i3++;
                            declaredMethods = methodArr2;
                            r5 = 0;
                        }
                        methodArr = declaredMethods;
                        try {
                            declaredMethod.invoke(obj, arrayList.toArray());
                        } catch (IllegalAccessException e) {
                            m0.b.d(e, "export %s", declaredMethod);
                        } catch (InvocationTargetException e2) {
                            m0.b.d(e2.getCause(), "export %s", declaredMethod);
                        }
                        i = aVar.a;
                        c = 0;
                    } else {
                        methodArr = declaredMethods;
                        c = z2 ? 1 : 0;
                        i = -1;
                    }
                } catch (NoSuchMethodException e3) {
                    methodArr = declaredMethods;
                    c = 0;
                    m0.b.d(e3, "export %s", name);
                    i = -1;
                }
                if (i != -1) {
                    hashSet.add(Integer.valueOf(i));
                    m0 m0Var = m0.b;
                    Object[] objArr = new Object[3];
                    objArr[c] = str;
                    objArr[1] = method.getName();
                    objArr[2] = Integer.valueOf(i);
                    m0Var.getClass();
                    Log.v(m0Var.a, String.format(Locale.ENGLISH, "transact code for %s#%s is %d", objArr));
                    z = false;
                } else {
                    z = false;
                    m0.b.c("transact code for %s#%s not found", str, method.getName());
                }
            } else {
                methodArr = declaredMethods;
                z = z2 ? 1 : 0;
            }
            i2++;
            h1Var = this;
            z2 = z;
            declaredMethods = methodArr;
        }
        return hashSet;
    }

    public h1(p pVar) {
        a aVar = new a();
        this.b = aVar;
        this.a = pVar.apply(aVar);
    }
}
