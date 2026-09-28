# Source-built module package

This subproject creates the installable Magisk ZIP entirely from source-tree
inputs. It has no checked-in DEX or ELF payload fallback.

The build graph is:

1. `:inject:jar` is metadata-normalized and then shrunk and optimized by the
   original, checksum-pinned R8 4.0.52 compatibility mode into a release
   `main.dex`, with dynamic ABI names preserved;
2. the pinned Android NDK and CMake build `libstarter.so` and
   `libstorage-isolation.so` for `armeabi-v7a`, `arm64-v8a`, `x86`, and
   `x86_64`;
3. `prepareModule` combines those outputs with `src/main/template` and writes
   per-file SHA-256 sidecars;
4. `moduleZip` creates a timestamp-free, stable-order ZIP; and
5. `verifyModuleZip` rejects missing, additional, corrupt, or wrong-architecture
   payloads. `verifyGeneratedPayloads` also enforces 16 KiB `PT_LOAD` alignment
   for the 64-bit Android 15+ payloads.

The exact tool versions live in the repository root `gradle.properties`. R8 is
resolved only from the official R8 release repository and is protected by
Gradle dependency verification. It uses the pinned public SDK `android.jar`
plus the version-locked and
hash-verified `android-all` artifact as platform libraries, so both the Android
bootclasspath and hidden interfaces are resolved without being packaged.
Install the listed SDK Platform, Build Tools, SDK CMake and NDK packages, set
`ANDROID_SDK_ROOT` (or `sdk.dir` in `local.properties`), and run:

```shell
./gradlew clean check :module:assemble
```

CI installs the same version-pinned packages with `sdkmanager`, runs the full
host and Android source builds, and rebuilds the module to verify that its ZIP
checksum is reproducible.

The source build uses checksum-pinned Android SDK Platform 37.0 revision 2. The
normal CI `check` validates the API 30-37 hidden-ABI matrix, including the
released Android 17/API 37 ABI from the immutable AOSP release contract. This
Magisk ZIP is not an APK and
therefore does not declare a `targetSdkVersion`.
Both the install-time check and the DEX/NDK build floor are Android 11/API 30;
Android 10 and earlier are not supported.

The native payload advertises the official Zygisk API v5 ABI. Installation
accepts Magisk 27.0+ with built-in Zygisk, or Zygisk Next 1.5.0-843+ on its
supported root implementations.

This subproject is independently source-buildable, but the installed enhancement
module is not a standalone replacement for the Storage Isolation application.
At runtime it requires a compatible app/core service (server version 348 or
newer) and the app-provided `/data/adb/storage-isolation/bin/daemon-v*` binary.
