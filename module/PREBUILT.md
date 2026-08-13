# Prebuilt runtime payloads

`src/main/prebuilt/` contains the v29.0.1 runtime payloads required by the
Magisk module:

- `main.dex`;
- `libstarter.so` and `libstorage-isolation.so` for four Android ABIs.

The cleaned Java sources do not yet contain every process entry point and
provider hook, and the C++ sources do not yet contain the full ART/JNI/FUSE
integration. The build therefore does not pretend to regenerate these files.
`verifyPrebuilts` pins all nine payload hashes before the module ZIP is built.

Replace a prebuilt only after its corresponding source implementation and
Android device tests are complete, then update the pinned hash in
`module/build.gradle.kts` in the same review.
