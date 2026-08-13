#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
install=false
if [[ ${1:-} == "--install" ]]; then
  install=true
elif [[ $# -ne 0 ]]; then
  echo "usage: $0 [--install]" >&2
  exit 2
fi

work_dir=$(mktemp -d /tmp/v29-vendor.XXXXXX)
cleanup() {
  case "$work_dir" in
    /tmp/v29-vendor.*) rm -rf -- "$work_dir" ;;
  esac
}
trap cleanup EXIT

download() {
  local output=$1
  shift
  local url
  for url in "$@"; do
    if curl -fL --retry 2 --connect-timeout 15 --max-time 120 \
        -o "$output" "$url"; then
      return 0
    fi
  done
  echo "all download sources failed for $output" >&2
  return 1
}

hidden_jar="$work_dir/hiddenapibypass-4.3-sources.jar"
collection_jar="$work_dir/collection-1.2.0-sources.jar"
parcelable_100_jar="$work_dir/parcelablelist-1.0.0-sources.jar"
parcelable_200_jar="$work_dir/parcelablelist-2.0.0-sources.jar"
parcelable_201_jar="$work_dir/parcelablelist-2.0.1-release-sources.jar"
versioned_110_jar="$work_dir/versionedparcelable-1.1.0-sources.jar"
versioned_111_jar="$work_dir/versionedparcelable-1.1.1-sources.jar"

download "$hidden_jar" \
  "https://repo1.maven.org/maven2/org/lsposed/hiddenapibypass/hiddenapibypass/4.3/hiddenapibypass-4.3-sources.jar" \
  "https://maven.aliyun.com/repository/public/org/lsposed/hiddenapibypass/hiddenapibypass/4.3/hiddenapibypass-4.3-sources.jar"
download "$collection_jar" \
  "https://dl.google.com/dl/android/maven2/androidx/collection/collection/1.2.0/collection-1.2.0-sources.jar" \
  "https://maven.aliyun.com/repository/google/androidx/collection/collection/1.2.0/collection-1.2.0-sources.jar"
download "$parcelable_100_jar" \
  "https://repo1.maven.org/maven2/dev/rikka/rikkax/parcelablelist/parcelablelist/1.0.0/parcelablelist-1.0.0-sources.jar" \
  "https://maven.aliyun.com/repository/public/dev/rikka/rikkax/parcelablelist/parcelablelist/1.0.0/parcelablelist-1.0.0-sources.jar"
download "$parcelable_200_jar" \
  "https://repo1.maven.org/maven2/dev/rikka/rikkax/parcelablelist/parcelablelist/2.0.0/parcelablelist-2.0.0-sources.jar" \
  "https://maven.aliyun.com/repository/public/dev/rikka/rikkax/parcelablelist/parcelablelist/2.0.0/parcelablelist-2.0.0-sources.jar"
download "$parcelable_201_jar" \
  "https://repo1.maven.org/maven2/dev/rikka/rikkax/parcelablelist/parcelablelist/2.0.1/parcelablelist-2.0.1-release-sources.jar" \
  "https://maven.aliyun.com/repository/public/dev/rikka/rikkax/parcelablelist/parcelablelist/2.0.1/parcelablelist-2.0.1-release-sources.jar"
download "$versioned_110_jar" \
  "https://dl.google.com/dl/android/maven2/androidx/versionedparcelable/versionedparcelable/1.1.0/versionedparcelable-1.1.0-sources.jar" \
  "https://maven.aliyun.com/repository/google/androidx/versionedparcelable/versionedparcelable/1.1.0/versionedparcelable-1.1.0-sources.jar"
download "$versioned_111_jar" \
  "https://dl.google.com/dl/android/maven2/androidx/versionedparcelable/versionedparcelable/1.1.1/versionedparcelable-1.1.1-sources.jar" \
  "https://maven.aliyun.com/repository/google/androidx/versionedparcelable/versionedparcelable/1.1.1/versionedparcelable-1.1.1-sources.jar"

verify_hash() {
  local file=$1
  local expected=$2
  local actual
  actual=$(sha256sum "$file" | awk '{print $1}')
  [[ "$actual" == "$expected" ]] || {
    echo "SHA-256 mismatch for $file: $actual" >&2
    exit 1
  }
}

verify_hash "$hidden_jar" \
  77932eb0a5405264d2586c50faad048c77f9ed8f40682015ccabd3a852c57191
verify_hash "$collection_jar" \
  2d9f17d27aa8cf3c32bfe0cbe253d242a28d91934e2c9df0d48eb9be63c03641
verify_hash "$parcelable_100_jar" \
  4246881fa909ea1c811c61ae4b72dc838e16644edc280b470a3a4027798d097d
verify_hash "$parcelable_200_jar" \
  cd1b9ed0431d873df16ff20e42b6a647efb66fe9592fe7d0a1570d25d45b7ea3
verify_hash "$parcelable_201_jar" \
  8bca0f10c6716008a396ac95df165751905e86d6d46324c81387aad8f2c72133
verify_hash "$versioned_110_jar" \
  135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b
verify_hash "$versioned_111_jar" \
  135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b

cmp -s "$versioned_110_jar" "$versioned_111_jar" || {
  echo "versionedparcelable 1.1.0 and 1.1.1 source jars differ" >&2
  exit 1
}

hidden_source="$work_dir/hidden-src"
collection_source="$work_dir/collection-src"
parcelable_100_source="$work_dir/parcelable-1.0.0-src"
parcelable_200_source="$work_dir/parcelable-2.0.0-src"
parcelable_201_source="$work_dir/parcelable-2.0.1-src"
versioned_source="$work_dir/versioned-1.1.1-src"
mkdir -p "$hidden_source/org/lsposed/hiddenapibypass" \
  "$collection_source/androidx/collection" \
  "$parcelable_100_source/rikka/parcelablelist" \
  "$parcelable_200_source/rikka/parcelablelist" \
  "$parcelable_201_source/rikka/parcelablelist" \
  "$versioned_source/androidx/versionedparcelable"

for file in Helper.java HiddenApiBypass.java; do
  unzip -p "$hidden_jar" "org/lsposed/hiddenapibypass/$file" \
    > "$hidden_source/org/lsposed/hiddenapibypass/$file"
done
for file in ArrayMap.java ContainerHelpers.java IndexBasedArrayIterator.java SimpleArrayMap.java; do
  unzip -p "$collection_jar" "androidx/collection/$file" \
    > "$collection_source/androidx/collection/$file"
done
for file in BaseParcelableListSlice.java ParcelableListSlice.java StringListSlice.java; do
  unzip -p "$parcelable_100_jar" "rikka/parcelablelist/$file" \
    > "$parcelable_100_source/rikka/parcelablelist/$file"
  unzip -p "$parcelable_200_jar" "rikka/parcelablelist/$file" \
    > "$parcelable_200_source/rikka/parcelablelist/$file"
  unzip -p "$parcelable_201_jar" "rikka/parcelablelist/$file" \
    > "$parcelable_201_source/rikka/parcelablelist/$file"
  cmp -s "$parcelable_100_source/rikka/parcelablelist/$file" \
    "$parcelable_200_source/rikka/parcelablelist/$file" || {
    echo "parcelablelist 1.0.0 and 2.0.0 differ for $file" >&2
    exit 1
  }
  cmp -s "$parcelable_100_source/rikka/parcelablelist/$file" \
    "$parcelable_201_source/rikka/parcelablelist/$file" || {
    echo "parcelablelist 1.0.0 and 2.0.1 differ for $file" >&2
    exit 1
  }
done
for file in \
  CustomVersionedParcelable.java \
  NonParcelField.java \
  ParcelField.java \
  ParcelImpl.java \
  ParcelUtils.java \
  VersionedParcel.java \
  VersionedParcelParcel.java \
  VersionedParcelStream.java \
  VersionedParcelable.java \
  VersionedParcelize.java; do
  unzip -p "$versioned_111_jar" "androidx/versionedparcelable/$file" \
    > "$versioned_source/androidx/versionedparcelable/$file"
done

verify_hash "$hidden_source/org/lsposed/hiddenapibypass/Helper.java" \
  410a907664e82d884cbbca3b1c91eb8601621d77d9119f00f8b678efca82db7b
verify_hash "$hidden_source/org/lsposed/hiddenapibypass/HiddenApiBypass.java" \
  b9175833a6c9bfef12e823f436bfa63af468249796b7b503620a8ed8286f37ec
verify_hash "$collection_source/androidx/collection/ArrayMap.java" \
  da7ff3b89eda3f3b9d6301e44ca6a098bc7980fe52fe1659ce4830236f705dd1
verify_hash "$collection_source/androidx/collection/ContainerHelpers.java" \
  6efbbcb3e256647cb4ac2d2011e7d54849e8af98537058888b649d719d8a07d4
verify_hash "$collection_source/androidx/collection/IndexBasedArrayIterator.java" \
  ab33dfd03bb7ce909d30265093cef779d334ca55e568718162d020a7eb2f3614
verify_hash "$collection_source/androidx/collection/SimpleArrayMap.java" \
  e0df8c61b98e12ffa28d18b6e0e4aa5e4a60ca90a127b8849f50bffee1567094
verify_hash "$parcelable_201_source/rikka/parcelablelist/BaseParcelableListSlice.java" \
  8ce3ce60d53dd9125525595e537d3be172d255a533686e615922e489b2fd5ec2
verify_hash "$parcelable_201_source/rikka/parcelablelist/ParcelableListSlice.java" \
  de99f0534b844e7982f295ab9363c3be8e51ff267a7c1a9f942ec0639e2a3ec4
verify_hash "$parcelable_201_source/rikka/parcelablelist/StringListSlice.java" \
  4fa73b43c69a2a40dcec849fec20bb68fcc19b1271315150c2a4292a27300191
verify_hash "$versioned_source/androidx/versionedparcelable/CustomVersionedParcelable.java" \
  47163d6b428000148da0ecc69ecd6f4d0d0c6ba5aea7dbc07dc696bcccf094dd
verify_hash "$versioned_source/androidx/versionedparcelable/NonParcelField.java" \
  115e3eea713f1dae90f646b806a484246a7fbe442d0f194cd00ac5c09b4a0843
verify_hash "$versioned_source/androidx/versionedparcelable/ParcelField.java" \
  8542991467891ac617916329dab1b778fe091d56b9358ffd727222ed118f1abb
verify_hash "$versioned_source/androidx/versionedparcelable/ParcelImpl.java" \
  563bfd134cc7cf77a5f6730d81692b2bb9a87758c8b1e557c78abbe9af931e7c
verify_hash "$versioned_source/androidx/versionedparcelable/ParcelUtils.java" \
  0f8292f14212197c8e167b42827d650966df51d96b59bd56c3cfc379e08ad3ad
verify_hash "$versioned_source/androidx/versionedparcelable/VersionedParcel.java" \
  e7414dc6feddf43b4146bec4ba3a3aea7999bea27f6a65df15169e5f86f8c381
verify_hash "$versioned_source/androidx/versionedparcelable/VersionedParcelParcel.java" \
  91c9bbfcb14cd1a2c5b628911f901c25f9b67ffa77af10d079702accaa098797
verify_hash "$versioned_source/androidx/versionedparcelable/VersionedParcelStream.java" \
  1bfcb18cb91e6040f80ccf70ead30ec112da2e696fa5d005b5d6d1740571cfd5
verify_hash "$versioned_source/androidx/versionedparcelable/VersionedParcelable.java" \
  e30b468d8f0afa79b55a28c785887c7b71d7866cecd70e918f25aac8d8a44d34
verify_hash "$versioned_source/androidx/versionedparcelable/VersionedParcelize.java" \
  7f58850cc50499d44ae916758594afb12e83c51efebf93d6daa949a79a846d5d

if $install; then
  cp "$hidden_jar" "$script_dir/hiddenapibypass-4.3/hiddenapibypass-4.3-sources.jar.new"
  mv "$script_dir/hiddenapibypass-4.3/hiddenapibypass-4.3-sources.jar.new" \
    "$script_dir/hiddenapibypass-4.3/hiddenapibypass-4.3-sources.jar"
  cp "$collection_jar" "$script_dir/androidx-collection-1.2.0/collection-1.2.0-sources.jar.new"
  mv "$script_dir/androidx-collection-1.2.0/collection-1.2.0-sources.jar.new" \
    "$script_dir/androidx-collection-1.2.0/collection-1.2.0-sources.jar"
  cp "$parcelable_201_jar" \
    "$script_dir/parcelablelist-2.0.1/parcelablelist-2.0.1-release-sources.jar.new"
  mv "$script_dir/parcelablelist-2.0.1/parcelablelist-2.0.1-release-sources.jar.new" \
    "$script_dir/parcelablelist-2.0.1/parcelablelist-2.0.1-release-sources.jar"
  cp "$versioned_111_jar" \
    "$script_dir/androidx-versionedparcelable-1.1.1/versionedparcelable-1.1.1-sources.jar.new"
  mv "$script_dir/androidx-versionedparcelable-1.1.1/versionedparcelable-1.1.1-sources.jar.new" \
    "$script_dir/androidx-versionedparcelable-1.1.1/versionedparcelable-1.1.1-sources.jar"

  cp "$hidden_source/org/lsposed/hiddenapibypass/Helper.java" \
    "$script_dir/hiddenapibypass-4.3/src/org/lsposed/hiddenapibypass/Helper.java"
  cp "$hidden_source/org/lsposed/hiddenapibypass/HiddenApiBypass.java" \
    "$script_dir/hiddenapibypass-4.3/src/org/lsposed/hiddenapibypass/HiddenApiBypass.java"
  for file in ArrayMap.java ContainerHelpers.java IndexBasedArrayIterator.java SimpleArrayMap.java; do
    cp "$collection_source/androidx/collection/$file" \
      "$script_dir/androidx-collection-1.2.0/src/androidx/collection/$file"
  done
  for file in BaseParcelableListSlice.java ParcelableListSlice.java StringListSlice.java; do
    cp "$parcelable_201_source/rikka/parcelablelist/$file" \
      "$script_dir/parcelablelist-2.0.1/src/rikka/parcelablelist/$file"
  done
  for file in \
    CustomVersionedParcelable.java \
    NonParcelField.java \
    ParcelField.java \
    ParcelImpl.java \
    ParcelUtils.java \
    VersionedParcel.java \
    VersionedParcelParcel.java \
    VersionedParcelStream.java \
    VersionedParcelable.java \
    VersionedParcelize.java; do
    cp "$versioned_source/androidx/versionedparcelable/$file" \
      "$script_dir/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/$file"
  done
fi

echo "v29 vendor sources verified: hiddenapibypass 4.3, androidx.collection 1.2.0, parcelablelist 1.0.0/2.0.0/2.0.1, versionedparcelable 1.1.0/1.1.1"
