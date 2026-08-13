#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
smali_dir=${1:-"$project_dir/recovery/v29-dex/smali"}

[[ -d "$smali_dir" ]] || die "smali directory not found: $smali_dir"
command -v java >/dev/null 2>&1 || die 'java is required'

smali_classpath=$("$script_dir/fetch-smali.sh")
stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-smali-roundtrip.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

java -cp "$smali_classpath" com.android.tools.smali.smali.Main \
  assemble "$smali_dir" -o "$stage/main.dex"
java -cp "$smali_classpath" com.android.tools.smali.baksmali.Main \
  disassemble "$stage/main.dex" -o "$stage/disassembled"

if ! diff -ru --strip-trailing-cr "$smali_dir" "$stage/disassembled" \
    > "$stage/roundtrip.diff"; then
  sed -n '1,200p' "$stage/roundtrip.diff" >&2
  die 'smali round-trip changed instructions or metadata'
fi

class_count=$(find "$stage/disassembled" -type f -name '*.smali' | wc -l)
printf 'smali round-trip is structurally identical (%d classes)\n' "$class_count"
printf 'rebuilt dex sha256: %s\n' "$(sha256sum "$stage/main.dex" | cut -d' ' -f1)"
printf '%s\n' 'Note: binary hash differs because DEX item ordering is not preserved by disassembly.'

