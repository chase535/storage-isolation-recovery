# Native recovery evidence ledger

The primary artifact is the x86_64 pair inside the original v29.0.1 module ZIP.
The same library names exist for arm64-v8a, armeabi-v7a and x86.

## Directly established from v29

| Recovered contract | Evidence in release |
| --- | --- |
| Zygisk module + companion | exported `zygisk_module_entry`, `zygisk_companion_entry` |
| `onLoad` callback | vtable relocation to `0xbd90`; body stores API/JNI pointers at object offsets `+8`/`+16` |
| `preAppSpecialize` | next API-v2 vtable slot, range `0xbda0..0xc7c3` |
| `postAppSpecialize` | next API-v2 vtable slot, range `0xc7d0..0xe581` |
| `preServerSpecialize` | next API-v2 vtable slot, range `0xe590..0xe76b` |
| `postServerSpecialize` | next API-v2 vtable slot, range `0xe770..0xf399` |
| Companion command `1` gets DEX | command branch, `sendmsg`, `Companion: dex fd is %d`, module DEX path |
| DEX reply transfers fd then 32-bit size | `SCM_RIGHTS` helper calls and adjacent four-byte writes |
| Companion command `2` checks uid | second command branch, four-byte uid read, `.tmp/%d`, `access`, four-byte boolean write |
| Module DEX source | `/data/adb/modules/zygisk-storage-isolation/main.dex` |
| Runtime enable marker | `/data/adb/storage-isolation/.tmp/%d` |
| Installed DEX fallback | `/data/system/storage-isolation/main.dex` and `/data/system/storage-isolation/oat` |
| Version metadata | ZIP `module.prop`: version `v29.0.1`, versionCode `89`; ELF launch strings |
| Java process entrypoints | `rikka/storageisolation/{SystemProcess,MediaProviderProcess,DownloadProviderProcess}` and `main([Ljava/lang/String;)V` |
| System Binder hook | `android/os/Binder`, `execTransact`, `(IJJI)Z` |
| Six feature switches | all six exact `--enable-*` strings in the decrypted writable segment |
| App-data shapes | the three exact scanf formats implemented semantically by `parse_app_data_path` |
| Starter daemon grammar | `daemon-v%d`, directory path, `opendir/readdir/sscanf` imports |
| Starter launch argument | `--from-zygisk` beside `execl` control flow |
| Starter ordering | tmpfs strings/imports, zygote proc scan, directory retry, daemon exec |
| Native file hooks | exact `open*`, `creat*`, `mkdir*`, `rename*` symbols and hook success/failure logs |
| MediaProvider FUSE hooks | method names and JNI signatures for `onFileOpenForFuse`, `isOpenAllowedForFuse`, `insertFileIfNecessaryForFuse` |

The strings were recovered by executing the release's literal decryptor
initializers in a mapped copy with `recovery/recover_native_strings.cpp`.
Control-flow facts were then checked against x86_64 disassembly and imported /
exported ELF symbols.

The surviving dynamic symbols report `zygisk_companion_entry` at `0xb250`
(2337 bytes) and `zygisk_module_entry` at `0xbb80` (455 bytes). The callback
ranges above come from `.rela.dyn` vtable entries interpreted in the documented
Zygisk API-v2 callback order.

## Semantic choices in this rewrite

- Wire integers are explicitly little-endian. The release performs native
  32-bit reads/writes, and all four distributed Android ABIs are little-endian.
- `parse_daemon_candidate` requires the entire name to match and a version above
  zero. The release uses `sscanf`, which can accept suffixes; strict matching is
  safer and preserves valid release names.
- The first `/data/<segment>/<package>` path shape is assigned user 0, matching
  Android's legacy `/data/data/<package>` convention.
- The companion adapter opens `main.dex` for each command. The release appears
  to cache it in an ashmem region named `sui.dex`; cache construction and exact
  failure frames are not reconstructed.
- Runtime C++ names, class layout, ownership types and logging structure are new
  semantic names, not claims about stripped originals.

## Still unresolved

- The exact Zygisk API-v2 module callback bodies and option timing.
- ART/JNI method-table override implementation and Android-version branches.
- The complete core-service Binder query that yields per-process feature args.
- Inline-hook library choice/configuration and exact hook refresh filters.
- KernelSU/Zygisk Next conditional differences in the starter.
- Compiler flags, original directory layout, comments, local names and source
  formatting.

These unresolved items are kept outside the verified host library. Any future
implementation should be validated on disposable Android test devices and
compared against observable v29 behavior rather than labeled “original source.”
