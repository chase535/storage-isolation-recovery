import java.io.File
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.StandardCopyOption
import java.security.MessageDigest
import java.util.Properties
import java.util.zip.ZipFile
import org.gradle.api.tasks.Sync
import org.gradle.api.tasks.bundling.Jar
import org.gradle.api.tasks.bundling.Zip

plugins {
    base
}

val androidBuildToolsVersion = providers.gradleProperty("androidBuildToolsVersion")
    .get()
val androidBuildToolsD8Sha256 = providers.gradleProperty("androidBuildToolsD8Sha256")
    .get()
val r8Version = providers.gradleProperty("r8Version")
    .get()
val androidCmakeVersion = providers.gradleProperty("androidCmakeVersion")
    .get()
val androidNdkVersion = providers.gradleProperty("androidNdkVersion")
    .get()
val androidCompileSdk = providers.gradleProperty("androidCompileSdk")
    .get()
val androidPlatformSdkPackage = providers.gradleProperty("androidPlatformSdkPackage")
    .get()
val androidPlatformRevision = providers.gradleProperty("androidPlatformRevision")
    .get()
val androidPlatformJarSha256 = providers.gradleProperty("androidPlatformJarSha256")
    .get()
val androidMinSdk = providers.gradleProperty("androidMinSdk")
    .get()
val androidSupportedApiMin = providers.gradleProperty("androidSupportedApiMin")
    .get()
val androidSupportedApiMax = providers.gradleProperty("androidSupportedApiMax")
    .get()
val androidPinnedCompileApi = providers.gradleProperty("androidPinnedCompileApi")
    .get()
val androidRuntimeContractApi = providers.gradleProperty("androidRuntimeContractApi")
    .get()
val androidApiVersion = providers.gradleProperty("androidApiVersion")
    .get()

val androidApiLibrary = configurations.detachedConfiguration(
    dependencies.create("org.robolectric:android-all:$androidApiVersion"),
).apply {
    isTransitive = false
}

val r8Compiler = configurations.detachedConfiguration(
    dependencies.create("com.android.tools:r8:$r8Version"),
).apply {
    isTransitive = false
}

val localProperties = Properties().apply {
    val source = rootProject.file("local.properties")
    if (source.isFile) {
        source.inputStream().use(::load)
    }
}

val androidSdkRoot = providers.provider {
    val configured = sequenceOf(
        System.getenv("ANDROID_SDK_ROOT"),
        System.getenv("ANDROID_HOME"),
        localProperties.getProperty("sdk.dir"),
    ).firstOrNull { !it.isNullOrBlank() }
    checkNotNull(configured) {
        "Android SDK not found. Set ANDROID_SDK_ROOT or sdk.dir in local.properties."
    }
    rootProject.file(configured)
}

val windows = System.getProperty("os.name").startsWith("Windows", ignoreCase = true)
val executableSuffix = if (windows) ".exe" else ""

val d8Jar = androidSdkRoot.map {
    it.resolve("build-tools/$androidBuildToolsVersion/lib/d8.jar")
}
val dexDumpExecutable = androidSdkRoot.map {
    it.resolve("build-tools/$androidBuildToolsVersion/dexdump$executableSuffix")
}
val javaExecutable = File(
    System.getProperty("java.home"),
    "bin/java$executableSuffix",
)
val androidPlatformJar = androidSdkRoot.map {
    it.resolve("platforms/android-$androidPlatformSdkPackage/android.jar")
}
val cmakeExecutable = androidSdkRoot.map {
    it.resolve("cmake/$androidCmakeVersion/bin/cmake$executableSuffix")
}
val ninjaExecutable = androidSdkRoot.map {
    it.resolve("cmake/$androidCmakeVersion/bin/ninja$executableSuffix")
}
val ndkDirectory = androidSdkRoot.map { it.resolve("ndk/$androidNdkVersion") }
val ndkToolchain = ndkDirectory.map { it.resolve("build/cmake/android.toolchain.cmake") }

fun revisionOf(sourceProperties: File): String {
    check(sourceProperties.isFile) { "missing Android SDK metadata: $sourceProperties" }
    return sourceProperties.useLines { lines ->
        lines.map(String::trim)
            .firstOrNull { it.startsWith("Pkg.Revision") }
            ?.substringAfter('=')
            ?.trim()
    } ?: error("Pkg.Revision missing from $sourceProperties")
}

