# Architecture and build boundary

The repository is a Gradle multi-project build with one adjacent CMake tree:

- `runtime`: readable Android Binder/Parcelable adapters and contract tests;
- `inject`: the process entry points and Binder/provider-hook Java code compiled
  into the release DEX;
- `platform-stubs`: compile-only unions of hidden Android API signatures;
- `native`: host-testable C++20 protocol plus the Android Zygisk, companion,
  JNI/Binder/path-hook and starter targets;
- `module`: deterministic, source-only Magisk ZIP assembly.

`platform-stubs` contains the API 30-37 hidden-interface ABI families, and the
hash-verified Robolectric Android framework JAR supplies their compile-only
dependencies. Both are
compile-only. They never enter `main.dex`. R8 uses the pinned public SDK
`android.jar` together with that framework JAR as libraries: the former supplies
the Android Java bootclasspath and the latter resolves hidden framework
interfaces. The compiler is the checksum-pinned original R8 4.0.52 in
compatibility mode, resolved from its official release repository rather than
the newer compiler bundled in Build Tools 35. The public compile SDK is
checksum-pinned to the official API 37 SDK Platform 37.0 revision 2; hidden API
37 interfaces are also validated from the immutable Android 17 AOSP release
contract. R8 performs
release tree-shaking
and optimization. Source identifiers stay semantic; the complete
`r8-v29-release.map` applies the recovered v29 release names during minification,
while explicit keep rules preserve native, Parcelable, Binder-reflection, and
ART-layout contracts. A release gate checks all 112 legacy class, field, and
method descriptors plus exactly 13 named Android 16-17 compatibility classes
against the DEX ABI oracle/allowlist. JAR-content checks reject leaked
`android.*` stubs.

## Source build graph

```text
:inject:jar
      | strip optional MethodParameters metadata
      | R8 4.0.52 compatibility shrink + optimize
      | apply semantic-source -> v29 release-name mapping
      v
         main.dex -------------------------+
                                            |
native CMake -- NDK x four ABIs             v
            |                         prepareModule
            +--> libstarter.so ------------+----> deterministic ZIP
            +--> libstorage-isolation.so --+          + SHA-256
```

The Android tool versions are pinned in `gradle.properties`, including the SDK
Platform revision and SHA-256 checks for the public API JAR. R8's JAR and POM
hashes are pinned in Gradle dependency-verification metadata;
external Gradle artifacts and the wrapper distribution are also protected by
committed SHA-256 verification metadata. `verifyGeneratedPayloads` validates
the DEX entry-point descriptors and every ELF's class, machine, PIE/export
contract, static C++ runtime choice, and 16 KiB `PT_LOAD` alignment for 64-bit
targets. `verifyModuleZip` then validates the
exact archive manifest and all per-file checksum sidecars.

There is no checked-in DEX or ELF fallback. Missing source outputs or a missing
toolchain fail the build.

The output is a Magisk module rather than an APK, so it has no manifest-level
`targetSdkVersion`. Its runtime behavior is governed by the target SDK of the
host process and by explicit API-level ABI selection. The complete API 30-37
matrix is documented in `docs/ANDROID_COMPATIBILITY.md`.

## Runtime boundary

“Source-only” and “independently buildable” describe this repository's build
boundary. The installed enhancement module still cooperates with the compatible
Storage Isolation app/core service and executes its installed
`/data/adb/storage-isolation/bin/daemon-v*`; those application-side components
are not rebuilt by this repository.

## Validation boundary

This tree is a behavior-consistent reconstruction, not a claim of byte-for-byte
identity with the lost source. Host and build-time checks cannot replace device
tests across supported Android releases and ABIs, especially for ART/JNI,
Binder transaction, MediaProvider FUSE, and libc path-hook behavior.

## Build outputs

```sh
./gradlew clean check :module:assemble
```

The module ZIP and its portable checksum are written to
`module/build/distributions/`.
