#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
source_zip="$project_dir/storage-isolation-zygisk-v29.0.1-release.zip"
test_zip="$project_dir/out/test-recovered.zip"

stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-tests.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
utc_test_zip="$stage/test-recovered-utc.zip"

"$project_dir/tools/verify-provenance.sh" "$source_zip"
"$project_dir/tools/verify-release.sh" "$source_zip"
(umask 0002; TZ=Asia/Shanghai "$project_dir/tools/repack-release.sh" "$source_zip" "$test_zip")
(umask 0077; TZ=UTC "$project_dir/tools/repack-release.sh" "$source_zip" "$utc_test_zip")
cmp "$test_zip" "$utc_test_zip"

extract_dir="$stage/recovered"
mkdir -p "$extract_dir"
unzip -qq "$test_zip" -d "$extract_dir" 2>/dev/null || [[ "$?" -eq 1 ]]

grep -F 'log -p w -t "StorageIsolation" "run $MODDIR/starter"' \
  "$extract_dir/post-fs-data.sh" >/dev/null
if grep -Eq '^og[[:space:]]|^umount /data/adb/storage-isolation/\.tmp$' \
  "$extract_dir/post-fs-data.sh"; then
  printf 'error: broken or unreachable post-fs-data command remains\n' >&2
  exit 1
fi

actual_dex=$(sha256sum "$extract_dir/main.dex" | cut -d' ' -f1)
expected_dex=a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9
[[ "$actual_dex" == "$expected_dex" ]]

expected_recovered_hash=9cc8efaa4d07459c554d228a4645300881a04b915148d8df7166c4dd3aa31c3f
actual_recovered_hash=$(sha256sum "$test_zip" | cut -d' ' -f1)
[[ "$actual_recovered_hash" == "$expected_recovered_hash" ]]

content_diff_count=0
while IFS= read -r entry; do
  if ! cmp -s <(unzip -p "$source_zip" "$entry") <(unzip -p "$test_zip" "$entry"); then
    case "$entry" in
      post-fs-data.sh|post-fs-data.sh.sha256sum) ;;
      *)
        printf 'error: unexpected recovered ZIP content change: %s\n' "$entry" >&2
        exit 1
        ;;
    esac
    content_diff_count=$((content_diff_count + 1))
  fi
done < <(unzip -Z1 "$source_zip" | while IFS= read -r entry; do
  [[ "$entry" == */ ]] || printf '%s\n' "$entry"
done)
[[ "$content_diff_count" -eq 2 ]]

smali_count=$(find "$project_dir/recovery/v29-dex/smali" -type f -name '*.smali' | wc -l)
[[ "$smali_count" -eq 112 ]]

"$project_dir/tools/verify-dex-provenance.sh" "$source_zip"
"$project_dir/tools/verify-smali-roundtrip.sh"

"$project_dir/tools/verify-v24-history.sh"

"$project_dir/reconstruction/core/test.sh"
"$project_dir/reconstruction/v29-native/test.sh"
"$project_dir/reconstruction/v29-java/verify.sh"
"$project_dir/reconstruction/v29-java/provider-recovery/verify.sh"
android_all_jar=${ANDROID_ALL_JAR:-/tmp/android-all-13-robolectric-9030017.jar}
if [[ -f "$android_all_jar" ]]; then
  "$project_dir/reconstruction/v29-java/compile-check.sh" "$android_all_jar"
else
  printf 'note: Java Android compile check skipped; set ANDROID_ALL_JAR\n'
fi

