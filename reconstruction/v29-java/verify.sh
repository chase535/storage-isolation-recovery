#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_dir=$(CDPATH= cd -- "$script_dir/../.." && pwd)
table="$script_dir/mapping/class-map.tsv"
mapping="$script_dir/mapping/recovered-r8.map"
historical_mapping="$script_dir/mapping/historical-v24-r8.map"
smali_root="$repo_dir/recovery/v29-dex/smali"

fail() {
  echo "v29-java verification failed: $*" >&2
  exit 1
}

[[ -f "$table" ]] || fail "missing class-map.tsv"
[[ -f "$mapping" ]] || fail "missing recovered-r8.map"
[[ -f "$historical_mapping" ]] || fail "missing historical-v24-r8.map"
[[ -d "$smali_root" ]] || fail "missing v29 smali baseline"

header=$(head -n 1 "$table")
expected_header=$'dex_name\trecovered_name\tstatus\trole_confidence\tv24_correspondent\tevidence'
[[ "$header" == "$expected_header" ]] || fail "unexpected class-map.tsv header"

duplicate_dex=$(awk -F '\t' 'NR > 1 { count[$1]++ } END { for (key in count) if (count[key] > 1) print key }' "$table")
[[ -z "$duplicate_dex" ]] || fail "duplicate DEX names: $duplicate_dex"

duplicate_recovered=$(awk -F '\t' 'NR > 1 { count[$2]++ } END { for (key in count) if (count[key] > 1) print key }' "$table")
[[ -z "$duplicate_recovered" ]] || fail "duplicate recovered names: $duplicate_recovered"

mapped_count=0
while IFS=$'\t' read -r dex_name recovered_name status role_confidence historical evidence; do
  [[ "$dex_name" == "dex_name" ]] && continue
  [[ -n "$dex_name" && -n "$recovered_name" && -n "$status" ]] \
    || fail "incomplete mapping row"
  smali_path="$smali_root/${dex_name//./\/}.smali"
  [[ -f "$smali_path" ]] || fail "mapping target has no smali: $dex_name"
  mapped_count=$((mapped_count + 1))
done < "$table"

library_count=$(awk -F '\t' 'NR > 1 && $3 == "LIBRARY" {count++} END {print count + 0}' "$table")
semantic_count=$(awk -F '\t' 'NR > 1 && $3 == "SEMANTIC" {count++} END {print count + 0}' "$table")
certain_count=$(awk -F '\t' 'NR > 1 && $4 == "certain" {count++} END {print count + 0}' "$table")
high_count=$(awk -F '\t' 'NR > 1 && $4 == "high" {count++} END {print count + 0}' "$table")
[[ "$library_count" -eq 24 && "$semantic_count" -eq 49 ]] \
  || fail "unexpected status counts: LIBRARY=$library_count SEMANTIC=$semantic_count"
[[ "$certain_count" -eq 73 && "$high_count" -eq 20 ]] \
  || fail "unexpected role confidence counts: certain=$certain_count high=$high_count"

map_target_count=0
while IFS= read -r target; do
  smali_path="$smali_root/${target//./\/}.smali"
  [[ -f "$smali_path" ]] || fail "R8 map target has no smali: $target"
  map_target_count=$((map_target_count + 1))
done < <(
  awk '/^[^#[:space:]].* -> .*:$/ { line=$0; sub(/^.* -> /, "", line); sub(/:$/, "", line); print line }' "$mapping"
)

historical_count=0
while IFS= read -r target; do
  smali_path="$smali_root/${target//./\/}.smali"
  [[ -f "$smali_path" ]] || fail "historical map target has no smali: $target"
  historical_count=$((historical_count + 1))
done < <(
  awk '/^[^#[:space:]].* -> .*:$/ { line=$0; sub(/^.* -> /, "", line); sub(/:$/, "", line); print line }' "$historical_mapping"
)

[[ "$mapped_count" -eq "$map_target_count" ]] \
  || fail "TSV has $mapped_count classes but R8 map has $map_target_count"

for abi in \
  rikka.storageisolation.SystemProcess \
  rikka.storageisolation.MediaProviderProcess \
  rikka.storageisolation.DownloadProviderProcess \
  rikka.storageisolation.ModulePackageConfig \
  rikka.parcelablelist.ParcelableListSlice; do
  row=$(awk -F '\t' -v abi="$abi" 'NR > 1 && $1 == abi { print $2 "\t" $3 }' "$table")
  [[ "$row" == "$abi"$'\t'ABI ]] || fail "ABI class was renamed or downgraded: $abi"
done

