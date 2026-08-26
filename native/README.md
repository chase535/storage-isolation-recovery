# Native runtime

This directory contains the source-built native part of the module. It no
longer depends on recovered prebuilt libraries.

The host-testable `storage_isolation_native_core` target implements argument
parsing, runtime paths, the companion protocol and file-descriptor transport.
Android builds additionally produce:

- `libstorage-isolation.so`: the Zygisk API-v5 module and companion entry,
  runtime DEX loader, Binder bridge transactions 10001/10005/10006, ART/JNI Binder
  interception, scoped libc PLT hooks, and MediaProvider FUSE JNI hooks.
- `libstarter.so`: the PIE starter which removes legacy runtime mounts, clears
  and recreates the private per-boot state directory, waits for zygote and
  starts the newest installed daemon with
  `--from-zygisk`.

`vendor/zygisk/zygisk.hpp` is the official API-v5 header from upstream commit
`8ce26128f81baaed0b969aaf7f52f886b61af4ab`, vendored under its ISC license.
The standard module path is compatible with Zygisk Next 1.5.0-843; its separate,
draft init-process module API is not copied into this project. Other third-party
provenance is recorded by the repository's license and notice files.

Run the portable native tests from the repository root:

```sh
./gradlew testNative
```

With an Android SDK and NDK configured, Gradle builds the two native targets
from this directory for `armeabi-v7a`, `arm64-v8a`, `x86`, and `x86_64` as
part of the module build. Individual ABI tasks are also available, for
example:

```sh
./gradlew :module:buildAndroidNativeArm64
```

The recovered source and all four ABI builds are statically verifiable, but
the ART/JNI and vendor-specific hook paths still require validation on real
devices across the supported Android versions before a production release.
