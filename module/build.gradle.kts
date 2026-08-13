import java.security.MessageDigest
import java.util.zip.ZipFile
import org.gradle.api.tasks.Sync
import org.gradle.api.tasks.bundling.Zip

plugins {
    base
}

fun sha256(bytes: ByteArray): String = MessageDigest.getInstance("SHA-256")
    .digest(bytes)
    .joinToString("") { "%02x".format(it) }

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

val prebuiltHashes = mapOf(
    "main.dex" to "a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9",
    "lib/arm64-v8a/libstarter.so" to "f15121a8c948131d64292133b3b3a2244c3cf0816291fed3a5939144437bb11d",
    "lib/arm64-v8a/libstorage-isolation.so" to "5b904241f9a4e226e0ec53b40599945845c9db5044672ad9c56d7c6301239fee",
    "lib/armeabi-v7a/libstarter.so" to "605078b7c04d909d48c269c9f04e02450c84a9c53dd2ad1119d9e4993688de46",
    "lib/armeabi-v7a/libstorage-isolation.so" to "3dc3a70cc2cfdf2dd5170d448db509c670ac64664a23f9f06ce89230b2a1e291",
    "lib/x86/libstarter.so" to "e3b6ddf8bb4cf4bc7b53078179e85a1e70c5dd6ca5861c513d4c1503c60cb6e9",
    "lib/x86/libstorage-isolation.so" to "0a94c81ba1a20ba4eeddc344c517f2e3eaffd0cb952cb4bcf957772b32870dc0",
    "lib/x86_64/libstarter.so" to "38fa78c25a5f953754feddafd56d1b4dc9959b1ad3045c6951a5680eea80354e",
    "lib/x86_64/libstorage-isolation.so" to "32b8c6c23c8d634e8325373fd75401fb4627ccc5b0defa4381f93f35d902b30c",
)

val verifyPrebuilts = tasks.register("verifyPrebuilts") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Verify every prebuilt DEX and native payload before packaging."
    inputs.files(prebuiltHashes.keys.map { layout.projectDirectory.file("src/main/prebuilt/$it") })
    doLast {
        prebuiltHashes.forEach { (path, expected) ->
            val file = layout.projectDirectory.file("src/main/prebuilt/$path").asFile
            check(file.isFile) { "missing prebuilt payload: $path" }
            val actual = sha256(file.readBytes())
            check(actual == expected) { "prebuilt payload hash mismatch: $path ($actual)" }
        }
    }
}

val generatedModuleDirectory = layout.buildDirectory.dir("generated/module")

val prepareModule = tasks.register<Sync>("prepareModule") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Stage the Magisk module and generate payload checksum sidecars."
    dependsOn(verifyPrebuilts)
    from(layout.projectDirectory.dir("src/main/template"))
    from(layout.projectDirectory.dir("src/main/prebuilt"))
    exclude("**/*.sha256sum")
    into(generatedModuleDirectory)
    doLast {
        val output = generatedModuleDirectory.get().asFile
        payloads.forEach { path ->
            val payload = output.resolve(path)
            check(payload.isFile) { "missing module payload: $path" }
            val sidecar = output.resolve("$path.sha256sum")
            sidecar.parentFile.mkdirs()
            sidecar.writeText(sha256(payload.readBytes()), Charsets.US_ASCII)
        }
    }
}

val moduleZip = tasks.register<Zip>("moduleZip") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Build the deterministic Magisk module ZIP."
    dependsOn(prepareModule)
    from(generatedModuleDirectory)
    destinationDirectory = layout.buildDirectory.dir("distributions")
    archiveFileName = "storage-isolation-zygisk-v29.0.1.zip"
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
            val expectedFiles =
                payloads.toSet() + payloads.map { "$it.sha256sum" }.toSet()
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

val moduleChecksum = tasks.register("moduleChecksum") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Write a portable SHA-256 file for the module ZIP."
    dependsOn(verifyModuleZip)
    val checksumFile = moduleZip.flatMap { it.archiveFile }.map {
        layout.buildDirectory.file("distributions/${it.asFile.name}.sha256").get()
    }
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
