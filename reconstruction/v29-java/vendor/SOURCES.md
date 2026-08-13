# 固定的上游库源码

v29 的 R8 DEX 把依赖类重定位/混淆进 `rikka.storageisolation`。对照字段布局、继承
关系和保留方法后，可精确确定下面的类身份。目录保留官方 `sources.jar`、所需源码、
许可证和 SHA-256，避免继续手抄反编译结果。需要注意：类身份可以确定，并不总能从
DEX 唯一确定 artifact 版本；存在这种边界时会明确写出。

## org.lsposed.hiddenapibypass:hiddenapibypass:4.3

来源：Maven Central 坐标
`org.lsposed.hiddenapibypass:hiddenapibypass:4.3`。仓库内下载使用 Maven Central
镜像；内容由固定 SHA-256 校验。

```text
hiddenapibypass-4.3-sources.jar
77932eb0a5405264d2586c50faad048c77f9ed8f40682015ccabd3a852c57191
```

保留的官方源码：

```text
Helper.java           410a907664e82d884cbbca3b1c91eb8601621d77d9119f00f8b678efca82db7b
HiddenApiBypass.java  b9175833a6c9bfef12e823f436bfa63af468249796b7b503620a8ed8286f37ec
LICENSE               c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4
```

DEX 只保留了 `HiddenApiBypass.invoke`、设置 exemption 的路径和它们所需的 Helper
布局；官方源码中的其他 public API 被 R8 移除。因此 vendor 文件是准确的依赖源版本，
不表示整个文件逐条存在于发布 DEX。

## androidx.collection:collection:1.2.0

来源：Google Maven 坐标 `androidx.collection:collection:1.2.0`。

```text
collection-1.2.0-sources.jar
2d9f17d27aa8cf3c32bfe0cbe253d242a28d91934e2c9df0d48eb9be63c03641
```

保留的官方源码：

```text
ArrayMap.java                 da7ff3b89eda3f3b9d6301e44ca6a098bc7980fe52fe1659ce4830236f705dd1
ContainerHelpers.java         6efbbcb3e256647cb4ac2d2011e7d54849e8af98537058888b649d719d8a07d4
IndexBasedArrayIterator.java  ab33dfd03bb7ce909d30265093cef779d334ca55e568718162d020a7eb2f3614
SimpleArrayMap.java           e0df8c61b98e12ffa28d18b6e0e4aa5e4a60ca90a127b8849f50bffee1567094
LICENSE                       809fa1ed21450f59827d1e9aec720bbc4b687434fa22283c6cb5dd82a47ab9c0
```

`ContainerHelpers` 的 `EMPTY_INTS`/`EMPTY_OBJECTS` 被 R8 横向合并进 DEX 类 `g`，
它的 int binary search 则内联进 `SimpleArrayMap`；`ArrayMap` 的 6 个内部类加
`SimpleArrayMap`、`IndexBasedArrayIterator` 共对应 DEX 中的 9 个独立 class
definition。这里“精确”指依赖坐标和类身份已经确定；发布 DEX 仍是 R8 relocation、
shrinking、inlining 后的形态，并不与 sources.jar 逐字相同。

## dev.rikka.rikkax.parcelablelist:parcelablelist:2.0.1

来源：Maven Central 坐标
`dev.rikka.rikkax.parcelablelist:parcelablelist:2.0.1`。Android Library 的源码
classifier 是 `release-sources`：

```text
parcelablelist-2.0.1-release-sources.jar
8bca0f10c6716008a396ac95df165751905e86d6d46324c81387aad8f2c72133
```

保留的官方核心源码与 MIT 许可证：

```text
BaseParcelableListSlice.java  8ce3ce60d53dd9125525595e537d3be172d255a533686e615922e489b2fd5ec2
ParcelableListSlice.java      de99f0534b844e7982f295ab9363c3be8e51ff267a7c1a9f942ec0639e2a3ec4
StringListSlice.java          4fa73b43c69a2a40dcec849fec20bb68fcc19b1271315150c2a4292a27300191
LICENSE                       9439f1bd3b73741b8c3d3b0969e2043b59b1a9a6eb80533238bb87d5eaaebf75
```

