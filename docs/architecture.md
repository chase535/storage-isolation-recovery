# Architecture and build boundary

The repository is a Gradle multi-project build with one adjacent CMake target:

- `core`: platform-independent storage and provider policies;
- `runtime`: Android Binder/Parcelable runtime classes;
- `platform-stubs`: compile-only unions of hidden Android API signatures;
- `native`: host-testable C++20 protocol and Zygisk contract code;
- `module`: deterministic Magisk ZIP assembly.

`platform-stubs` and Robolectric's API 33 framework JAR are compile-only. The
runtime JAR is checked to ensure no `android.*` stub leaks into it. Runtime ABI
tests also verify that bytecode retains both old and new package-manager
descriptors and all three content-provider query descriptors.

## Production boundary

The Java tree is a coherent, compilable subset, but it still lacks the full
`SystemProcess`, media-provider and download-provider entry implementations.
The native tree likewise lacks the complete ART/JNI and FUSE/libc hook bodies.
For that reason, `module` packages explicitly marked, hash-pinned v29.0.1
prebuilts. A successful host build must not be interpreted as a source rebuild
of those nine payloads.

## Build outputs

```sh
./gradlew clean check :module:assemble
```

The module ZIP and its portable checksum are written to
`module/build/distributions/`.
