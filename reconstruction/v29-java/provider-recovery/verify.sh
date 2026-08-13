#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
workspace=$(CDPATH= cd -- "$script_dir/../../.." && pwd)
smali_dir="$workspace/recovery/v29-dex/smali/rikka/storageisolation"
build_dir=$(mktemp -d)
trap 'rm -r -- "$build_dir"' EXIT

cd "$workspace"
sha256sum -c <<'EOF'
6418279640e856f060d28814cf2d4c61ac2b9065876894b8fbc4f221309aa423  recovery/v29-dex/smali/rikka/storageisolation/q0.smali
1cf0e170372d47a35e5df9f5044b4444f37b3b5f23bf276fc0002866f8a95fa7  recovery/v29-dex/smali/rikka/storageisolation/v.smali
c4f9df578919d2bc4cd9d951e02f1094771a833afbd661eb4ee284a5f926804d  recovery/v29-dex/smali/rikka/storageisolation/q0$a.smali
32ea73a28b6ad1704870880f2832a5c11179aa6316177aa5f54d3ffe60b60ea2  recovery/v29-dex/smali/rikka/storageisolation/w.smali
e57e9b988df2789e296455fbdd25416d7070f00b3d84c27703e4e7cf29c3ddf8  recovery/v29-dex/smali/rikka/storageisolation/g.smali
EOF

rg -Fq '.method public static g(Ljava/lang/String;Ljava/lang/String;ILrikka/storageisolation/ModulePackageConfig;Landroid/net/Uri;ILandroid/content/ContentValues;)Z' "$smali_dir/q0.smali"
rg -Fq '.method public final d(Lrikka/storageisolation/l;)V' "$smali_dir/q0.smali"
rg -Fq '.method public static h(Lrikka/storageisolation/ModulePackageConfig;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/ArrayList;)V' "$smali_dir/q0.smali"
rg -Fq '.method public static f(Ljava/lang/String;Lrikka/storageisolation/ModulePackageConfig;Landroid/content/ContentValues;)V' "$smali_dir/v.smali"

javac -Xlint:all -Werror \
    -d "$build_dir" \
    "$script_dir/src/recovered/provider/ProviderPolicy.java" \
    "$script_dir/test/recovered/provider/ProviderPolicyTest.java"
java -cp "$build_dir" recovered.provider.ProviderPolicyTest
echo 'provider recovery verification passed'
