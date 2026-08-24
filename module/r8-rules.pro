# Preserve the native/JNI ABI. These classes and methods are resolved by their
# exact binary names after main.dex is loaded into system processes.
-allowaccessmodification
-renamesourcefileattribute SourceFile

# Reproduce the release names of the relocated AndroidX Collection classes.
# Minification must be enabled for -applymapping to take effect. Freeze every
# unrelated program name while still allowing R8 to shrink and optimize it.
-applymapping r8-v29-collection.map
-keepnames,allowoptimization class !rikka.storageisolation.c$**,**
-keepclassmembernames,allowoptimization class !rikka.storageisolation.c,!rikka.storageisolation.c$**,!rikka.storageisolation.l0,** {
    *;
}

-keep class rikka.storageisolation.SystemProcess {
    public static void main(java.lang.String[]);
    public static boolean execTransact(int, long, long, int);
}
-keep class rikka.storageisolation.MediaProviderProcess {
    public static void main(java.lang.String[]);
}
-keep class rikka.storageisolation.DownloadProviderProcess {
    public static void main(java.lang.String[]);
}
-keep class rikka.storageisolation.ManagerApplicationProcess {
    public static void main(java.lang.String[]);
}

# h1 discovers Binder transaction codes from these runtime annotations and
# invokes the annotated methods by name.
-keepattributes RuntimeVisibleAnnotations,AnnotationDefault,Signature,InnerClasses,EnclosingMethod
-keep @interface rikka.storageisolation.g1
-keepclassmembers,allowoptimization class * {
    @rikka.storageisolation.g1 <methods>;
}

# The feature-id update overload is deliberately not annotated, but it is
# present in the original DEX. Preserve that Android 11 facade ABI even though
# closed-world analysis cannot see a Java caller.
-keepclassmembers,allowoptimization class rikka.storageisolation.q {
    public int update(java.lang.String, java.lang.String, android.net.Uri,
        android.content.ContentValues, android.os.Bundle);
}

# The framework invokes this facade through different hidden IContentProvider
# method unions on Android 6 through 13. R8's closed-world analysis cannot see
# those OS-version-dependent calls and would otherwise remove older overloads.
-keep,allowoptimization class rikka.storageisolation.n {
    public <init>(android.content.IContentProvider, rikka.storageisolation.h);
    public *** *(...);
}

# Android unmarshals these cross-process values from their binary class names
# and accesses CREATOR reflectively.
-keep class rikka.storageisolation.ModulePackageConfig {
    public static final android.os.Parcelable$Creator CREATOR;
}
-keep class rikka.parcelablelist.ParcelableListSlice {
    public static final android.os.Parcelable$Creator CREATOR;
}

# Consumer rules shipped by the exact AndroidX artifacts represented by the
# recovered Java sources. The original Android Gradle Plugin merged these into
# R8 automatically; this standalone Java build supplies the same rules here.
-keep,allowobfuscation @interface androidx.annotation.Keep
-keep @androidx.annotation.Keep class * { *; }
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <methods>;
}
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <fields>;
}
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <init>(...);
}

-keepattributes *Annotation*
-keepclassmembers enum androidx.lifecycle.Lifecycle$Event {
    <fields>;
}
-keep !interface * implements androidx.lifecycle.LifecycleObserver {
}
-keep class * implements androidx.lifecycle.GeneratedAdapter {
    <init>(...);
}
-keepclassmembers class ** {
    @androidx.lifecycle.OnLifecycleEvent *;
}

# VersionedParcelable was relocated to its recovered v29 binary name.
-keep class * implements rikka.storageisolation.k1
-keep public class android.support.**Parcelizer { *; }
-keep public class androidx.**Parcelizer { *; }
-keep public class androidx.versionedparcelable.ParcelImpl
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}

# This root was generated from the AndroidX Core AAR manifest by aapt in the
# original Android build. There is no manifest-merging phase in this Java-only
# build, so retain the equivalent root explicitly.
-keep class androidx.core.app.CoreComponentFactory {
    <init>();
}

# Classes emitted as compatibility/API outlines or generic bridges in v29.
# Keep only their recovered members so R8 can still remove Java constructors
# that were absent from the release DEX.
-keepnames class androidx.core.graphics.drawable.IconCompat$a
-keepclassmembers,allowoptimization class androidx.core.graphics.drawable.IconCompat$a {
    public static *** *(...);
}
-keep,allowoptimization interface rikka.storageisolation.f1$a
-keepnames class rikka.storageisolation.f
-keepclassmembers class rikka.storageisolation.f {
    public static final int a;
    static <clinit>();
}
-keepnames class rikka.storageisolation.i0$a
-keepclassmembers class rikka.storageisolation.i0$a {
    public static final int a;
}
-keepnames class rikka.storageisolation.e0
-keepclassmembers class rikka.storageisolation.e0 {
    public static *** *(...);
}
-keepnames class rikka.storageisolation.k0
-keepclassmembers class rikka.storageisolation.k0 {
    public static *** *(...);
}
-keepnames class rikka.storageisolation.t0
-keepclassmembers,allowoptimization class rikka.storageisolation.t0 {
    public static java.lang.reflect.Method a;
    public static android.os.Parcel a(long);
}

# Members used through optimized/relocated generated code. They are observable
# in the recovered DEX even when closed-world analysis can inline their callers.
-keepclassmembers,allowoptimization class rikka.storageisolation.j1 {
    public void u();
}
-keepclassmembers,allowoptimization class rikka.storageisolation.v0 {
    public static java.lang.Object a(rikka.storageisolation.p,
        rikka.storageisolation.h1$a);
}
-keepclassmembers class rikka.storageisolation.g {
    public static final int[] a;
}
-keepclassmembers class rikka.storageisolation.k {
    public android.net.Uri e;
}
-keepclassmembers class rikka.storageisolation.m {
    public android.os.Bundle d;
}
-keepclassmembers class rikka.storageisolation.u {
    public final int a;
}

# HiddenApiBypass treats these classes as mirrors of internal ART structures.
# Their fields, declaration order, and stub methods must not be removed,
# renamed, merged, or otherwise optimized.
-keep class org.lsposed.hiddenapibypass.a { *; }
-keepnames class rikka.storageisolation.f0
-keepclassmembers,allowoptimization class rikka.storageisolation.f0 {
    public static final sun.misc.Unsafe a;
    public static final long b;
    public static final long c;
    public static final long d;
    public static final long e;
    public static java.lang.Object a(java.lang.Class, java.lang.Object,
        java.lang.String, java.lang.Object[]);
    public static void b(java.lang.String[]);
}
-keep class rikka.storageisolation.x { *; }
-keep class rikka.storageisolation.y { *; }
-keep class rikka.storageisolation.z { *; }
-keep class rikka.storageisolation.a0 { *; }
-keep class rikka.storageisolation.b0 { *; }
-keep class rikka.storageisolation.c0 { *; }
-keep class rikka.storageisolation.d0 { *; }