val verifyAndroidToolchain = tasks.register("verifyAndroidToolchain") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify the pinned Android SDK, CMake, and NDK toolchain."
    dependsOn(":platform-stubs:verifyAndroidApiContracts")
    inputs.properties(
        mapOf(
            "buildTools" to androidBuildToolsVersion,
            "d8Sha256" to androidBuildToolsD8Sha256,
            "cmake" to androidCmakeVersion,
            "ndk" to androidNdkVersion,
            "compileSdk" to androidCompileSdk,
            "platformSdkPackage" to androidPlatformSdkPackage,
            "platformRevision" to androidPlatformRevision,
            "platformJarSha256" to androidPlatformJarSha256,
            "minSdk" to androidMinSdk,
            "supportedApiMin" to androidSupportedApiMin,
            "supportedApiMax" to androidSupportedApiMax,
            "pinnedCompileApi" to androidPinnedCompileApi,
            "runtimeContractApi" to androidRuntimeContractApi,
            "androidApi" to androidApiVersion,
        ),
    )
    doLast {
        check(androidCompileSdk.toInt() == androidPinnedCompileApi.toInt()) {
            "compileSdk must use pinned API $androidPinnedCompileApi; " +
                "API $androidRuntimeContractApi is the supported runtime ceiling"
        }
        check(androidSupportedApiMax.toInt() == androidRuntimeContractApi.toInt())
        check(androidRuntimeContractApi.toInt() == androidPinnedCompileApi.toInt())
        check(androidSupportedApiMin.toInt() <= androidPinnedCompileApi.toInt())
        check(androidMinSdk.toInt() == androidSupportedApiMin.toInt()) {
            "minSdk must equal the supported floor API $androidSupportedApiMin"
        }
        val sdk = androidSdkRoot.get()
        check(javaExecutable.isFile) { "missing Java launcher: $javaExecutable" }
        check(d8Jar.get().isFile) { "missing Build Tools D8 library: ${d8Jar.get()}" }
        check(dexDumpExecutable.get().isFile) {
            "missing dexdump: ${dexDumpExecutable.get()}"
        }
        check(androidPlatformJar.get().isFile) {
            "missing Android $androidCompileSdk platform: ${androidPlatformJar.get()}"
        }
        check(cmakeExecutable.get().isFile) { "missing CMake: ${cmakeExecutable.get()}" }
        check(ninjaExecutable.get().isFile) { "missing Ninja: ${ninjaExecutable.get()}" }
        check(ndkToolchain.get().isFile) { "missing NDK toolchain: ${ndkToolchain.get()}" }
        check(revisionOf(sdk.resolve("build-tools/$androidBuildToolsVersion/source.properties")) ==
            androidBuildToolsVersion) { "Android Build Tools revision mismatch" }
        check(sha256(d8Jar.get().readBytes()) == androidBuildToolsD8Sha256) {
            "Android Build Tools D8 library checksum mismatch"
        }
        val platformMetadata = sdk.resolve(
            "platforms/android-$androidPlatformSdkPackage/source.properties",
        )
        check(revisionOf(platformMetadata) == androidPlatformRevision) {
            "Android SDK Platform revision mismatch"
        }
        val platformProperties = Properties().apply {
            platformMetadata.inputStream().use(::load)
        }
        check(platformProperties.getProperty("AndroidVersion.ApiLevel")
            ?.substringBefore('.') == androidCompileSdk) {
            "Android SDK package $androidPlatformSdkPackage does not provide " +
                "compileSdk $androidCompileSdk"
        }
        check(sha256(androidPlatformJar.get().readBytes()) == androidPlatformJarSha256) {
            "Android SDK Platform JAR checksum mismatch"
        }
        check(revisionOf(sdk.resolve("cmake/$androidCmakeVersion/source.properties")) ==
            androidCmakeVersion) { "Android CMake revision mismatch" }
        check(revisionOf(ndkDirectory.get().resolve("source.properties")) == androidNdkVersion) {
            "Android NDK revision mismatch"
        }
    }
}

val injectJar = project(":inject").tasks.named<Jar>("jar").flatMap { it.archiveFile }
val stripMethodParametersTool = rootProject.layout.projectDirectory.file(
    "tools/classfile/StripMethodParameters.java",
)
val r8InputJar = layout.buildDirectory.file("intermediates/r8/inject.jar")
val r8Rules = layout.projectDirectory.file("r8-rules.pro")
val r8ReleaseMapping = layout.projectDirectory.file("r8-v29-release.map")
val dexOutputDirectory = layout.buildDirectory.dir("generated/dex")
val r8OutputDirectory = dexOutputDirectory.map { it.dir("r8") }
val generatedDex = dexOutputDirectory.map { it.file("main.dex") }
val generatedR8Mapping = dexOutputDirectory.map { it.file("r8-release.map") }
val dexAbiTool = rootProject.layout.projectDirectory.file("tools/dex-abi/DexAbi.java")
val dexAbiOracle = layout.projectDirectory.file("dex-abi-v29.abi")
val dexAbiCompatibilityAllowlist = layout.projectDirectory.file(
    "dex-abi-api37.allowlist",
)

