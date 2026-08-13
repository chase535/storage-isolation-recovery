#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
smali_dir=${1:-"$project_dir/recovery/v29-dex/smali"}
output_dex=${2:-"$project_dir/out/main.dex"}

[[ -d "$smali_dir" ]] || die "smali directory not found: $smali_dir"
command -v java >/dev/null 2>&1 || die 'java is required'

smali_classpath=${SMALI_CLASSPATH:-}
if [[ -z "$smali_classpath" ]]; then
  smali_classpath=$("$script_dir/fetch-smali.sh")
fi

mkdir -p "$(dirname -- "$output_dex")"
java -cp "$smali_classpath" com.android.tools.smali.smali.Main \
  assemble "$smali_dir" -o "$output_dex"
printf 'wrote %s\n' "$output_dex"
printf 'sha256 %s\n' "$(sha256sum "$output_dex" | cut -d' ' -f1)"
