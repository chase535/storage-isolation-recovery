# Architecture and build boundary

The repository is a Gradle multi-project build with one adjacent CMake tree:

- `core`: platform-independent storage and provider policies;
- `runtime`: readable Android Binder/Parcelable adapters and contract tests;
- `inject`: the process entry points and Binder/provider-hook Java code compiled
  into the release DEX;
- `platform-stubs`: compile-only unions of hidden Android API signatures;
- `native`: host-testable C++20 protocol plus the Android Zygisk, companion,
  JNI/Binder/path-hook and starter targets;
- `module`: deterministic, source-only Magisk ZIP assembly.

`platform-stubs` and the hash-verified Robolectric Android framework JAR are
compile-only. They never enter `main.dex`. R8 uses the pinned public SDK
`android.jar` together with that framework JAR as libraries: the former supplies
the Android Java bootclasspath and the latter resolves hidden framework
interfaces. It performs release tree-shaking and optimization while minification
stays disabled to preserve native, Parcelable, Binder-reflection, and ART-layout
contracts. JAR-content checks reject leaked `android.*` stubs.

## Source build graph

```text
:inject:jar + :core:jar
            | R8 release shrink + optimize
            v
         main.dex -------------------------+
                                            |
native CMake -- NDK x four ABIs             v
            |                         prepareModule
            +--> libstarter.so ------------+----> deterministic ZIP
            +--> libstorage-isolation.so --+          + SHA-256
```

The Android tool versions are pinned in `gradle.properties`, including the SDK
Platform revision and SHA-256 checks for the public API JAR and R8 engine;
external Gradle artifacts and the wrapper distribution are also protected by
committed SHA-256 verification metadata. `verifyGeneratedPayloads` validates
the DEX entry-point descriptors and every ELF's class, machine, PIE/export
contract, and static C++ runtime choice. `verifyModuleZip` then validates the
exact archive manifest and all per-file checksum sidecars.

There is no checked-in DEX or ELF fallback. Missing source outputs or a missing
toolchain fail the build.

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
