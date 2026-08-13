#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
release_zip=${1:-"$project_dir/storage-isolation-zygisk-v29.0.1-release.zip"}
history_bundle=${2:-"$project_dir/recovery/storageredirect-v24-history.bundle"}

[[ -f "$release_zip" ]] || die "release ZIP not found: $release_zip"

check_file_hash() {
  local path=$1
  local expected=$2
  local actual
  actual=$(sha256sum "$path" | cut -d' ' -f1)
  [[ "$actual" == "$expected" ]] || \
    die "provenance hash mismatch for $path: $actual"
}

check_member_hash() {
  local member=$1
  local expected=$2
  local actual
  actual=$(unzip -p "$release_zip" "$member" | sha256sum | cut -d' ' -f1)
  [[ "$actual" == "$expected" ]] || \
    die "provenance hash mismatch for ZIP member $member: $actual"
}

check_file_hash "$release_zip" \
  849194bba88e6f8f7090a2312957b7f3bd9a85961a13b8c33b842bb79db34d89
if [[ -f "$history_bundle" ]]; then
  check_file_hash "$history_bundle" \
    de554e36ed71fd0c76fbcf392c95d22e0d5df5ee8599bdecd54f4cc367ed0cbc
fi

while IFS=' ' read -r expected member; do
  check_member_hash "$member" "$expected"
done <<'EOF'
a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9 main.dex
f15121a8c948131d64292133b3b3a2244c3cf0816291fed3a5939144437bb11d lib/arm64-v8a/libstarter.so
5b904241f9a4e226e0ec53b40599945845c9db5044672ad9c56d7c6301239fee lib/arm64-v8a/libstorage-isolation.so
605078b7c04d909d48c269c9f04e02450c84a9c53dd2ad1119d9e4993688de46 lib/armeabi-v7a/libstarter.so
3dc3a70cc2cfdf2dd5170d448db509c670ac64664a23f9f06ce89230b2a1e291 lib/armeabi-v7a/libstorage-isolation.so
e3b6ddf8bb4cf4bc7b53078179e85a1e70c5dd6ca5861c513d4c1503c60cb6e9 lib/x86/libstarter.so
0a94c81ba1a20ba4eeddc344c517f2e3eaffd0cb952cb4bcf957772b32870dc0 lib/x86/libstorage-isolation.so
38fa78c25a5f953754feddafd56d1b4dc9959b1ad3045c6951a5680eea80354e lib/x86_64/libstarter.so
32b8c6c23c8d634e8325373fd75401fb4627ccc5b0defa4381f93f35d902b30c lib/x86_64/libstorage-isolation.so
EOF

printf 'provenance verified: original ZIP, DEX, and 8 native payloads'
if [[ -f "$history_bundle" ]]; then
  printf '; local v24 history bundle hash also verified'
fi
printf '\n'