val verifyR8SemanticMapping = tasks.register("verifyR8SemanticMapping") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify the v29 release-name mapping and exact API 36-37 additions."
    inputs.file(r8ReleaseMapping)
    inputs.file(dexAbiOracle)
    inputs.file(dexAbiCompatibilityAllowlist)
    inputs.property("expectedLegacyClassMappings", 112)
    inputs.property("expectedCompatibilityClassMappings", 13)
    doLast {
        val mappingPattern = Regex("^(\\S+) -> (\\S+):$")
        val classMappings = r8ReleaseMapping.asFile.readLines(StandardCharsets.UTF_8)
            .mapNotNull { line ->
                mappingPattern.matchEntire(line)?.destructured?.let { (source, target) ->
                    source to target
                }
            }
        val compatibilityClassMappings = mapOf(
            "org.lsposed.hiddenapibypass.CoreRuntimeClassLoader" to
                "rikka.storageisolation.a2",
            "org.lsposed.hiddenapibypass.DexFieldLayout" to
                "rikka.storageisolation.a3",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$ZipReader" to
                "rikka.storageisolation.a3\$a",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$DexReader" to
                "rikka.storageisolation.a3\$b",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$DexClass" to
                "rikka.storageisolation.a3\$c",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$DexField" to
                "rikka.storageisolation.a3\$d",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$Layout" to
                "rikka.storageisolation.a3\$e",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$FieldGap" to
                "rikka.storageisolation.a3\$f",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$LinkState" to
                "rikka.storageisolation.a3\$g",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$Position" to
                "rikka.storageisolation.a3\$h",
            "org.lsposed.hiddenapibypass.RuntimeArtLayout" to
                "rikka.storageisolation.a4",
            "rikka.storageisolation.PackageManagerApi37" to
                "rikka.storageisolation.a5",
            "rikka.storageisolation.ContentProviderApi30TransactionFacade" to
                "rikka.storageisolation.a6",
        )
        val expectedClassMappingCount = 112 + compatibilityClassMappings.size
        check(classMappings.size == expectedClassMappingCount) {
            "expected 112 v29 class mappings plus ${compatibilityClassMappings.size} " +
                "API 36-37 compatibility mapping, found ${classMappings.size}"
        }
        check(classMappings.map(Pair<String, String>::first).toSet().size == classMappings.size) {
            "duplicate semantic source class in ${r8ReleaseMapping.asFile}"
        }
        check(classMappings.map(Pair<String, String>::second).toSet().size == classMappings.size) {
            "duplicate v29 release class in ${r8ReleaseMapping.asFile}"
        }

        val oracleClassPattern = Regex("^class \\\"L([^;]+);")
        val oracleClasses = dexAbiOracle.asFile.readLines(StandardCharsets.UTF_8)
            .mapNotNull { line ->
                oracleClassPattern.find(line)?.groupValues?.get(1)?.replace('/', '.')
            }
            .toSet()
        val mappedReleaseClasses = classMappings.map(Pair<String, String>::second).toSet()
        val expectedReleaseClasses = oracleClasses + compatibilityClassMappings.values
        check(mappedReleaseClasses == expectedReleaseClasses) {
            val missing = expectedReleaseClasses - mappedReleaseClasses
            val unexpected = mappedReleaseClasses - expectedReleaseClasses
            "R8 release mapping differs from the v29 ABI plus its exact compatibility " +
                "allowlist; " +
                "missing=$missing, unexpected=$unexpected"
        }

        val abiAllowlistEntries = dexAbiCompatibilityAllowlist.asFile
            .readLines(StandardCharsets.UTF_8)
            .map(String::trim)
            .filter { it.isNotEmpty() && !it.startsWith('#') }
        val allowedClassDescriptors = abiAllowlistEntries
            .filter { it.startsWith("class ") }
            .map { it.removePrefix("class ") }
            .toSet()
        val expectedCompatibilityDescriptors = compatibilityClassMappings.values
            .map { "L${it.replace('.', '/')};" }
            .toSet()
        check(allowedClassDescriptors == expectedCompatibilityDescriptors) {
            "DEX ABI class allowlist differs from the exact R8 compatibility mappings"
        }
        check(abiAllowlistEntries.none { it.startsWith("field ") }) {
            "compatibility state must remain inside additive classes, not legacy fields"
        }

        val mappingsBySource = classMappings.toMap()
        val requiredMappings = mapOf(
            "rikka.storageisolation.ActivityManagerInterceptor" to
                "rikka.storageisolation.a",
            "rikka.storageisolation.ConfigServiceClient" to
                "rikka.storageisolation.d1",
            "androidx.collection.ArrayMap" to "rikka.storageisolation.c",
            "androidx.versionedparcelable.VersionedParcel" to
                "rikka.storageisolation.i1",
            "org.lsposed.hiddenapibypass.HiddenApiBypass" to
                "rikka.storageisolation.f0",
            "rikka.storageisolation.ServiceManagerHook" to
                "rikka.storageisolation.u0",
        ) + compatibilityClassMappings
        requiredMappings.forEach { (source, target) ->
            check(mappingsBySource[source] == target) {
                "missing required R8 mapping: $source -> $target"
            }
        }

        val mappingText = r8ReleaseMapping.asFile.readText(StandardCharsets.UTF_8)
        val requiredMemberMappings = listOf(
            "int firstStaticField -> s",
            "int secondStaticField -> t",
            "int[] EMPTY_INTS -> a",
            "java.lang.Object[] EMPTY_OBJECTS -> b",
            "void install() -> install",
            "int indexOfNull() -> f",
            "int indexOfValue(java.lang.Object) -> e",
            "java.lang.String getCoreRuntimePath() -> a",
            "java.lang.String firstBootClassPathEntry(java.lang.String) -> b",
            "java.lang.Class loadClass(java.lang.String) -> loadClass",
        )
        requiredMemberMappings.forEach { memberMapping ->
            check(memberMapping in mappingText) {
                "missing required R8 member mapping: $memberMapping"
            }
        }
    }
}

