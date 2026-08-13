#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
android_all_jar=${1:-${ANDROID_ALL_JAR:-}}

if [[ -z "$android_all_jar" || ! -f "$android_all_jar" ]]; then
  echo "usage: $0 /path/to/android-all-api33.jar" >&2
  echo "or set ANDROID_ALL_JAR; this dependency is compile-only" >&2
  exit 2
fi

build_dir=$(mktemp -d /tmp/v29-java-compile.XXXXXX)
cleanup() {
  case "$build_dir" in
    /tmp/v29-java-compile.*) rm -rf -- "$build_dir" ;;
  esac
}
trap cleanup EXIT

mapfile -t sources < <(
  find "$script_dir/compile-stubs" "$script_dir/src/main/java" \
    -type f -name '*.java' | sort
)

javac \
  --release 11 \
  -proc:none \
  -Xlint:-classfile,-deprecation,-unchecked \
  -cp "$android_all_jar" \
  -d "$build_dir/classes" \
  "${sources[@]}"

class_count=$(find "$build_dir/classes" -type f -name '*.class' | wc -l)
echo "v29 Java cleaned sources compile: $class_count class files"
