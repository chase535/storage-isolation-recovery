# DEX metadata retention audit

The v29 `main.dex` is a valid DEX 035 file with SHA-256
`a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9`.
Its disassembly contains exactly 112 class definitions.

The debug/name material retained after R8 is:

| Item | Count/result |
| --- | ---: |
| `.source` directives | 112 |
| distinct source-file values | one: `SourceFile` |
| `.line` directives | 10,407 |
| `.local` directives | 0 |
| `.param` directives | 0 |
| Kotlin metadata annotations | 0 |

The sequential line tables still help delimit instructions, but they are R8
output positions rather than the original file/line mapping. No decompiler can
derive the deleted class names, parameter names, local names, comments, import
style, or source formatting from this DEX alone. The exact recoverable layer is
therefore `smali/`; semantic Java names must be supported by historical-source
matching or runtime constants and recorded as inferences.

`../../tools/verify-smali-roundtrip.sh` assembles the recovered files and
disassembles the result again. The resulting 112 smali files compare byte for
byte as text, proving preservation of instructions and DEX-visible metadata.
The assembled DEX hash itself is not expected to match because disassembly does
not retain the original global item ordering.

`../../tools/verify-dex-provenance.sh` performs the complementary provenance
check: it extracts `main.dex` from the untouched release, verifies its fixed
SHA-256, freshly disassembles it, and compares every generated smali file with
this directory. Both checks are required: provenance alone does not prove the
files reassemble cleanly, while round-trip alone would not detect a
self-consistent edit that diverged from the original release.