val verifyR8Compiler = tasks.register("verifyR8Compiler") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Resolve and identify the checksum-pinned original R8 compiler."
    inputs.files(r8Compiler)
    inputs.property("r8Version", r8Version)
    doLast {
        val versionOutput = providers.exec {
            commandLine(
                javaExecutable,
                "-cp", r8Compiler.singleFile,
                "com.android.tools.r8.R8",
                "--version",
            )
        }.standardOutput.asText.get().trim()
        check(versionOutput.startsWith("R8 $r8Version ")) {
            "unexpected R8 compiler: $versionOutput"
        }
    }
}

val prepareR8Input = tasks.register<Exec>("prepareR8Input") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Remove optional JDK MethodParameters metadata for the original R8 4.0.52 parser."
    dependsOn(":inject:jar")
    inputs.file(injectJar)
    inputs.file(stripMethodParametersTool)
    outputs.file(r8InputJar)
    doFirst {
        r8InputJar.get().asFile.parentFile.mkdirs()
        commandLine(
            javaExecutable,
            stripMethodParametersTool.asFile.absolutePath,
            injectJar.get().asFile.absolutePath,
            r8InputJar.get().asFile.absolutePath,
        )
    }
}

val buildDex = tasks.register<Exec>("buildDex") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Shrink and optimize the Java injection runtime into a release main.dex with R8."
    dependsOn(
        verifyAndroidToolchain,
        verifyR8Compiler,
        verifyR8SemanticMapping,
        prepareR8Input,
    )
    inputs.files(
        r8InputJar,
        r8Compiler,
        r8Rules,
        r8ReleaseMapping,
        androidPlatformJar,
        androidApiLibrary,
    )
    inputs.property("buildToolsVersion", androidBuildToolsVersion)
    inputs.property("r8Version", r8Version)
    inputs.property("androidApiVersion", androidApiVersion)
    inputs.property("minSdk", androidMinSdk)
    outputs.file(generatedDex)
    outputs.file(generatedR8Mapping)
    doFirst {
        delete(dexOutputDirectory)
        r8OutputDirectory.get().asFile.mkdirs()
        commandLine(
            javaExecutable,
            "-Dcom.android.tools.r8.disableApiModeling=true",
            "-cp", r8Compiler.singleFile,
            "com.android.tools.r8.R8",
            "--pg-compat",
            "--release",
            "--no-data-resources",
            "--pg-conf", r8Rules.asFile,
            "--pg-map-output", generatedR8Mapping.get().asFile,
            "--min-api", androidMinSdk,
            "--lib", androidPlatformJar.get(),
            "--lib", androidApiLibrary.singleFile,
            "--output", r8OutputDirectory.get().asFile,
            r8InputJar.get().asFile,
        )
    }
    doLast {
        val dexFiles = r8OutputDirectory.get().asFile.listFiles { file ->
            file.isFile && Regex("classes(\\d*)?\\.dex").matches(file.name)
        }?.sortedBy(File::getName).orEmpty()
        check(dexFiles.size == 1) {
            "the injection runtime must fit in one DEX; R8 produced ${dexFiles.map(File::getName)}"
        }
        Files.move(
            dexFiles.single().toPath(),
            generatedDex.get().asFile.toPath(),
            StandardCopyOption.REPLACE_EXISTING,
        )
        delete(r8OutputDirectory)
    }
}