脚本还会下载 1.0.0 和 2.0.0 的 sources jar，并验证以下三个 artifact 中上述三个
核心 Java 文件逐字相同：

```text
parcelablelist-1.0.0-sources.jar          4246881fa909ea1c811c61ae4b72dc838e16644edc280b470a3a4027798d097d
parcelablelist-2.0.0-sources.jar          cd1b9ed0431d873df16ff20e42b6a647efb66fe9592fe7d0a1570d25d45b7ea3
parcelablelist-2.0.1-release-sources.jar  8bca0f10c6716008a396ac95df165751905e86d6d46324c81387aad8f2c72133
```

DEX 的 `d`/`d$a`、保留名 `ParcelableListSlice` 及其匿名 `Creator` 与该源码的
Parcel 格式、transaction 1 后续分片和 `64 * 1024` 上限吻合。因为三个版本的核心
源码相同，只能确认类身份和源码内容，不能仅凭 DEX 判定具体 artifact 版本；仓库选择
2.0.1 作为固定取证样本。

## androidx.versionedparcelable:versionedparcelable:1.1.1

来源：Google Maven 坐标
`androidx.versionedparcelable:versionedparcelable:1.1.1`，Apache-2.0：

```text
versionedparcelable-1.1.1-sources.jar
135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b
LICENSE
809fa1ed21450f59827d1e9aec720bbc4b687434fa22283c6cb5dd82a47ab9c0
```

保留的官方源码：

```text
CustomVersionedParcelable.java  47163d6b428000148da0ecc69ecd6f4d0d0c6ba5aea7dbc07dc696bcccf094dd
NonParcelField.java             115e3eea713f1dae90f646b806a484246a7fbe442d0f194cd00ac5c09b4a0843
ParcelField.java                8542991467891ac617916329dab1b778fe091d56b9358ffd727222ed118f1abb
ParcelImpl.java                 563bfd134cc7cf77a5f6730d81692b2bb9a87758c8b1e557c78abbe9af931e7c
ParcelUtils.java                0f8292f14212197c8e167b42827d650966df51d96b59bd56c3cfc379e08ad3ad
VersionedParcel.java            e7414dc6feddf43b4146bec4ba3a3aea7999bea27f6a65df15169e5f86f8c381
VersionedParcelParcel.java      91c9bbfcb14cd1a2c5b628911f901c25f9b67ffa77af10d079702accaa098797
VersionedParcelStream.java      1bfcb18cb91e6040f80ccf70ead30ec112da2e696fa5d005b5d6d1740571cfd5
VersionedParcelable.java        e30b468d8f0afa79b55a28c785887c7b71d7866cecd70e918f25aac8d8a44d34
VersionedParcelize.java         7f58850cc50499d44ae916758594afb12e83c51efebf93d6daa949a79a846d5d
```

1.1.0 和 1.1.1 的整个 sources jar 字节相同，SHA-256 都是
`135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b`。
DEX `i1`/`j1`/`k1` 的反射缓存、Parcel-backed 实现和 marker interface 与 1.1.x
结构吻合。依赖解析更倾向 1.1.1，所以仓库固定 1.1.1 样本；源码自身不能区分这两个
artifact 版本。

重新抓取并校验：

```sh
./reconstruction/v29-java/vendor/fetch-and-verify.sh
```

默认下载到临时目录并验证，不覆盖仓库文件；传 `--install` 才原子更新四个保留的
jar 并重新解出白名单源码。为了验证版本歧义，脚本也临时下载 ParcelableList 1.0.0、
2.0.0 和 VersionedParcelable 1.1.0，但不会安装这些对照 jar。许可证文件保持仓库内
副本，不由脚本从不稳定的分支 URL 更新。