module_smali="$smali_root/rikka/storageisolation/ModulePackageConfig.smali"
read_sequence=$(
  sed -n '/method public constructor <init>(Landroid\/os\/Parcel;)V/,/\.end method/p' "$module_smali" \
    | rg -o 'Parcel;->(readString|readInt|createStringArrayList)' \
    | sed 's/^Parcel;->//' \
    | paste -sd ' ' -
)
[[ "$read_sequence" == "readString readInt readInt readInt readString createStringArrayList" ]] \
  || fail "ModulePackageConfig scalar/list Parcel order changed: $read_sequence"

pair_reads=$(
  sed -n '/method public constructor <init>(Landroid\/os\/Parcel;)V/,/\.end method/p' "$module_smali" \
    | rg -c 'ModulePackageConfig;->a\(Landroid/os/Parcel;\)Landroid/util/ArraySet;'
)
[[ "$pair_reads" -eq 2 ]] || fail "expected two Pair-set reads, got $pair_reads"

for source in \
  ModulePackageConfig.java \
  SystemServerBridge.java \
  ProviderOperationInterceptor.java \
  BulkInsertRequest.java \
  DeleteRequest.java \
  InsertRequest.java \
  QueryRequest.java \
  UpdateRequest.java; do
  [[ -f "$script_dir/src/main/java/rikka/storageisolation/$source" ]] \
    || fail "missing cleaned source: $source"
done

total_classes=$(find "$smali_root" -type f -name '*.smali' | wc -l)
[[ "$total_classes" -eq 112 ]] || fail "expected 112 smali classes, got $total_classes"

verify_file_hash() {
  local relative=$1
  local expected=$2
  local file="$script_dir/$relative"
  [[ -f "$file" ]] || fail "missing vendored file: $relative"
  local actual
  actual=$(sha256sum "$file" | awk '{print $1}')
  [[ "$actual" == "$expected" ]] \
    || fail "vendored file hash mismatch: $relative ($actual)"
}

verify_file_hash \
  vendor/hiddenapibypass-4.3/hiddenapibypass-4.3-sources.jar \
  77932eb0a5405264d2586c50faad048c77f9ed8f40682015ccabd3a852c57191
verify_file_hash \
  vendor/androidx-collection-1.2.0/collection-1.2.0-sources.jar \
  2d9f17d27aa8cf3c32bfe0cbe253d242a28d91934e2c9df0d48eb9be63c03641
verify_file_hash \
  vendor/parcelablelist-2.0.1/parcelablelist-2.0.1-release-sources.jar \
  8bca0f10c6716008a396ac95df165751905e86d6d46324c81387aad8f2c72133
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/versionedparcelable-1.1.1-sources.jar \
  135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b
verify_file_hash \
  vendor/hiddenapibypass-4.3/src/org/lsposed/hiddenapibypass/Helper.java \
  410a907664e82d884cbbca3b1c91eb8601621d77d9119f00f8b678efca82db7b
verify_file_hash \
  vendor/hiddenapibypass-4.3/src/org/lsposed/hiddenapibypass/HiddenApiBypass.java \
  b9175833a6c9bfef12e823f436bfa63af468249796b7b503620a8ed8286f37ec
verify_file_hash \
  vendor/androidx-collection-1.2.0/src/androidx/collection/ArrayMap.java \
  da7ff3b89eda3f3b9d6301e44ca6a098bc7980fe52fe1659ce4830236f705dd1
verify_file_hash \
  vendor/androidx-collection-1.2.0/src/androidx/collection/ContainerHelpers.java \
  6efbbcb3e256647cb4ac2d2011e7d54849e8af98537058888b649d719d8a07d4
verify_file_hash \
  vendor/androidx-collection-1.2.0/src/androidx/collection/IndexBasedArrayIterator.java \
  ab33dfd03bb7ce909d30265093cef779d334ca55e568718162d020a7eb2f3614
verify_file_hash \
  vendor/androidx-collection-1.2.0/src/androidx/collection/SimpleArrayMap.java \
  e0df8c61b98e12ffa28d18b6e0e4aa5e4a60ca90a127b8849f50bffee1567094
verify_file_hash \
  vendor/parcelablelist-2.0.1/src/rikka/parcelablelist/BaseParcelableListSlice.java \
  8ce3ce60d53dd9125525595e537d3be172d255a533686e615922e489b2fd5ec2
verify_file_hash \
  vendor/parcelablelist-2.0.1/src/rikka/parcelablelist/ParcelableListSlice.java \
  de99f0534b844e7982f295ab9363c3be8e51ff267a7c1a9f942ec0639e2a3ec4
