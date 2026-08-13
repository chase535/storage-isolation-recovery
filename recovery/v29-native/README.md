# v29 native evidence

This directory contains reproducible, architecture-specific evidence recovered
from the original release, not hand-written source code.

Run from the repository root:

```sh
./tools/extract-native-evidence.sh
```

The x86_64 variant is used because `recover_native_strings.cpp` executes the
literal-decryptor functions when the input ELF matches the host ISA. This is
native code execution, not passive parsing. The wrapper therefore accepts only
the fixed-hash original release and runs the helper in a Bubblewrap sandbox
with a read-only filesystem, no network namespace, no capabilities, and no
access to the host workspace. Do not invoke the helper directly on an
untrusted ELF.
The four release ABIs implement the same public protocol, but addresses and
compiler output differ.

Generated files:

- `*.elf.txt`: ELF headers, segments, sections, dynamic dependencies,
  relocations, and surviving dynamic symbols.
- `*.x86_64.asm`: complete instruction disassembly of the two native payloads.
- `*.strings.txt`: strings reconstructed by executing the binary's isolated
  literal decryptors in a private mapped image.

The assembly and decrypted literals are byte-derived facts. Function names
other than surviving exports, C++ types, local names, comments, macros, and the
original source layout were stripped and cannot be recovered exactly.

## Verified x86_64 callback ranges

The `.rela.dyn` entries for the module vtable survive even though local symbols
do not. With Zygisk API v2's callback order they identify these exact ranges:

| Address range | Recovered role | Evidence |
| --- | --- | --- |
| `0x0000bd90..0x0000bd98` | `onLoad(Api *, JNIEnv *)` | stores its two arguments at object offsets `+8` and `+16` |
| `0x0000bda0..0x0000c7c3` | `preAppSpecialize(AppSpecializeArgs *)` | first app callback vtable slot; queries companion and process arguments |
| `0x0000c7d0..0x0000e581` | `postAppSpecialize(const AppSpecializeArgs *)` | second app callback slot; selects flags, provider entry, and file hooks |
| `0x0000e590..0x0000e76b` | `preServerSpecialize(ServerSpecializeArgs *)` | first server callback slot |
| `0x0000e770..0x0000f399` | `postServerSpecialize(const ServerSpecializeArgs *)` | second server callback slot; installs the system Java entry and Binder hook |

The two exported entry points are also retained by name:

```text
0x0000b250  zygisk_companion_entry  (2264 bytes by ELF symbol)
0x0000bb80  zygisk_module_entry      (455 bytes by ELF symbol)
```

The decrypted strings prove all six runtime switches, the Java class/method
descriptors, transaction helpers, provider FUSE callbacks, hook targets, and
starter paths. They also expose an inherited label typo (`sui.dex`) which is a
literal name only; it must not be interpreted as a different payload.