val verifyR8AppliedMapping = tasks.register("verifyR8AppliedMapping") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify that R8 applied the recovered v29 class and member names."
    dependsOn(buildDex)
    inputs.file(generatedR8Mapping)
    doLast {
        val actualMapping = generatedR8Mapping.get().asFile.readText(StandardCharsets.UTF_8)
        val requiredFragments = listOf(
            "rikka.storageisolation.RuntimeState -> rikka.storageisolation.g:",
            "rikka.storageisolation.HiddenApiNeverCall -> rikka.storageisolation.d0:",
            "int firstStaticField -> s",
            "int secondStaticField -> t",
            "rikka.storageisolation.ProviderOperationInterceptor -> rikka.storageisolation.h:",
            "void onBulkInsert(rikka.storageisolation.BulkInsertRequest) -> a",
            "void onDelete(rikka.storageisolation.DeleteRequest) -> e",
            "rikka.storageisolation.PackageManagerAsInterfaceFactory -> rikka.storageisolation.v0:",
            "createContentProviderProxy(rikka.storageisolation.ReflectiveContentProviderFactory,rikka.storageisolation.BinderTransactionCodeResolver\$RecordingBinder)",
            "rikka.storageisolation.ServiceManagerHook -> rikka.storageisolation.u0:",
            "org.lsposed.hiddenapibypass.CoreRuntimeClassLoader -> rikka.storageisolation.a2:",
            "org.lsposed.hiddenapibypass.DexFieldLayout -> rikka.storageisolation.a3:",
            "org.lsposed.hiddenapibypass.DexFieldLayout\$Position -> rikka.storageisolation.a3\$h:",
            "org.lsposed.hiddenapibypass.RuntimeArtLayout -> rikka.storageisolation.a4:",
            "rikka.storageisolation.PackageManagerApi37 -> rikka.storageisolation.a5:",
            "rikka.storageisolation.ContentProviderApi30TransactionFacade -> rikka.storageisolation.a6:",
            "java.lang.String getCoreRuntimePath() -> a",
            "java.lang.String firstBootClassPathEntry(java.lang.String) -> b",
        )
        requiredFragments.forEach { fragment ->
            check(fragment in actualMapping) {
                "R8 output mapping is missing required fragment: $fragment"
            }
        }
        check("androidx.collection.ContainerHelpers ->" !in actualMapping) {
            "ContainerHelpers survived R8 instead of being inlined into its semantic consumers"
        }
    }
}

val verifyDexAbi = tasks.register("verifyDexAbi") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Audit the generated DEX against v29 plus exact API 36-37 additions."
    dependsOn(buildDex, verifyR8AppliedMapping)
    inputs.file(generatedDex)
    inputs.file(dexAbiTool)
    inputs.file(dexAbiOracle)
    inputs.file(dexAbiCompatibilityAllowlist)
    doLast {
        val dex = generatedDex.get().asFile
        providers.exec {
            commandLine(
                dexDumpExecutable.get().absolutePath,
                "-c",
                dex.absolutePath,
            )
        }.result.get().assertNormalExitValue()
        providers.exec {
            commandLine(
                javaExecutable.absolutePath,
                "--source", "11",
                dexAbiTool.asFile.absolutePath,
                "verify-compatible",
                dexAbiOracle.asFile.absolutePath,
                dexAbiCompatibilityAllowlist.asFile.absolutePath,
                dex.absolutePath,
            )
        }.result.get().assertNormalExitValue()
    }
}

data class AndroidAbi(
    val name: String,
    val taskSuffix: String,
    val elfClass: Int,
    val elfMachine: Int,
)

val androidAbis = listOf(
    AndroidAbi("armeabi-v7a", "Arm", 1, 40),
    AndroidAbi("arm64-v8a", "Arm64", 2, 183),
    AndroidAbi("x86", "X86", 1, 3),
    AndroidAbi("x86_64", "X8664", 2, 62),
)
val androidNativeRoot = layout.buildDirectory.dir("generated/native")
val nativeSourceDirectory = rootProject.layout.projectDirectory.dir("native")
val nativeBuildTasks = mutableMapOf<String, TaskProvider<Exec>>()

androidAbis.forEach { abi ->
    val outputDirectory = androidNativeRoot.map { it.dir(abi.name) }
    val configure = tasks.register<Exec>("configureAndroidNative${abi.taskSuffix}") {
        group = LifecycleBasePlugin.BUILD_GROUP
        description = "Configure Android native sources for ${abi.name}."
        dependsOn(verifyAndroidToolchain)
        inputs.dir(nativeSourceDirectory)
        inputs.properties(
            mapOf(
                "abi" to abi.name,
                "cmake" to androidCmakeVersion,
                "ndk" to androidNdkVersion,
                "minSdk" to androidMinSdk,
            ),
        )
        outputs.file(outputDirectory.map { it.file("CMakeCache.txt") })
        doFirst {
            outputDirectory.get().asFile.mkdirs()
            commandLine(
                cmakeExecutable.get(),
                "-S", nativeSourceDirectory.asFile,
                "-B", outputDirectory.get().asFile,
                "-GNinja",
                "-DCMAKE_MAKE_PROGRAM=${ninjaExecutable.get()}",
                "-DCMAKE_TOOLCHAIN_FILE=${ndkToolchain.get()}",
                "-DCMAKE_BUILD_TYPE=Release",
                "-DBUILD_TESTING=OFF",
                "-DANDROID_ABI=${abi.name}",
                "-DANDROID_PLATFORM=android-$androidMinSdk",
                "-DANDROID_STL=c++_static",
            )
        }
    }
    val build = tasks.register<Exec>("buildAndroidNative${abi.taskSuffix}") {
        group = LifecycleBasePlugin.BUILD_GROUP
        description = "Build Android native payloads for ${abi.name}."
        dependsOn(configure)
        inputs.dir(nativeSourceDirectory)
        inputs.file(outputDirectory.map { it.file("CMakeCache.txt") })
        outputs.files(
            outputDirectory.map { it.file("libstarter.so") },
            outputDirectory.map { it.file("libstorage-isolation.so") },
        )
        doFirst {
            commandLine(
                cmakeExecutable.get(),
                "--build", outputDirectory.get().asFile,
                "--target", "starter", "storage-isolation",
                "--parallel", "2",
            )
        }
    }
    nativeBuildTasks[abi.name] = build
}