# A ZIP symlink must be rejected before extraction.  This is a regression test
# for a previously demonstrated overwrite of a file outside the staging tree.
malicious_tree="$stage/malicious-tree"
malicious_zip="$stage/malicious.zip"
outside_target="$stage/outside-target"
mkdir -p "$malicious_tree"
unzip -qq "$source_zip" -d "$malicious_tree" 2>/dev/null || [[ "$?" -eq 1 ]]
printf 'must remain unchanged\n' > "$outside_target"
outside_hash=$(sha256sum "$outside_target" | cut -d' ' -f1)
rm -f -- "$malicious_tree/post-fs-data.sh"
ln -s "$outside_target" "$malicious_tree/post-fs-data.sh"
(
  export TZ=UTC
  export LC_ALL=C
  cd "$malicious_tree"
  find . -mindepth 1 -printf '%P\0' | sort -z | \
    xargs -0 zip -q -9 -X -y "$malicious_zip"
)
if "$project_dir/tools/verify-release.sh" "$malicious_zip" >/dev/null 2>&1; then
  printf 'error: symlink-bearing archive passed verification\n' >&2
  exit 1
fi
if "$project_dir/tools/repack-release.sh" \
    "$malicious_zip" "$stage/should-not-exist.zip" >/dev/null 2>&1; then
  printf 'error: symlink-bearing archive passed repacking\n' >&2
  exit 1
fi
[[ "$(sha256sum "$outside_target" | cut -d' ' -f1)" == "$outside_hash" ]]
if "$project_dir/tools/extract-native-evidence.sh" \
    "$malicious_zip" "$stage/unsafe-native-evidence" >/dev/null 2>&1; then
  printf 'error: native extractor accepted an unpinned archive\n' >&2
  exit 1
fi

# Removing a required sidecar must fail even though all remaining checksums are
# individually valid.
missing_sidecar_tree="$stage/missing-sidecar-tree"
missing_sidecar_zip="$stage/missing-sidecar.zip"
mkdir -p "$missing_sidecar_tree"
unzip -qq "$source_zip" -d "$missing_sidecar_tree" 2>/dev/null || [[ "$?" -eq 1 ]]
mv -- "$missing_sidecar_tree/main.dex.sha256sum" \
  "$stage/removed-main.dex.sha256sum"
(
  export TZ=UTC
  export LC_ALL=C
  cd "$missing_sidecar_tree"
  find . -mindepth 1 -printf '%P\0' | sort -z | \
    xargs -0 zip -q -9 -X "$missing_sidecar_zip"
)
if "$project_dir/tools/verify-release.sh" "$missing_sidecar_zip" >/dev/null 2>&1; then
  printf 'error: archive with a missing checksum sidecar passed verification\n' >&2
  exit 1
fi

# Source/output aliases and hard links must never mutate the trusted input.
alias_real="$stage/archive-alias-real"
alias_link="$stage/archive-alias-link"
mkdir -p "$alias_real"
ln -s "$alias_real" "$alias_link"
cp "$source_zip" "$alias_real/source.zip"
alias_source_hash=$(sha256sum "$alias_real/source.zip" | cut -d' ' -f1)
if "$project_dir/tools/repack-release.sh" \
    "$alias_real/source.zip" "$alias_link/source.zip" >/dev/null 2>&1; then
  printf 'error: repacker accepted an output alias of its source\n' >&2
  exit 1
fi
ln "$alias_real/source.zip" "$alias_real/hardlink.zip"
if "$project_dir/tools/repack-release.sh" \
    "$alias_real/source.zip" "$alias_real/hardlink.zip" >/dev/null 2>&1; then
  printf 'error: repacker accepted a hard-linked output\n' >&2
  exit 1
fi
[[ "$(sha256sum "$alias_real/source.zip" | cut -d' ' -f1)" == "$alias_source_hash" ]]

native_evidence="$stage/native-evidence"
"$project_dir/tools/extract-native-evidence.sh" "$source_zip" "$native_evidence"
grep -F 'rikka/storageisolation/SystemProcess' \
  "$native_evidence/libstorage-isolation.strings.txt" >/dev/null
grep -F -- '--enable-media-provider-hook' \
  "$native_evidence/libstorage-isolation.strings.txt" >/dev/null
grep -F '/data/adb/storage-isolation/.tmp' \
  "$native_evidence/libstarter.strings.txt" >/dev/null
grep -F 'zygisk_companion_entry' \
  "$native_evidence/libstorage-isolation.elf.txt" >/dev/null

printf 'all host/provenance recovery tests passed\n'
printf 'Android device integration was not run\n'
