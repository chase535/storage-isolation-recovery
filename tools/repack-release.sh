#!/usr/bin/env bash
set -euo pipefail
umask 022

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -P -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
source_zip=${1:-"$project_dir/storage-isolation-zygisk-v29.0.1-release.zip"}
output_zip=${2:-"$project_dir/out/storage-isolation-zygisk-v29.0.1-recovered.zip"}

[[ -f "$source_zip" ]] || die "source archive not found: $source_zip"
for command_name in unzip zip sha256sum realpath; do
  command -v "$command_name" >/dev/null 2>&1 || die "missing command: $command_name"
done

source_dir=$(CDPATH= cd -P -- "$(dirname -- "$source_zip")" && pwd)
source_zip=$(realpath -e -- "$source_dir/$(basename -- "$source_zip")")
mkdir -p "$(dirname -- "$output_zip")"
output_dir=$(CDPATH= cd -P -- "$(dirname -- "$output_zip")" && pwd)
output_zip=$output_dir/$(basename -- "$output_zip")
[[ ! -L "$output_zip" ]] || die 'refusing to replace a symlink output path'
[[ "$source_zip" != "$output_zip" ]] || die 'refusing to overwrite the source archive'
if [[ -e "$output_zip" && "$source_zip" -ef "$output_zip" ]]; then
  die 'refusing to overwrite the source archive through an alias or hard link'
fi

# Pin the input before any extraction or write.  Repacking is intentionally
# limited to the preserved v29.0.1 artifact, rather than accepting an arbitrary
# archive that merely resembles a module release.
"$script_dir/verify-provenance.sh" "$source_zip"
"$script_dir/verify-release.sh" "$source_zip"

stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-repack.XXXXXX")
output_tmp_dir=$(mktemp -d "$output_dir/.storage-isolation-repack.XXXXXX")
temp_zip="$output_tmp_dir/recovered.zip"
trap 'rm -rf -- "$stage" "$output_tmp_dir"' EXIT
extract_log=$stage/unzip.log
extract_status=0
unzip -qq "$source_zip" -d "$stage" 2>"$extract_log" || extract_status=$?
[[ "$extract_status" -le 1 ]] || die 'cannot extract source archive'
rm -f -- "$extract_log"

cp "$project_dir/module-template/post-fs-data.sh" "$stage/post-fs-data.sh"
# All other payloads are byte-identical, so retain their original sidecars too.
# The release stores checksums without a trailing newline; printf preserves that
# representation and keeps this a two-file semantic change.
post_fs_hash=$(sha256sum "$stage/post-fs-data.sh" | cut -d' ' -f1)
printf '%s' "$post_fs_hash" > "$stage/post-fs-data.sh.sha256sum"

(
  export TZ=UTC
  export LC_ALL=C
  cd "$stage"
  find . -exec touch -h -t 202308281555.00 {} +
  find . -mindepth 1 -printf '%P\0' | sort -z | xargs -0 zip -q -9 -X "$temp_zip"
)

"$script_dir/verify-release.sh" "$temp_zip"
mv -f -- "$temp_zip" "$output_zip"
printf 'wrote %s\n' "$output_zip"