fun sha256(bytes: ByteArray): String = MessageDigest.getInstance("SHA-256")
    .digest(bytes)
    .joinToString("") { "%02x".format(it) }

fun littleEndianUInt16(bytes: ByteArray, offset: Int): Int =
    (bytes[offset].toInt() and 0xff) or ((bytes[offset + 1].toInt() and 0xff) shl 8)

fun littleEndianUnsigned(bytes: ByteArray, offset: Int, width: Int): Long {
    check(width in 1..8 && offset >= 0 && offset + width <= bytes.size) {
        "invalid little-endian field offset=$offset width=$width size=${bytes.size}"
    }
    var value = 0L
    repeat(width) { index ->
        value = value or ((bytes[offset + index].toLong() and 0xff) shl (index * 8))
    }
    return value
}

fun elfLoadAlignments(bytes: ByteArray): List<Long> {
    val elfClass = bytes[4].toInt()
    val programHeaderOffset = when (elfClass) {
        1 -> littleEndianUnsigned(bytes, 28, 4)
        2 -> littleEndianUnsigned(bytes, 32, 8)
        else -> error("unsupported ELF class: $elfClass")
    }
    val entrySizeOffset = if (elfClass == 1) 42 else 54
    val entryCountOffset = if (elfClass == 1) 44 else 56
    val entrySize = littleEndianUInt16(bytes, entrySizeOffset)
    val entryCount = littleEndianUInt16(bytes, entryCountOffset)
    val alignmentOffset = if (elfClass == 1) 28 else 48
    val alignmentWidth = if (elfClass == 1) 4 else 8
    check(entrySize >= alignmentOffset + alignmentWidth) {
        "ELF program-header entry is too small: $entrySize"
    }
    return (0 until entryCount).mapNotNull { index ->
        val entryOffset = programHeaderOffset + index.toLong() * entrySize
        check(entryOffset in 0..Int.MAX_VALUE.toLong()) {
            "ELF program-header offset overflow"
        }
        val offset = entryOffset.toInt()
        val type = littleEndianUnsigned(bytes, offset, 4)
        if (type == 1L) {
            littleEndianUnsigned(bytes, offset + alignmentOffset, alignmentWidth)
        } else {
            null
        }
    }
}

fun hasNonZeroElfEntry(bytes: ByteArray): Boolean {
    val width = if (bytes[4].toInt() == 1) 4 else 8
    return bytes.copyOfRange(24, 24 + width).any { it.toInt() != 0 }
}

