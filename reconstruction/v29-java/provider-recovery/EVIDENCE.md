# Evidence and branch map

## Provenance

The policy is transcribed from these exact files; `verify.sh` checks their
SHA-256 values before compiling anything:

| File | SHA-256 |
| --- | --- |
| `q0.smali` | `6418279640e856f060d28814cf2d4c61ac2b9065876894b8fbc4f221309aa423` |
| `v.smali` | `1cf0e170372d47a35e5df9f5044b4444f37b3b5f23bf276fc0002866f8a95fa7` |
| `q0$a.smali` | `c4f9df578919d2bc4cd9d951e02f1094771a833afbd661eb4ee284a5f926804d` |
| `w.smali` | `32ea73a28b6ad1704870880f2832a5c11179aa6316177aa5f54d3ffe60b60ea2` |
| `g.smali` | `e57e9b988df2789e296455fbdd25416d7070f00b3d84c27703e4e7cf29c3ddf8` |

The public v24 `MediaProviderProxy` and `DownloadProviderProxy` establish the
historical role and supplied readable structural names. Every branch below is
instead taken from v29 Smali; v24 is not treated as v29 behavior.

## `q0.g` (`q0.smali:768-2283`)

Observed argument roles are, in order: operation (`insert`/`update`), calling
package, calling UID, package config, Uri (log-only after matching), UriMatcher
integer, and `ContentValues`.

The transcription preserves these non-obvious branches:

- API 29+ bypasses non-primary `volume_name` values.
- Missing `relative_path` returns immediately for updates. Inserts synthesize a
  type-specific directory; only targetSdk 30+ treats that synthesized path as
  scoped-storage input unconditionally.
- `_data` is ignored on API 29+ when targetSdk is greater than 29. `/sdcard/` is
  normalized to `/storage/emulated/<user>/`; other non-emulated paths bypass.
- API 29+ sanitizes every relative component and `_display_name` through the
  exact `w.a` algorithm. Leading dots become `_.…`; forbidden characters become
  `_`; UTF-8 names over 255 bytes lose middle characters and gain `...`.
- Scoped branch order is accessible folders, then observers, then rejection.
  An observer maps `first -> second`, writes `relative_path`, and emits flag 64.
- Legacy observer rewriting also maps `first -> second`, but deliberately keeps
  only `new File(oldPath).getName()`. Accessible paths emit flag 0; rejected
  paths emit flag 8.
- The event operation is exactly `media_ + operation`. Rewrites encode old and
  new values separated by `\n`.

Uri match defaults recovered from instructions `875-1075`: images `1/2` use
`Pictures`; image thumbnails `3/4` use `Pictures/.thumbnails`; audio `100/101`
and playlists `110/111` use `Music`; album art `119/120` uses
`Music/.thumbnails`; video `200/201` uses `Movies`; video thumbnails `202/203`
uses `Movies/.thumbnails`; all other paths, including files/downloads
`700/701/800/801`, use `Download`.

## `q0.d` and `q0.h`

`q0.d` is at `q0.smali:3472-4037`; its SQL helper `q0.h` is at
`q0.smali:2285-2707`; the cursor projection is `q0$a.smali:42-306`.

- Only matches `1/2`, `100/101`, `200/201`, `700/701`, and `800/801` are
  handled. Selection filtering applies only to the collection member of each
  pair (`1`, `100`, `200`, `700`, `800`).
- Existing selection arguments remain first. API 29+ gates primary-volume rows
  and appends `relative_path LIKE ?` for visible accessible folders. Pre-29 uses
  `_data` and absolute `/storage/emulated/<user>/…/%` arguments.
- `Android`, prefixes `Android/data`, and prefixes `Android/obb` are excluded
  from the accessible-folder SQL list. This includes the DEX's broad prefix
  behavior, rather than a cleaned-up component-aware interpretation.
- A legacy `) GROUP BY` injected through selection is detected with
  `\)\s*group\s+by`; its suffix is preserved in exactly the position emitted by
  the DEX.
- When targetSdk is below 30 and observers are present, q0.d queries the original
  provider once, requires `CrossProcessCursor`, and wraps `_data`. A path under
  observer `second` is projected back to `first`, again flattened to basename.

## `v.f` (`v.smali:34-614`)

- A non-null `hint` is parsed and its path is always reported as
  `download_insert` with flag 0, whether changed or not.
- Only `/sdcard/` or the current external-storage root is considered.
  Backslashes are converted and repeated `/` characters are collapsed after
  that initial root test.
- A path already under `targetPath` produces no mutation. Otherwise observers
  map `first -> second`; mounts map `second -> first`; an identity mount makes
  that subtree public; and the fallback prefixes `targetPath`.
- Unlike q0's media legacy rewrite, v.f preserves the entire suffix.

## Naming and remaining uncertainty

The method descriptors, constants, mutation order, path direction, event flags,
SQL text, and returns are instruction-backed. `MediaProviderInterceptor`,
`DownloadProviderInterceptor`, `Event`, and other readable identifiers are
semantic names. The lost pre-R8 local-variable names and lambda source layout
cannot be uniquely recovered. Event flag meanings are therefore represented by
their exact integers; the labels `PLAIN`, `REJECTED`, and `REWRITTEN` only
describe where v29 uses them.

Two locale choices are intentionally not normalized: `q0.g` path checks use
`Locale.ENGLISH`, while `q0.h` GROUP BY detection and v.f's helper (`g.c`) use
the process default locale. This difference is visible in the DEX.

