#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd "$(dirname "$0")/.." && pwd)
release_zip=${1:-"$repo_dir/storage-isolation-zygisk-v29.0.1-release.zip"}
output_dir=${2:-"$repo_dir/recovery/v29-native"}
abi=${ABI:-x86_64}

if [[ ! -f "$release_zip" ]]; then
    echo "release ZIP not found: $release_zip" >&2
    exit 1
fi

for command_name in unzip g++ file readelf objdump sha256sum bwrap; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "required command not found: $command_name" >&2
        exit 1
    fi
done

# The helper below executes the release's in-memory literal decryptors.  Pin
# every input payload before extraction; accepting a merely well-formed ELF
# here would turn a recovery utility into an arbitrary native-code launcher.
"$repo_dir/tools/verify-provenance.sh" "$release_zip" >/dev/null

case "$abi" in
    x86_64) ;;
    *)
        echo "recover_native_strings currently requires ABI=x86_64" >&2
        exit 2
        ;;
esac

work_dir=$(mktemp -d /tmp/storage-isolation-native.XXXXXX)
cleanup() {
    rm -rf -- "$work_dir"
}
trap cleanup EXIT

storage_elf="$work_dir/libstorage-isolation.so"
starter_elf="$work_dir/libstarter.so"
recover_strings="$work_dir/recover-native-strings"

unzip -p "$release_zip" "lib/$abi/libstorage-isolation.so" > "$storage_elf"
unzip -p "$release_zip" "lib/$abi/libstarter.so" > "$starter_elf"

g++ -std=c++20 -O2 -Wall -Wextra -Wpedantic \
    "$repo_dir/recovery/recover_native_strings.cpp" -o "$recover_strings"

mkdir -p "$output_dir"

describe_elf() {
    local input_file=$1
    local output_file=$2
    local label=$3
    {
        printf 'file: %s\n' "$label"
        printf 'type: '
        file -b "$input_file"
        printf 'sha256: '
        sha256sum "$input_file" | cut -d ' ' -f 1
        readelf -hW "$input_file"
        readelf -lW "$input_file"
        readelf -SW "$input_file"
        readelf -dW "$input_file"
        readelf -rW "$input_file"
        readelf -Ws "$input_file"
    } > "$output_file"
}

describe_elf "$storage_elf" "$output_dir/libstorage-isolation.elf.txt" \
    "lib/$abi/libstorage-isolation.so"
describe_elf "$starter_elf" "$output_dir/libstarter.elf.txt" \
    "lib/$abi/libstarter.so"

objdump -d -M intel --no-show-raw-insn "$storage_elf" \
    > "$output_dir/libstorage-isolation.x86_64.asm"
objdump -d -M intel --no-show-raw-insn "$starter_elf" \
    > "$output_dir/libstarter.x86_64.asm"

run_literal_decryptors() {
    local input_name=$1
    bwrap --unshare-all --die-with-parent --new-session --clearenv \
        --cap-drop ALL \
        --ro-bind /usr /usr \
        --ro-bind /lib /lib \
        --ro-bind /lib64 /lib64 \
        --ro-bind "$work_dir" /work \
        --proc /proc \
        --dev /dev \
        --tmpfs /tmp \
        /work/recover-native-strings --execute-trusted-elf "/work/$input_name"
}

run_literal_decryptors "$(basename -- "$storage_elf")" \
    > "$output_dir/libstorage-isolation.strings.txt"
run_literal_decryptors "$(basename -- "$starter_elf")" \
    > "$output_dir/libstarter.strings.txt"

echo "native evidence extracted to $output_dir"
