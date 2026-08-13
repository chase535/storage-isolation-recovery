#!/usr/bin/env bash
set -euo pipefail

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
project_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
cache_dir=${SMALI_CACHE_DIR:-"$project_dir/.cache/smali-3.0.9"}
mkdir -p "$cache_dir"

command -v curl >/dev/null 2>&1 || die 'curl is required'
command -v sha256sum >/dev/null 2>&1 || die 'sha256sum is required'

fetch() {
  local file=$1
  local expected=$2
  shift 2

  if [[ -f "$cache_dir/$file" ]]; then
    local cached_hash
    cached_hash=$(sha256sum "$cache_dir/$file")
    cached_hash=${cached_hash%% *}
    if [[ "$cached_hash" == "$expected" ]]; then
      return
    fi
  fi

  local url
  local downloaded=false
  for url in "$@"; do
    if curl --retry 2 --retry-all-errors -fsSL "$url" -o "$cache_dir/$file.part"; then
      downloaded=true
      break
    fi
  done
  [[ "$downloaded" == true ]] || die "cannot download $file"
  local downloaded_hash
  downloaded_hash=$(sha256sum "$cache_dir/$file.part")
  downloaded_hash=${downloaded_hash%% *}
  [[ "$downloaded_hash" == "$expected" ]] || die "checksum mismatch for $file"
  mv "$cache_dir/$file.part" "$cache_dir/$file"
}

google_primary=https://dl.google.com/dl/android/maven2/com/android/tools/smali
google_mirror=https://maven.aliyun.com/repository/google/com/android/tools/smali
maven=https://repo.maven.apache.org/maven2

fetch smali-3.0.9.jar \
  98e917b1b1e4f5aa48e74c97fee786645725e9b79e9842e3d7e50f65896553f1 \
  "$google_primary/smali/3.0.9/smali-3.0.9.jar" \
  "$google_mirror/smali/3.0.9/smali-3.0.9.jar"
fetch smali-baksmali-3.0.9.jar \
  e7d0166945565a87f3997d1aea8779202dbb6cb0585a39ee20bab8a2f5ba87f6 \
  "$google_primary/smali-baksmali/3.0.9/smali-baksmali-3.0.9.jar" \
  "$google_mirror/smali-baksmali/3.0.9/smali-baksmali-3.0.9.jar"
fetch smali-dexlib2-3.0.9.jar \
  8b547506f62f91d74b70f4beb4989b99e1ff61fc50b2525e9796ca35f0a351dc \
  "$google_primary/smali-dexlib2/3.0.9/smali-dexlib2-3.0.9.jar" \
  "$google_mirror/smali-dexlib2/3.0.9/smali-dexlib2-3.0.9.jar"
fetch smali-util-3.0.9.jar \
  4673762894ba4156081fc5c642f74d6e78aef8b1a9c7702d691e3171d8cc1153 \
  "$google_primary/smali-util/3.0.9/smali-util-3.0.9.jar" \
  "$google_mirror/smali-util/3.0.9/smali-util-3.0.9.jar"
fetch antlr-3.5.2.jar \
  5ac36c2acfb0a0f3d37dafe20b5b570f2643e2d000c648d44503c2738be643df \
  "$maven/org/antlr/antlr/3.5.2/antlr-3.5.2.jar"
fetch antlr-runtime-3.5.2.jar \
  ce3fc8ecb10f39e9a3cddcbb2ce350d272d9cd3d0b1e18e6fe73c3b9389c8734 \
  "$maven/org/antlr/antlr-runtime/3.5.2/antlr-runtime-3.5.2.jar"
fetch jcommander-1.64.jar \
  156be736199c990321d9ff77090b199629cfc9865e2d6c13f7cd291bb1641817 \
  "$maven/com/beust/jcommander/1.64/jcommander-1.64.jar"
fetch stringtemplate-3.2.1.jar \
  f66ce72e965e5301cb0f020e54d2ba6ad76feb91b3cbfc30dbbf00c06a6df6d7 \
  "$maven/org/antlr/stringtemplate/3.2.1/stringtemplate-3.2.1.jar"
fetch guava-31.1-android.jar \
  32ac2ed709d96d278b5d2e3e5cea178fa4939939c525fb647532f013308db309 \
  "$maven/com/google/guava/guava/31.1-android/guava-31.1-android.jar"

printf '%s/*\n' "$cache_dir"
