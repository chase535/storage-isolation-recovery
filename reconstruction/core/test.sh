#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
build_dir=$script_dir/build

rm -rf -- "$build_dir"
mkdir -p "$build_dir/classes"

mapfile -d '' sources < <(
  find "$script_dir/src/main/java" "$script_dir/src/test/java" \
    -type f -name '*.java' -print0 | sort -z
)
javac --release 8 -Xlint:all,-options -Werror \
  -d "$build_dir/classes" "${sources[@]}"
java -ea -cp "$build_dir/classes" rikka.storageisolation.core.CoreLogicTest
