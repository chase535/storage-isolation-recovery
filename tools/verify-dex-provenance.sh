#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
release_zip=${1:-"$project_dir/storage-isolation-zygisk-v29.0.1-release.zip"}
recovered_smali=${2:-"$project_dir/recovery/v29-dex/smali"}

[[ -f "$release_zip" ]] || die "release ZIP not found: $release_zip"
[[ -d "$recovered_smali" ]] || die "smali directory not found: $recovered_smali"
command -v unzip >/dev/null 2>&1 || die 'unzip is required'
command -v java >/dev/null 2>&1 || die 'java is required'

smali_classpath=$("$script_dir/fetch-smali.sh")
stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-dex-provenance.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

unzip -p "$release_zip" main.dex > "$stage/main.dex"
actual_hash=$(sha256sum "$stage/main.dex" | cut -d' ' -f1)
expected_hash=a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9
[[ "$actual_hash" == "$expected_hash" ]] || \
  die "unexpected original main.dex hash: $actual_hash"

java -cp "$smali_classpath" com.android.tools.smali.baksmali.Main \
  disassemble "$stage/main.dex" -o "$stage/original-smali"

if ! diff -ru --strip-trailing-cr "$recovered_smali" "$stage/original-smali" \
    > "$stage/provenance.diff"; then
  sed -n '1,200p' "$stage/provenance.diff" >&2
  die 'recovered smali differs from a fresh disassembly of original main.dex'
fi

class_count=$(find "$stage/original-smali" -type f -name '*.smali' | wc -l)
printf 'recovered smali exactly matches original main.dex (%d classes)\n' \
  "$class_count"
