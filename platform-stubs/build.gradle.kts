import java.io.File
import java.util.Properties
import java.util.zip.ZipFile

plugins {
    `java-library`
}

val androidApiVersion = providers.gradleProperty("androidApiVersion").get()
val androidCompileSdk = providers.gradleProperty("androidCompileSdk").get().toInt()
val androidPlatformSdkPackage = providers.gradleProperty("androidPlatformSdkPackage").get()
val androidSupportedApiMin = providers.gradleProperty("androidSupportedApiMin").get().toInt()
val androidSupportedApiMax = providers.gradleProperty("androidSupportedApiMax").get().toInt()
val androidPinnedCompileApi = providers.gradleProperty("androidPinnedCompileApi").get().toInt()
val androidRuntimeContractApi = providers.gradleProperty("androidRuntimeContractApi")
    .get().toInt()
val apiContracts = layout.projectDirectory.file("android-api-contracts.properties")

dependencies {
    compileOnly("org.robolectric:android-all:$androidApiVersion")
}

tasks.withType<JavaCompile>().configureEach {
    options.release = 11
    options.encoding = "UTF-8"
    options.compilerArgs.addAll(
        listOf(
            "-proc:none",
            "--limit-modules", "java.base",
            "-Xlint:-classfile",
        ),
    )
}