val verifyGeneratedPayloads = tasks.register("verifyGeneratedPayloads") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify that DEX and all ELF payloads were built from source."
    dependsOn(verifyDexAbi, nativeBuildTasks.values)
    inputs.file(generatedDex)
    inputs.property("required64BitLoadAlignment", 0x4000)
    androidAbis.forEach { abi ->
        val output = androidNativeRoot.map { it.dir(abi.name) }
        inputs.files(
            output.map { it.file("libstarter.so") },
            output.map { it.file("libstorage-isolation.so") },
        )
    }
    doLast {
        check(!layout.projectDirectory.dir("src/main/prebuilt").asFile.exists()) {
            "checked-in prebuilt payloads are forbidden; build DEX and ELF files from source"
        }
        val dex = generatedDex.get().asFile.readBytes()
        check(dex.size > 112 && dex.copyOfRange(0, 4).contentEquals("dex\n".toByteArray())) {
            "R8 did not produce a valid release main.dex"
        }
        val dexStrings = String(dex, StandardCharsets.ISO_8859_1)
        listOf(
            "Lrikka/storageisolation/SystemProcess;",
            "Lrikka/storageisolation/MediaProviderProcess;",
            "Lrikka/storageisolation/DownloadProviderProcess;",
            "Lrikka/storageisolation/ManagerApplicationProcess;",
        ).forEach { descriptor ->
            check(descriptor in dexStrings) { "missing Java entry point in main.dex: $descriptor" }
        }

        val dexDump = providers.exec {
            commandLine(
                dexDumpExecutable.get().absolutePath,
                "-d",
                generatedDex.get().asFile.absolutePath,
            )
        }.standardOutput.asText.get()
        val runtimeLoaderDescriptor = "Lrikka/storageisolation/a2;"
        val runtimeLoaderHeader = "Class descriptor  : '$runtimeLoaderDescriptor'"
        val runtimeLoaderStart = dexDump.indexOf(runtimeLoaderHeader)
        check(runtimeLoaderStart >= 0) {
            "missing Android 16-17 core runtime class loader in release DEX"
        }
        val runtimeLoaderEnd = dexDump.indexOf(
            "Class descriptor  :",
            runtimeLoaderStart + runtimeLoaderHeader.length,
        ).let { if (it < 0) dexDump.length else it }
        check(Regex(
            "name\\s+: 'loadClass'\\s+type\\s+: " +
                "'\\(Ljava/lang/String;\\)Ljava/lang/Class;'",
        ).containsMatchIn(dexDump.substring(runtimeLoaderStart, runtimeLoaderEnd))) {
            "R8 renamed or removed CoreRuntimeClassLoader.loadClass(String)"
        }
        val facadeDescriptor = "Lrikka/storageisolation/n;"
        val facadeHeader = "Class descriptor  : '$facadeDescriptor'"
        val facadeStart = dexDump.indexOf(facadeHeader)
        check(facadeStart >= 0) { "missing provider facade in release DEX" }
        val facadeEnd = dexDump.indexOf(
            "Class descriptor  :",
            facadeStart + facadeHeader.length,
        ).let { if (it < 0) dexDump.length else it }
        val facadeMethods = Regex(
            "name\\s+: '([^']+)'\\s+type\\s+: '([^']+)'",
        ).findAll(dexDump.substring(facadeStart, facadeEnd))
            .map { it.groupValues[1] to it.groupValues[2] }
            .toSet()
        val requiredFacadeMethods = setOf(
            "bulkInsert" to "(Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I",
            "bulkInsert" to "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I",
            "bulkInsert" to "(Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I",
            "delete" to "(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
            "delete" to "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)I",
            "delete" to "(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I",
            "insert" to "(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;",
            "insert" to "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
            "insert" to "(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
            "query" to "(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;",
            "query" to "(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;",
            "query" to "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;",
            "query" to "(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;",
            "update" to "(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
            "update" to "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I",
            "update" to "(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I",
        )
        val missingFacadeMethods = requiredFacadeMethods - facadeMethods
        check(missingFacadeMethods.isEmpty()) {
            "R8 removed provider facade ABI methods: $missingFacadeMethods"
        }
        androidAbis.forEach { abi ->
            val directory = androidNativeRoot.get().dir(abi.name).asFile
            listOf("libstarter.so", "libstorage-isolation.so").forEach { name ->
                val file = directory.resolve(name)
                check(file.isFile && file.length() > 0) { "missing ${abi.name}/$name" }
                val elf = file.readBytes()
                check(elf.size > 64 && elf[0] == 0x7f.toByte() &&
                    elf.copyOfRange(1, 4).contentEquals("ELF".toByteArray())) {
                    "invalid ELF payload: ${abi.name}/$name"
                }
                check(elf[4].toInt() == abi.elfClass) {
                    "wrong ELF class for ${abi.name}/$name"
                }
                check(elf[5].toInt() == 1 && littleEndianUInt16(elf, 16) == 3 &&
                    littleEndianUInt16(elf, 18) == abi.elfMachine) {
                    "wrong ELF target for ${abi.name}/$name"
                }
                if (abi.elfClass == 2) {
                    val loadAlignments = elfLoadAlignments(elf)
                    check(loadAlignments.isNotEmpty() &&
                        loadAlignments.all { it >= 0x4000 }) {
                        "${abi.name}/$name is not compatible with 16 KiB page-size " +
                            "devices: PT_LOAD alignments=$loadAlignments"
                    }
                }
                val elfStrings = String(elf, StandardCharsets.ISO_8859_1)
                check("libc++_shared.so" !in elfStrings) {
                    "${abi.name}/$name unexpectedly requires libc++_shared.so"
                }
                if (name == "libstarter.so") {
                    check(hasNonZeroElfEntry(elf)) {
                        "${abi.name}/libstarter.so is not an executable PIE"
                    }
                    listOf(
                        "StorageRedirectStarter",
                        "KernelSU not found, should be Magisk!",
                        "zygisksu",
                    ).forEach { leakedString ->
                        check(leakedString !in elfStrings) {
                            "${abi.name}/$name leaks release marker: $leakedString"
                        }
                    }
                } else {
                    listOf("zygisk_module_entry", "zygisk_companion_entry").forEach { symbol ->
                        check(symbol in elfStrings) {
                            "${abi.name}/$name does not export $symbol"
                        }
                    }
                    listOf(
                        "sui.dex",
                        "StorageRedirectInject",
                        "libstorage-isolation.so",
                        "StorageIsolationModule",
                    ).forEach { leakedString ->
                        check(leakedString !in elfStrings) {
                            "${abi.name}/$name leaks release marker: $leakedString"
                        }
                    }
                }
            }
        }
    }
}

