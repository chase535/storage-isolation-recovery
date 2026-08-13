#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
bundle=${1:-"$project_dir/recovery/storageredirect-v24-history.bundle"}
snapshot=${2:-"$project_dir/recovery/upstream-v24"}
expected_head=3a35193bb6d6619971e8b46711af7d59acfe2fd3
expected_tree=177f41ee70cd5c74fc19119a7145bd853e8986ba
expected_bundle_hash=de554e36ed71fd0c76fbcf392c95d22e0d5df5ee8599bdecd54f4cc367ed0cbc

[[ -d "$snapshot" ]] || die "history snapshot not found: $snapshot"
for command_name in git; do
  command -v "$command_name" >/dev/null 2>&1 || die "missing command: $command_name"
done

stage=$(mktemp -d "${TMPDIR:-/tmp}/storage-isolation-v24-history.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

git init -q --bare "$stage/snapshot.git"
GIT_INDEX_FILE="$stage/snapshot.index" \
  git --git-dir="$stage/snapshot.git" --work-tree="$snapshot" \
    -c core.autocrlf=false add -f -A
actual_tree=$(GIT_INDEX_FILE="$stage/snapshot.index" \
  git --git-dir="$stage/snapshot.git" write-tree)
[[ "$actual_tree" == "$expected_tree" ]] || \
  die "v24 snapshot tree mismatch: $actual_tree"

file_count=$(find "$snapshot" -type f | wc -l)
if [[ ! -f "$bundle" ]]; then
  if (( $# >= 1 )); then
    die "explicit history bundle not found: $bundle"
  fi
  printf 'v24 snapshot verified: tree %s, %d files; local history bundle not present\n' \
    "$actual_tree" "$file_count"
  exit 0
fi

for command_name in sha256sum tar diff; do
  command -v "$command_name" >/dev/null 2>&1 || die "missing command: $command_name"
done
actual_bundle_hash=$(sha256sum "$bundle" | cut -d' ' -f1)
[[ "$actual_bundle_hash" == "$expected_bundle_hash" ]] || \
  die "history bundle hash mismatch: $actual_bundle_hash"

history_repo="$stage/history"
mkdir -p "$history_repo"
git -C "$history_repo" init -q
verify_output=$(git -C "$history_repo" bundle verify "$bundle" 2>&1) || {
  printf '%s\n' "$verify_output" >&2
  die 'history bundle verification failed'
}
printf '%s\n' "$verify_output" | grep -F 'The bundle records a complete history.' >/dev/null || \
  die 'history bundle is not marked as complete'

head_commit=$(git bundle list-heads "$bundle" | awk '$2 == "refs/heads/master" { print $1 }')
[[ "$head_commit" == "$expected_head" ]] || die "unexpected bundle HEAD: $head_commit"

git -C "$history_repo" fetch -q "$bundle" refs/heads/master
export_dir="$stage/export"
mkdir -p "$export_dir"
git -C "$history_repo" archive FETCH_HEAD | tar -x -C "$export_dir"
if ! diff -qr "$export_dir" "$snapshot" > "$stage/tree.diff"; then
  sed -n '1,100p' "$stage/tree.diff" >&2
  die 'v24 snapshot differs from the bundle HEAD tree'
fi

printf 'v24 history verified: complete local bundle, HEAD %s, %d snapshot files\n' \
  "$head_commit" "$file_count"
