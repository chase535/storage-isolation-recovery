#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

archive=${1:-storage-isolation-zygisk-v29.0.1-release.zip}
[[ -f "$archive" ]] || die "archive not found: $archive"

for command_name in unzip zipinfo sha256sum; do
  command -v "$command_name" >/dev/null 2>&1 || die "missing command: $command_name"
done

# This recovery targets one fixed Magisk release layout.  Validate the central
# directory before extraction so a crafted ZIP cannot smuggle path traversal,
# duplicate entries, or additional files into the temporary directory.
expected_entries=(
  .gitattributes
  META-INF/
  META-INF/com/
  META-INF/com/google/
  META-INF/com/google/android/
  META-INF/com/google/android/update-binary
  META-INF/com/google/android/update-binary.sha256sum
  META-INF/com/google/android/updater-script
  META-INF/com/google/android/updater-script.sha256sum
  customize.sh
  customize.sh.sha256sum
  lib/
  lib/arm64-v8a/
  lib/arm64-v8a/libstarter.so
  lib/arm64-v8a/libstarter.so.sha256sum
  lib/arm64-v8a/libstorage-isolation.so
  lib/arm64-v8a/libstorage-isolation.so.sha256sum
  lib/armeabi-v7a/
  lib/armeabi-v7a/libstarter.so
  lib/armeabi-v7a/libstarter.so.sha256sum
  lib/armeabi-v7a/libstorage-isolation.so
  lib/armeabi-v7a/libstorage-isolation.so.sha256sum
  lib/x86/
  lib/x86/libstarter.so
  lib/x86/libstarter.so.sha256sum
  lib/x86/libstorage-isolation.so
  lib/x86/libstorage-isolation.so.sha256sum
  lib/x86_64/
  lib/x86_64/libstarter.so
  lib/x86_64/libstarter.so.sha256sum
  lib/x86_64/libstorage-isolation.so
  lib/x86_64/libstorage-isolation.so.sha256sum
  main.dex
  main.dex.sha256sum
  module.prop
  module.prop.sha256sum
  post-fs-data.sh
  post-fs-data.sh.sha256sum
  uninstall.sh
  uninstall.sh.sha256sum
  util_functions.sh
  util_functions.sh.sha256sum
  verify.sh
  verify.sh.sha256sum
)

expected_listing=$(printf '%s\n' "${expected_entries[@]}" | LC_ALL=C sort)
actual_listing=$(unzip -Z1 "$archive" | LC_ALL=C sort) || \
  die 'cannot read archive member list'
[[ "$actual_listing" == "$expected_listing" ]] || \
  die 'archive member layout differs from the v29.0.1 release'

# Info-ZIP reports the Unix entry kind in the first permission character.
# Only regular files and directories are valid.  Checking this before unzip is
# essential: rejecting a symlink after extraction would already be too late if
# a later member were written through it.
entry_types=$(zipinfo -l "$archive" | awk '$1 ~ /^[bcdlps-]/ { print substr($1, 1, 1) }') || \
  die 'cannot read archive entry types'
entry_type_count=$(printf '%s\n' "$entry_types" | awk 'NF { count++ } END { print count + 0 }')
[[ "$entry_type_count" -eq "${#expected_entries[@]}" ]] || \
  die 'archive entry metadata count is inconsistent'
if printf '%s\n' "$entry_types" | grep -Ev '^[-d]$' >/dev/null; then
  die 'archive contains a symlink or special-file entry'
fi

stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-verify.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

# The original archive has non-canonical directory records. Info-ZIP extracts all
# payloads successfully but returns warning status 1, so validate files below.
extract_log=$stage/unzip.log
extract_status=0
unzip -qq "$archive" -d "$stage" 2>"$extract_log" || extract_status=$?
[[ "$extract_status" -le 1 ]] || die 'cannot extract archive'
rm -f -- "$extract_log"

unsafe_path=$(find "$stage" -mindepth 1 ! -type f ! -type d -print -quit)
[[ -z "$unsafe_path" ]] || die 'extracted tree contains a non-regular entry'

checked=0
while IFS= read -r -d '' sum_file; do
  payload=${sum_file%.sha256sum}
  [[ -f "$payload" && ! -L "$payload" ]] || \
    die "payload missing or unsafe for ${sum_file#"$stage"/}"

  expected=$(tr -d '[:space:]' < "$sum_file")
  [[ "$expected" =~ ^[[:xdigit:]]{64}$ ]] || \
    die "invalid SHA-256 file: ${sum_file#"$stage"/}"
  actual=$(sha256sum "$payload")
  actual=${actual%% *}
  [[ "$actual" == "$expected" ]] || \
    die "checksum mismatch: ${payload#"$stage"/}"
  checked=$((checked + 1))
done < <(find "$stage" -type f -name '*.sha256sum' -print0 | sort -z)

[[ "$checked" -gt 0 ]] || die 'archive contains no checksums'

required=(
  module.prop customize.sh post-fs-data.sh uninstall.sh util_functions.sh verify.sh main.dex
  lib/arm64-v8a/libstorage-isolation.so
  lib/arm64-v8a/libstarter.so
  lib/armeabi-v7a/libstorage-isolation.so
  lib/armeabi-v7a/libstarter.so
  lib/x86/libstorage-isolation.so
  lib/x86/libstarter.so
  lib/x86_64/libstorage-isolation.so
  lib/x86_64/libstarter.so
)
for path in "${required[@]}"; do
  [[ -f "$stage/$path" && ! -L "$stage/$path" ]] || \
    die "required payload missing or unsafe: $path"
  [[ -f "$stage/$path.sha256sum" && ! -L "$stage/$path.sha256sum" ]] || \
    die "checksum sidecar missing or unsafe: $path.sha256sum"
done

module_id=$(sed -n 's/^id=//p' "$stage/module.prop")
module_version=$(sed -n 's/^version=//p' "$stage/module.prop")
module_version_code=$(sed -n 's/^versionCode=//p' "$stage/module.prop")

printf 'verified %d payload checksums\n' "$checked"
printf 'module: %s %s (versionCode %s)\n' \
  "$module_id" "$module_version" "$module_version_code"
printf 'archive sha256: %s\n' "$(sha256sum "$archive" | cut -d' ' -f1)"