verify_file_hash \
  vendor/parcelablelist-2.0.1/src/rikka/parcelablelist/StringListSlice.java \
  4fa73b43c69a2a40dcec849fec20bb68fcc19b1271315150c2a4292a27300191
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/CustomVersionedParcelable.java \
  47163d6b428000148da0ecc69ecd6f4d0d0c6ba5aea7dbc07dc696bcccf094dd
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/NonParcelField.java \
  115e3eea713f1dae90f646b806a484246a7fbe442d0f194cd00ac5c09b4a0843
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/ParcelField.java \
  8542991467891ac617916329dab1b778fe091d56b9358ffd727222ed118f1abb
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/ParcelImpl.java \
  563bfd134cc7cf77a5f6730d81692b2bb9a87758c8b1e557c78abbe9af931e7c
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/ParcelUtils.java \
  0f8292f14212197c8e167b42827d650966df51d96b59bd56c3cfc379e08ad3ad
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/VersionedParcel.java \
  e7414dc6feddf43b4146bec4ba3a3aea7999bea27f6a65df15169e5f86f8c381
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/VersionedParcelParcel.java \
  91c9bbfcb14cd1a2c5b628911f901c25f9b67ffa77af10d079702accaa098797
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/VersionedParcelStream.java \
  1bfcb18cb91e6040f80ccf70ead30ec112da2e696fa5d005b5d6d1740571cfd5
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/VersionedParcelable.java \
  e30b468d8f0afa79b55a28c785887c7b71d7866cecd70e918f25aac8d8a44d34
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/src/androidx/versionedparcelable/VersionedParcelize.java \
  7f58850cc50499d44ae916758594afb12e83c51efebf93d6daa949a79a846d5d
verify_file_hash \
  vendor/hiddenapibypass-4.3/LICENSE \
  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4
verify_file_hash \
  vendor/androidx-collection-1.2.0/LICENSE \
  809fa1ed21450f59827d1e9aec720bbc4b687434fa22283c6cb5dd82a47ab9c0
verify_file_hash \
  vendor/parcelablelist-2.0.1/LICENSE \
  9439f1bd3b73741b8c3d3b0969e2043b59b1a9a6eb80533238bb87d5eaaebf75
verify_file_hash \
  vendor/androidx-versionedparcelable-1.1.1/LICENSE \
  809fa1ed21450f59827d1e9aec720bbc4b687434fa22283c6cb5dd82a47ab9c0

hidden_accessible=$(awk -F '\t' '$1 == "rikka.storageisolation.x" {print $2}' "$table")
hidden_executable=$(awk -F '\t' '$1 == "rikka.storageisolation.z" {print $2}' "$table")
[[ "$hidden_accessible" == 'org.lsposed.hiddenapibypass.Helper$AccessibleObject' ]] \
  || fail "incorrect HiddenApiBypass mapping for DEX x"
[[ "$hidden_executable" == 'org.lsposed.hiddenapibypass.Helper$Executable' ]] \
  || fail "incorrect HiddenApiBypass mapping for DEX z"

parcelable_base=$(awk -F '\t' '$1 == "rikka.storageisolation.d" {print $2 "\t" $3 "\t" $4}' "$table")
parcelable_binder=$(awk -F '\t' '$1 == "rikka.storageisolation.d$a" {print $2 "\t" $3 "\t" $4}' "$table")
parcelable_creator=$(awk -F '\t' '$1 == "rikka.parcelablelist.ParcelableListSlice$a" {print $2 "\t" $3 "\t" $4}' "$table")
[[ "$parcelable_base" == 'rikka.parcelablelist.BaseParcelableListSlice'$'\tLIBRARY\tcertain' ]] \
  || fail "incorrect ParcelableList mapping for DEX d"
[[ "$parcelable_binder" == 'rikka.parcelablelist.BaseParcelableListSlice$1'$'\tLIBRARY\tcertain' ]] \
  || fail "incorrect ParcelableList mapping for DEX d\$a"
[[ "$parcelable_creator" == 'rikka.parcelablelist.ParcelableListSlice$1'$'\tLIBRARY\tcertain' ]] \
  || fail "incorrect ParcelableList mapping for ParcelableListSlice\$a"

for versioned_mapping in \
  'rikka.storageisolation.i1=androidx.versionedparcelable.VersionedParcel' \
  'rikka.storageisolation.j1=androidx.versionedparcelable.VersionedParcelParcel' \
  'rikka.storageisolation.k1=androidx.versionedparcelable.VersionedParcelable'; do
  dex_name=${versioned_mapping%%=*}
  expected_name=${versioned_mapping#*=}
  row=$(awk -F '\t' -v dex_name="$dex_name" '$1 == dex_name {print $2 "\t" $3 "\t" $4}' "$table")
  [[ "$row" == "$expected_name"$'\tLIBRARY\tcertain' ]] \
    || fail "incorrect AndroidX VersionedParcelable mapping for $dex_name"
done

echo "v29 Java mapping verified: $mapped_count mapped classes, $historical_count historical correspondents, $total_classes DEX classes; LIBRARY=$library_count SEMANTIC=$semantic_count certain=$certain_count high=$high_count"
