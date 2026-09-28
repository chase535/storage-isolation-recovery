# Preserve the native/JNI ABI. These classes and methods are resolved by their
# exact binary names after main.dex is loaded into system processes.
-allowaccessmodification
-renamesourcefileattribute SourceFile

# Reproduce all recovered v29 release names from readable semantic Java names.
# Minification remains enabled because -applymapping is the compiler-level
# bridge between maintainable source identifiers and the release DEX ABI.
-applymapping r8-v29-release.map

# Preserve exact one-character release members retained by canonical third-party
# or generated compatibility sources. Project-owned Java identifiers remain
# descriptive and are renamed only in the release output by the mapping file.
-keepclassmembernames,allowoptimization class ** {
    *** ?;
    *** ?(...);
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
-keep,allowobfuscation @interface rikka.storageisolation.InterceptTransaction
-keepclassmembers,allowobfuscation,allowoptimization class * {
    @rikka.storageisolation.InterceptTransaction <methods>;
}

# Preserve the recovered Android 11 stub descriptor. Its update method remains
# unannotated to retain the legacy DEX ABI; the additive
# ContentProviderApi30TransactionFacade supplies transaction discovery.
-keepclassmembers,allowoptimization class rikka.storageisolation.ContentProviderStubApi30 {
    public int update(java.lang.String, java.lang.String, android.net.Uri,
        android.content.ContentValues, android.os.Bundle);
}

# The framework invokes this facade through different hidden IContentProvider
# method unions on Android 11 through 13. R8's closed-world analysis cannot see
# those OS-version-dependent calls and would otherwise remove older overloads.
-keep,allowobfuscation,allowoptimization class rikka.storageisolation.ContentProviderFacade
-keepclassmembers,allowoptimization class rikka.storageisolation.ContentProviderFacade {
    public <init>(android.content.IContentProvider,
        rikka.storageisolation.ProviderOperationInterceptor);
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
-keep,allowobfuscation class * implements androidx.versionedparcelable.VersionedParcelable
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
-keepclassmembers,allowobfuscation class androidx.core.graphics.drawable.IconCompat$Api28Impl {
    public static *** *(...);
}
-keep,allowobfuscation,allowoptimization interface rikka.storageisolation.LazyServiceBinder$Factory
-keepclassmembers,allowobfuscation,allowoptimization class rikka.storageisolation.RomUtils {
    public static final int *;
    static <clinit>();
}
-keepclassmembers,allowobfuscation,allowoptimization class rikka.storageisolation.CoreService$Stub {
    public static final int *;
}
-keepclassmembers,allowobfuscation class rikka.storageisolation.MethodHandlesApiModelOutline {
    public static *** *(...);
}
-keepclassmembers,allowobfuscation class rikka.storageisolation.IconApiModelOutline {
    public static *** *(...);
}
-keepclassmembers,allowobfuscation,allowoptimization class rikka.storageisolation.NativeParcelCompat {
    public static java.lang.reflect.Method *;
    public static android.os.Parcel *(long);
}

# Members used through optimized/relocated generated code. They are observable
# in the recovered DEX even when closed-world analysis can inline their callers.
-keepclassmembers,allowobfuscation,allowoptimization class androidx.versionedparcelable.VersionedParcelParcel {
    public void closeField();
}
-keepclassmembers,allowobfuscation class rikka.parcelablelist.BaseParcelableListSlice$RetrieverBinder {
    rikka.parcelablelist.BaseParcelableListSlice this$0;
}
-keepclassmembers,allowobfuscation,allowoptimization class rikka.storageisolation.PackageManagerAsInterfaceFactory {
    public static java.lang.Object createContentProviderProxy(
        rikka.storageisolation.ReflectiveContentProviderFactory,
        rikka.storageisolation.BinderTransactionCodeResolver$RecordingBinder);
}
-keepclassmembers,allowobfuscation class rikka.storageisolation.InsertRequest {
    public android.net.Uri *;
}
-keepclassmembers,allowobfuscation class rikka.storageisolation.UpdateRequest {
    public android.os.Bundle *;
}
-keepclassmembers,allowobfuscation class rikka.storageisolation.DownloadInsertEventReporter {
    public final int *;
    public <init>(java.lang.String, java.lang.String, int);
}

# R8 argument propagation would otherwise delete unused attribution/extras
# parameters and remove the legacy QueryRequest constructor. Those constructor
# descriptors are part of the recovered v29 DEX ABI.
-keepclassmembers,allowobfuscation class rikka.storageisolation.*Request {
    <init>(...);
}

# HiddenApiBypass treats these classes as mirrors of internal ART structures.
# Their fields, declaration order, and stub methods must not be removed,
# renamed, merged, or otherwise optimized.
-keep,allowobfuscation class org.lsposed.hiddenapibypass.HiddenApiMethodHandleMirror { *; }
-keepclassmembers,allowobfuscation class org.lsposed.hiddenapibypass.HiddenApiBypass {
    public static final sun.misc.Unsafe *;
    public static final long *;
    public static java.lang.Object *(java.lang.Class, java.lang.Object,
        java.lang.String, java.lang.Object[]);
    public static void *(java.lang.String[]);
}
# Android 16-17 need layout-only core classes loaded from the running boot
# class path. Keep this exact additive compatibility ABI; all other new R8
# output remains forbidden by the v29 ABI verifier.
-keep,allowobfuscation class org.lsposed.hiddenapibypass.CoreRuntimeClassLoader {
    <init>();
    static java.lang.String getCoreRuntimePath();
    static java.lang.String firstBootClassPathEntry(java.lang.String);
    public java.lang.Class loadClass(java.lang.String);
}
-keepclassmembernames class org.lsposed.hiddenapibypass.CoreRuntimeClassLoader {
    public java.lang.Class loadClass(java.lang.String);
}
# Android 16-17 use the June 2026 upstream-main DEX layout scanner as the
# preferred ART field-layout source (scanner commit 890cc66, mmap follow-up
# 321161a). Together with the loader and three isolated adapters, these thirteen
# additive classes are audited by the mapping and DEX ABI gates.
-keep,allowobfuscation class org.lsposed.hiddenapibypass.DexFieldLayout
-keep,allowobfuscation class org.lsposed.hiddenapibypass.DexFieldLayout$*
-keep,allowobfuscation class org.lsposed.hiddenapibypass.RuntimeArtLayout { *; }
-keep,allowobfuscation class rikka.storageisolation.PackageManagerApi37 { *; }
-keep,allowobfuscation class rikka.storageisolation.ContentProviderApi30TransactionFacade { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiAccessibleObjectMirror { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiClassMirror { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiExecutableMirror { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiHandleInfo { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiInvokeStub { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiMethodHandleImpl { *; }
-keep,allowobfuscation class rikka.storageisolation.HiddenApiNeverCall { *; }

# ART layout mirrors are renamed at class level by the release mapping, while
# their reflected member names and declaration order remain exact.
-keepclassmembernames class org.lsposed.hiddenapibypass.HiddenApiMethodHandleMirror { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiAccessibleObjectMirror { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiClassMirror { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiExecutableMirror { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiHandleInfo { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiInvokeStub { *; }
-keepclassmembernames class rikka.storageisolation.HiddenApiMethodHandleImpl { *; }
