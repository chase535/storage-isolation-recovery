# Preserve the native/JNI ABI. These classes and methods are resolved by their
# exact binary names after main.dex is loaded into system processes.
-keep class rikka.storageisolation.SystemProcess {
    public static void main(java.lang.String[]);
    public static boolean execTransact(int, long, long, int);
}
-keep class rikka.storageisolation.MediaProviderProcess {
    public static void main(java.lang.String[]);
    public static int onFuseInsert(java.lang.String, int, int);
    public static int onFuseOpenLegacy(java.lang.String, int, int);
    public static java.lang.Object onFuseOpen(java.lang.String, java.lang.String, int, int, int, boolean, boolean, boolean, java.lang.Object);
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

# HiddenApiBypass treats these classes as mirrors of internal ART structures.
# Their fields, declaration order, and stub methods must not be removed,
# renamed, merged, or otherwise optimized.
-keep class org.lsposed.hiddenapibypass.a { *; }
-keep class rikka.storageisolation.f0 { *; }
-keep class rikka.storageisolation.x { *; }
-keep class rikka.storageisolation.y { *; }
-keep class rikka.storageisolation.z { *; }
-keep class rikka.storageisolation.a0 { *; }
-keep class rikka.storageisolation.b0 { *; }
-keep class rikka.storageisolation.c0 { *; }
-keep class rikka.storageisolation.d0 { *; }

# Release payloads keep actionable warnings and errors, while routine status
# and verbose diagnostics are compiled out.
-assumenosideeffects class android.util.Log {
    public static int v(...);
    public static int d(...);
    public static int i(...);
}
