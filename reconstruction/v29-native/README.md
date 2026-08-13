# v29 native semantic reconstruction

This directory is a clean rewrite of the native behavior recoverable from
`storage-isolation-zygisk-v29.0.1-release.zip`. It is **not** a claim that the
original C++ text, identifiers, comments, build files, or compiler layout were
recovered. Those facts were removed by stripping/optimization and cannot be
uniquely derived from the ELF files.

The useful result is split at the evidence boundary:

- `include/` + `src/` contain host-buildable protocol, argument, path and Unix
  descriptor-transport logic.
- `tests/` checks wire bytes, all recovered feature switches, marker/data paths,
  daemon selection, exact I/O, and a real `SCM_RIGHTS` round trip.
- `android/companion_entry.cpp` is a functional clean adapter for the two v29
  companion commands. It sends a normal read-only DEX fd rather than recreating
  the original ashmem cache.
- `android/starter_main.cpp` reconstructs the evidenced starter sequence and is
  compiled only when both `__ANDROID__` and
  `STORAGE_ISOLATION_BUILD_STARTER` are defined.
- `android/zygisk_module_skeleton.cpp` isolates the remaining ART/JNI hook seam
  behind `RuntimeHooks`. It deliberately does not pretend that ABI-sensitive
  hook bodies have been recovered.
- `android/zygisk_adapter_outline.cpp` supplies the exact API-v2 `ModuleBase`
  callback shape behind a build flag. Its five unresolved integration symbols
  are a deliberate link-time guard against accidentally shipping empty hooks.

## Test

```sh
./reconstruction/v29-native/test.sh
```

The host build needs CMake and a C++20 compiler. It does not need the Android
SDK or NDK.

## Android integration status

The companion adapter can be registered after providing the official Zygisk
API-v2 `zygisk.hpp` and defining `STORAGE_ISOLATION_WITH_ZYGISK`. The header is
not copied into this tree. The starter can be built as an Android executable by
adding it to an NDK target together with the core library.

The callback adapter is present, but its five integration functions still need
the following device-sensitive implementations:

1. DEX installation with `InMemoryDexClassLoader`, plus the older on-disk
   fallback.
2. `android.os.Binder.execTransact(IJJI)Z` interception in system_server.
3. MediaProvider FUSE JNI interception.
4. libc `open*`, `creat*`, `mkdir*`, and `rename*` hooks/refresh logic.

Those operations are visible in the binary, but their exact C++ bodies and ART
version branches are not uniquely recoverable. `EVIDENCE.md` records which
claims are exact and which are semantic inferences.

The release vtable relocations also recover the complete callback order and
x86_64 ranges: `onLoad` at `0xbd90`, `preAppSpecialize` at `0xbda0`,
`postAppSpecialize` at `0xc7d0`, `preServerSpecialize` at `0xe590`, and
`postServerSpecialize` at `0xe770`. This is why the conditional adapter can be
written confidently even though the bodies behind it remain incomplete.

## Clean-room note

No third-party hook implementation or Zygisk header is copied here. The v24
tree was used only as historical corroboration for architecture and naming;
the code in this directory was independently written from the v29 artifact's
observable contract. Before publishing, the repository owner should choose an
appropriate license for this newly written recovery work.
