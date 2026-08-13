# 恢复证据来源

## 用户提供

- `storage-isolation-zygisk-v29.0.1-release.zip`

## 上游公开材料

- 历史源码：<https://gitlab.com/RikkaAppsBot/storageredirect>
- 官方发布资产：<https://github.com/RikkaApps/StorageRedirect-assets/releases/tag/assets>
- 官方安装说明：<https://sr.rikka.app/guide/enhanced_mode/install/>
- 同作者 Zygisk/Binder hook 参考：<https://github.com/RikkaApps/Sui>
- HiddenApiBypass 4.3：Maven Central 坐标
  `org.lsposed.hiddenapibypass:hiddenapibypass:4.3`
- AndroidX Collection 1.2.0：Google Maven 坐标
  `androidx.collection:collection:1.2.0`
- RikkaX ParcelableList：Maven Central 坐标
  `dev.rikka.rikkax.parcelablelist:parcelablelist`（1.0.0/2.0.0/2.0.1 核心源码相同，
  仓库固定 2.0.1 取证样本）
- AndroidX VersionedParcelable 1.1.x：Google Maven 坐标
  `androidx.versionedparcelable:versionedparcelable`（1.1.0/1.1.1 sources jar 相同，
  仓库固定 1.1.1 取证样本）
- Software Heritage snapshot：
  `swh:1:snp:3d812550b717fa7106362ab0c75bac23c0ed33e8`

`upstream-v24` 来自历史源码的提交
`3a35193bb6d6619971e8b46711af7d59acfe2fd3`。v29 的 JADX 与 smali 都直接由用户提供的
`main.dex` 产生，不是从第三方重新下载的二进制产生。

历史仓库根目录没有 LICENSE。不能仅凭它可公开 clone 就推定为某种开源许可证。
Sui 自身为 GPL-3.0；如果将其中代码复制进重写版本，必须遵守其许可证。当前工程只在
报告中把它作为架构交叉验证来源，没有把 Sui 源文件复制进可构建模块。
已恢复的第三方源码、artifact 哈希与各自许可证保存在
`reconstruction/v29-java/vendor/`；具体版本证据和无法由 DEX 唯一消歧的版本范围也在
该目录的 `SOURCES.md` 中单独说明。