val payloads = listOf(
    "META-INF/com/google/android/update-binary",
    "META-INF/com/google/android/updater-script",
    "customize.sh",
    "lib/arm64-v8a/libstarter.so",
    "lib/arm64-v8a/libstorage-isolation.so",
    "lib/armeabi-v7a/libstarter.so",
    "lib/armeabi-v7a/libstorage-isolation.so",
    "lib/x86/libstarter.so",
    "lib/x86/libstorage-isolation.so",
    "lib/x86_64/libstarter.so",
    "lib/x86_64/libstorage-isolation.so",
    "main.dex",
    "module.prop",
    "post-fs-data.sh",
    "uninstall.sh",
    "util_functions.sh",
    "verify.sh",
)

val generatedModuleDirectory = layout.buildDirectory.dir("generated/module")

val prepareModule = tasks.register<Sync>("prepareModule") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Stage the source-built Magisk module and generate checksum sidecars."
    dependsOn(verifyGeneratedPayloads)
    from(layout.projectDirectory.dir("src/main/template"))
    from(generatedDex)
    androidAbis.forEach { abi ->
        val nativeOutput = androidNativeRoot.map { it.dir(abi.name) }
        from(nativeOutput.map { it.file("libstarter.so") }) {
            into("lib/${abi.name}")
        }
        from(nativeOutput.map { it.file("libstorage-isolation.so") }) {
            into("lib/${abi.name}")
        }
    }
    exclude("**/*.sha256sum")
    into(generatedModuleDirectory)
    doLast {
        val output = generatedModuleDirectory.get().asFile
        val moduleProperties = Properties().apply {
            output.resolve("module.prop").inputStream().use(::load)
        }
        check(moduleProperties.getProperty("id") == "zygisk-storage-isolation") {
            "unexpected module id in module.prop"
        }
        check(moduleProperties.getProperty("version") == "v${rootProject.version}") {
            "module.prop version does not match Gradle project version"
        }
        payloads.forEach { path ->
            val payload = output.resolve(path)
            check(payload.isFile) { "missing module payload: $path" }
            val sidecar = output.resolve("$path.sha256sum")
            sidecar.parentFile.mkdirs()
            sidecar.writeText(sha256(payload.readBytes()), Charsets.US_ASCII)
        }
    }
}

val archiveName = "storage-isolation-zygisk-v${rootProject.version}.zip"
val moduleZip = tasks.register<Zip>("moduleZip") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Build the deterministic Magisk module ZIP."
    dependsOn(prepareModule)
    from(generatedModuleDirectory)
    destinationDirectory = layout.buildDirectory.dir("distributions")
    archiveFileName = archiveName
    isPreserveFileTimestamps = false
    isReproducibleFileOrder = true
}

val verifyModuleZip = tasks.register("verifyModuleZip") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify module layout and all generated checksum sidecars."
    dependsOn(moduleZip)
    inputs.file(moduleZip.flatMap { it.archiveFile })
    doLast {
        ZipFile(moduleZip.get().archiveFile.get().asFile).use { zip ->
            val files = zip.entries().asSequence()
                .filterNot { it.isDirectory }
                .map { it.name }
                .toSet()
            val expectedFiles = payloads.toSet() + payloads.map { "$it.sha256sum" }.toSet()
            check(files == expectedFiles) {
                "unexpected module layout; missing=${expectedFiles - files}, extra=${files - expectedFiles}"
            }
            payloads.forEach { path ->
                val actual = zip.getInputStream(zip.getEntry(path)).use { sha256(it.readBytes()) }
                val sidecar = zip.getInputStream(zip.getEntry("$path.sha256sum"))
                    .bufferedReader(Charsets.US_ASCII)
                    .use { it.readText().trim() }
                check(actual == sidecar) { "invalid checksum sidecar for $path" }
            }
        }
    }
}

val checksumFile = layout.buildDirectory.file("distributions/$archiveName.sha256")
val moduleChecksum = tasks.register("moduleChecksum") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Write a portable SHA-256 file for the module ZIP."
    dependsOn(verifyModuleZip)
    inputs.file(moduleZip.flatMap { it.archiveFile })
    outputs.file(checksumFile)
    doLast {
        val archive = moduleZip.get().archiveFile.get().asFile
        checksumFile.get().asFile.writeText(
            "${sha256(archive.readBytes())}  ${archive.name}\n",
            Charsets.US_ASCII,
        )
    }
}

tasks.named("check") {
    dependsOn(verifyModuleZip)
}

tasks.named("assemble") {
    dependsOn(moduleChecksum)
}