val verifyAndroidApiContracts = tasks.register("verifyAndroidApiContracts") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description =
        "Verify hidden platform-stub ABI families for Android 11-17 (API 30-37)."
    dependsOn(tasks.classes)
    inputs.file(apiContracts)
    inputs.files(fileTree("src/main/java") { include("android/**/*.java") })
    inputs.properties(
        mapOf(
            "compileSdk" to androidCompileSdk,
            "platformSdkPackage" to androidPlatformSdkPackage,
            "supportedApiMin" to androidSupportedApiMin,
            "supportedApiMax" to androidSupportedApiMax,
            "pinnedCompileApi" to androidPinnedCompileApi,
            "runtimeContractApi" to androidRuntimeContractApi,
        ),
    )
    val requestedApis = providers.gradleProperty("androidCompatibilityApis")
        .map { value ->
            value.split(',')
                .map(String::trim)
                .filter(String::isNotEmpty)
                .map(String::toInt)
        }
        .orElse(emptyList<Int>())
    val requireInstalledSdks = providers.gradleProperty("androidCompatibilityRequireSdk")
        .map(String::toBoolean)
        .orElse(false)
    inputs.property("requestedApis", requestedApis)
    inputs.property("requireInstalledSdks", requireInstalledSdks)

    doLast {
        val contracts = Properties().apply {
            apiContracts.asFile.inputStream().use(::load)
        }
        fun contractInt(name: String): Int =
            contracts.getProperty(name)?.toIntOrNull()
                ?: error("missing integer contract property: $name")
        fun contract(api: Int, name: String): String =
            contracts.getProperty("api.$api.$name")
                ?: error("missing API $api contract property: $name")

        check(contractInt("supportedApiMin") == androidSupportedApiMin)
        check(contractInt("supportedApiMax") == androidSupportedApiMax)
        check(contractInt("pinnedCompileApi") == androidPinnedCompileApi)
        check(contractInt("runtimeContractApi") == androidRuntimeContractApi)
        check(androidCompileSdk == androidPinnedCompileApi)
        check(androidSupportedApiMax == androidRuntimeContractApi)
        check(androidRuntimeContractApi == androidPinnedCompileApi)

        val allApis = (androidSupportedApiMin..androidSupportedApiMax).toList()
        allApis.forEach { api ->
            val expectedProviderAbi = if (api == 30) {
                "calling-package-attribution-tag"
            } else {
                "attribution-source"
            }
            val expectedPackageManagerAbi = when (api) {
                in 30..32 -> "int-flags-parceled-list-slice"
                in 33..36 -> "long-flags-parceled-list-slice"
                37 -> "long-flags-package-info-list"
                else -> error("unsupported compatibility API: $api")
            }
            val expectedValidation = "aosp-release-contract"
            check(contract(api, "androidVersion").isNotBlank())
            check(contract(api, "contentProviderAbi") == expectedProviderAbi) {
                "unexpected IContentProvider ABI family for API $api"
            }
            check(contract(api, "packageManagerAbi") == expectedPackageManagerAbi) {
                "unexpected IPackageManager ABI family for API $api"
            }
            check(contract(api, "validation") == expectedValidation) {
                "unexpected validation mode for API $api"
            }
        }

        fun classFile(relativePath: String): String {
            val file = layout.buildDirectory.file("classes/java/main/$relativePath")
                .get().asFile
            check(file.isFile) { "missing compiled platform stub: $file" }
            return String(file.readBytes(), Charsets.ISO_8859_1)
        }
        fun requireDescriptor(owner: String, bytecode: String, descriptor: String) {
            check(descriptor in bytecode) {
                "$owner is missing required compatibility descriptor $descriptor"
            }
        }

        val provider = classFile("android/content/IContentProvider.class")
        requireDescriptor(
            "IContentProvider/API30",
            provider,
            "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;" +
                "[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)" +
                "Landroid/database/Cursor;",
        )
        requireDescriptor(
            "IContentProvider/API31-37",
            provider,
            "(Landroid/content/AttributionSource;Landroid/net/Uri;" +
                "[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)" +
                "Landroid/database/Cursor;",
        )
        listOf(
            "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;" +
                "[Landroid/content/ContentValues;)I",
            "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;" +
                "Landroid/os/Bundle;)I",
            "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;" +
                "Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
            "(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;" +
                "Landroid/content/ContentValues;Landroid/os/Bundle;)I",
        ).forEach { descriptor ->
            requireDescriptor("IContentProvider/API30", provider, descriptor)
        }
        listOf(
            "(Landroid/content/AttributionSource;Landroid/net/Uri;" +
                "[Landroid/content/ContentValues;)I",
            "(Landroid/content/AttributionSource;Landroid/net/Uri;" +
                "Landroid/os/Bundle;)I",
            "(Landroid/content/AttributionSource;Landroid/net/Uri;" +
                "Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;",
            "(Landroid/content/AttributionSource;Landroid/net/Uri;" +
                "Landroid/content/ContentValues;Landroid/os/Bundle;)I",
        ).forEach { descriptor ->
            requireDescriptor("IContentProvider/API31-37", provider, descriptor)
        }

        val packageManager = classFile("android/content/pm/IPackageManager.class")
        requireDescriptor(
            "IPackageManager/API30-32",
            packageManager,
            "(II)Landroid/content/pm/ParceledListSlice;",
        )
        requireDescriptor(
            "IPackageManager/API33-36",
            packageManager,
            "(JI)Landroid/content/pm/ParceledListSlice;",
        )
        requireDescriptor(
            "IActivityManager/API30-37",
            classFile("android/app/IActivityManager.class"),
            "(Landroid/app/IApplicationThread;Ljava/util/List;)V",
        )
        requireDescriptor(
            "IVold/API30-37",
            classFile("android/os/IVold.class"),
            "(II)V",
        )

        val selectedApis = requestedApis.get().ifEmpty { allApis }
        check(selectedApis.toSet().size == selectedApis.size) {
            "androidCompatibilityApis contains duplicates: $selectedApis"
        }
        check(selectedApis.all { it in allApis }) {
            "androidCompatibilityApis must be within " +
                "$androidSupportedApiMin..$androidSupportedApiMax: $selectedApis"
        }
        if (requireInstalledSdks.get()) {
            val configuredSdk = sequenceOf(
                System.getenv("ANDROID_SDK_ROOT"),
                System.getenv("ANDROID_HOME"),
                rootProject.file("local.properties").takeIf(File::isFile)
                    ?.inputStream()?.use { input ->
                        Properties().apply { load(input) }.getProperty("sdk.dir")
                    },
            ).firstOrNull { !it.isNullOrBlank() }
            val sdkRoot = checkNotNull(configuredSdk) {
                "Android SDK not found for stable compatibility verification"
            }.let(rootProject::file)

            selectedApis.forEach { api ->
                val sdkPackage = if (api == androidPinnedCompileApi) {
                    androidPlatformSdkPackage
                } else {
                    api.toString()
                }
                val platformDirectory = sdkRoot.resolve("platforms/android-$sdkPackage")
                val androidJar = platformDirectory.resolve("android.jar")
                val sourceProperties = platformDirectory.resolve("source.properties")
                check(androidJar.isFile) { "missing stable Android API $api SDK: $androidJar" }
                check(sourceProperties.isFile) {
                    "missing stable Android API $api metadata: $sourceProperties"
                }
                val metadata = Properties().apply {
                    sourceProperties.inputStream().use(::load)
                }
                check(metadata.getProperty("AndroidVersion.ApiLevel")
                    ?.substringBefore('.') == api.toString()) {
                    "Android SDK metadata does not describe API $api: $sourceProperties"
                }
                ZipFile(androidJar).use { jar ->
                    listOf(
                        "android/os/Build.class",
                        "android/content/ContentProvider.class",
                        "android/content/pm/PackageManager.class",
                    ).forEach { entry ->
                        check(jar.getEntry(entry) != null) {
                            "Android API $api SDK is missing public class $entry"
                        }
                    }
                    if (api >= 31) {
                        check(jar.getEntry("android/content/AttributionSource.class") != null) {
                            "Android API $api SDK is missing AttributionSource"
                        }
                    }
                    if (api >= 33) {
                        check(jar.getEntry(
                            "android/content/pm/PackageManager\$PackageInfoFlags.class",
                        ) != null) {
                            "Android API $api SDK is missing long package-query flags"
                        }
                    }
                }
            }
        }
    }
}

tasks.check {
    dependsOn(verifyAndroidApiContracts)
}
