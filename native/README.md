# Native protocol layer

This directory contains the host-testable C++20 protocol, path and file
descriptor transport code plus the compileable Zygisk contract boundary.

Android-only `starter_main.cpp` and `zygisk_adapter.cpp` are kept beside that
boundary but are excluded from the host target. They require the Android NDK,
the official Zygisk API header, and the remaining platform hook bodies.

Run it through the root build:

```sh
./gradlew testNative
```

The production ART/JNI, libc/FUSE hooks and complete Android starter are not
present yet. Consequently, the installable module continues to use the
hash-pinned native libraries in `module/src/main/prebuilt/`.
