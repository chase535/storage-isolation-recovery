# v29.0.1 恢复成果独立审计

审计日期：2026-08-13。

## 结论

当前工作区已经保住了三类最重要证据：原始 ZIP、完整 v24 Git 历史，以及 v29
DEX 的 smali。现有 `reconstruction/core` 也能在主机上编译、测试，适合作为重写的
领域模型。但它还不能被称为“最原始的 v29 Java 源码”：R8 删除的标识符和源代码
结构无法唯一逆推。当前测试已经把保存的 smali 逐行绑定回原始 `main.dex`，所以
“指令级等价基线”现在有了可重复验证；剩余问题主要是源码结构/名称恢复和 Android
层差分验证。

距离“最原始代码”最近的下一步不是继续凭语义取新名字，而是建立以下闭环：

1. 每次直接从原始 ZIP 提取并反汇编 `main.dex`，与保存的 smali 逐行比较；
2. 用 v24 原始类名、公开依赖源码和 v29 smali 共同生成可编译 Android 源码；
3. 将重编译结果再次反汇编，按类、方法做规范化 smali 差异，而不是只比较 DEX 哈希；
4. 在 API 29、30、31 的 Android 测试中，让原 v29 DEX 与重写实现处理同一组
   `ContentValues`、`Uri` 和 Cursor 输入，比较返回值、修改后的值和上报事务。

## 已复核通过的证据

- 原始 ZIP SHA-256 为
  `849194bba88e6f8f7090a2312957b7f3bd9a85961a13b8c33b842bb79db34d89`；
  原始 `main.dex` SHA-256 为
  `a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9`。
- `tests/run.sh` 当前通过，17 个发布载荷校验通过；从原 DEX fresh 反汇编得到的
  112 个类与保存的 smali 逐行相同；smali 自回编、Java 领域测试、native host test
  和 native 证据提取也都通过。native host test 包含真实 `SCM_RIGHTS` 往返测试。
- 本地 v24 bundle SHA-256 为
  `de554e36ed71fd0c76fbcf392c95d22e0d5df5ee8599bdecd54f4cc367ed0cbc`。
  在临时 Git 仓库中执行 `git bundle verify` 的结果为 complete history；从 bundle
  HEAD `3a35193bb6d6619971e8b46711af7d59acfe2fd3` 导出的 1474 个文件与
  `recovery/upstream-v24/` 逐文件相同，Git tree 为
  `177f41ee70cd5c74fc19119a7145bd853e8986ba`。因完整历史中曾提交后删除非占位的
  `signing.properties`，bundle 只在本地保留并已从发布范围排除；CI 直接重建并校验
  无该文件的固定快照 tree。
- `module-template/` 除新增 README 和有意修改的 `post-fs-data.sh` 外，其余文件与
  原始 ZIP 逐字节相同。
- 当前 deterministic recovered ZIP SHA-256 为
  `9cc8efaa4d07459c554d228a4645300881a04b915148d8df7166c4dd3aa31c3f`；与原 ZIP
  逐 entry 比较，只有 `post-fs-data.sh` 及其 sidecar 两个文件内容不同。
- 当前 JADX 目录有 80 个 Java 文件。JADX 明确标出 5 个不能可信反编译的方法，位于
  `q0` 两处、`v` 一处、HiddenApiBypass 一处和 AndroidX `IconCompat` 一处。另有
  `IContentProvider.-CC`、未声明泛型 `T` 等不能直接编译的输出，所以不能只按
  “失败标记数量”估算恢复完成度。

## 本轮审计后已关闭的问题

### 1. smali 已直接绑定回原 DEX

新增的 `tools/verify-dex-provenance.sh` 当前流程是：

```text
原始 ZIP/main.dex -> 固定哈希校验 -> baksmali -> 与保存的 smali 完整 diff
```

该脚本已加入 `tests/run.sh` 并通过。原来的 smali 自回编测试仍然保留，用于证明
保存的 smali 可重新组装；两个测试分别覆盖来源和可回编性。

### 2. 配置 reducer 已改为匹配 v29 引用语义

`ConfigRegistry` 的 transaction 2 入口现已改为 merge，不再先 `clear()`；transaction 4
现通过 `PackageConfig.applyMaskedFlags()` 原位修改 flags。测试也覆盖重复 bind 保留旧
UID 和对象 identity。因此下面两条先前发现已经关闭：

- v29 transaction 2 只逐项 `Map.put`；
- v29 transaction 4 直接修改同一个 `ModulePackageConfig` 实例。

### 3. 重打包已恢复为最小内容差异

`tools/repack-release.sh` 现在原样保留 16 个未修改载荷的 checksum sidecar，只重算
`post-fs-data.sh.sha256sum`，并继续使用原发布物的 64 字节无换行格式。复核结果从
原先 18 个 entry 内容差异降为 2 个：启动脚本和它的 sidecar。

### 4. 必需载荷的 sidecar 完整性已强制验证

`tools/verify-release.sh` 现在对 `required` 中每个载荷同时要求
`$path.sha256sum` 存在。审计构造了一个仅删除 `main.dex.sha256sum` 的临时包，验证器
按预期以 `checksum sidecar missing` 拒绝，先前“缺一个 sidecar 仍可能通过”的问题
已经关闭。

### 5. 启动日志已改成真正的最小修复

原始命令为 `og -p w ...`。模板现在只修正命令名，使用 `log -p w ...`，不再把日志
等级额外改成 info；`tests/run.sh` 也固定检查 warning 版本。当前 recovered ZIP 的
`9cc8efaa...` 哈希对应这一最小修复；打包流程已固定 UTC、C locale 和 umask，跨
调用环境逐字节一致。

已重新下载并核验官方 GitHub 同名资产（SHA-256 `e9f58672...`）：官方脚本同样写成
`og -p w`，但没有用户本地包在 `exec` 后追加的 `umount`。因此删除不可达 `umount`
有官方发布物的逐字证据；`og` 改为 `log` 则是可证明意图的最小修复，不应误写成
恢复了官方原字节。

### 6. 原始证据身份哈希和 native 总测试已接入

新增 `tools/verify-provenance.sh` 固定检查原始 ZIP、`main.dex` 和八个 native payload，
并在本地 bundle 存在时额外检查其 SHA-256；它已放到总测试入口最前面。v24 快照
tree 则由 `tools/verify-v24-history.sh` 在所有环境中固定校验。顶层测试现在也直接运行
`reconstruction/v29-native/test.sh`，不再只对提取字符串执行 grep。

### 7. 发布包处理已消除越界写入和环境不确定性

验证器在解压前要求精确的 44-entry 布局，并从 ZIP central directory 拒绝符号链接
和特殊文件；解压后还会再次拒绝非普通文件。重打包器只接受固定 SHA-256 的原始
v29.0.1 包，用物理路径和 inode 防止 source/output 别名覆盖，先在目标目录生成并
验证临时 ZIP，再原子替换输出。负向回归已覆盖符号链接包、父目录别名和硬链接。

打包子流程同时固定 `TZ=UTC`、`LC_ALL=C` 和 `umask 022`。测试分别从
Asia/Shanghai + umask 0002 与 UTC + umask 0077 调用，两个产物 `cmp` 相同。

native 字符串恢复器不是被动 parser：它会执行 ELF 中选出的字面量解密函数。包装
脚本现在先验证原包及八个 ELF 的固定哈希，再在无网络、无 capability、只读文件系统
的 Bubblewrap 沙箱中执行；直接传入任意 ZIP 的负向测试会在执行前失败。

## 仍开放的不一致与风险

### 1. 路径大小写比较修正了原 DEX 的 locale 行为

v29 `g.c` 使用无参数 `String.toLowerCase()`，依赖系统默认 locale；
`PathSupport.startsWithIgnoreCase()` 固定使用 `Locale.ENGLISH`。后者更稳健，但在土耳其语
locale 以及包含 `I/i` 的路径上可能与原 DEX 不同。core 现在同时提供
`startsWithIgnoreCaseV29()` 兼容入口，并用土耳其语回归分别固定原行为与稳定修正版；
Android adapter 集成时仍需明确选择模式。

## 标识符恢复审计

`reconstruction/v29-java/mapping/class-map.tsv` 已覆盖 94 个混淆/ABI 类；剩余 18 个
是名称仍在的 AndroidX/parcelablelist 类。映射表把 ABI、LIBRARY、HISTORICAL、
SEMANTIC 和 GENERATED 分开，这是正确方向。不过 `confidence=certain` 目前主要表示
“职责判断确定”，不表示“这就是 v29 原始标识符”。例如：

当前台账的可重复统计是：`ABI=6`、`GENERATED=11`、`HISTORICAL=3`、
`LIBRARY=24`、`MERGED=1`、`SEMANTIC=49`，合计 94；职责置信度为
`certain=73`、`high=20`、`medium=1`。这组数字应由 TSV 自动统计，不再手工沿用早期
的 92-class 口径。另需注意，24 个 `LIBRARY` 不是全部依赖代码：保留 ABI 名称的
`ParcelableListSlice` 仍按 `ABI` 分类。连同 18 个未映射但名称仍在的类，DEX 中
可识别的公开依赖代码实际为 43 个 class definition。

| DEX 名 | v24 中可验证的原名 | 当前语义重写名 |
| --- | --- | --- |
| `u0` | `ServiceManagerProxy` | `ServiceManagerHook` |
| `h0` | `IBinderWrapper` | `ForwardingBinder` |
| `g0` | `HookedBinderProxy` | `InterceptableBinder` |
| `g1` | `Transaction` | `InterceptTransaction` |
| `h1` | `TransactionCodeExporter` | `BinderTransactionCodeResolver` |
| `q0` | `MediaProviderProxy` | `MediaProviderInterceptor` |
| `v` | `DownloadProviderProxy` | `DownloadProviderInterceptor` |
| `l1` / `m1` | `VoldProxyV28` / `VoldProxy` | `VoldInterceptor` / `VoldBinderHook` |
| `t0` | `ParcelUtils` | `NativeParcelCompat` |

追求“最原始”时，建议同时保留三个不同字段：`v24_historical_name`、
`v29_role`、`clean_rewrite_name`。没有 R8 mapping 时，不能把第三列描述成已找回的
v29 原名。类 `g` 还显示了 R8 合并后的多个职责，原始类边界本身也不能唯一恢复。

## 最有收益的源码恢复路径

### A. 先恢复公开依赖源码

112 个 class definition 中，映射表已识别 24 个 `LIBRARY` 类，另有 18 个名称仍在的
AndroidX/parcelablelist 类；再计入按 `ABI` 分类的 `ParcelableListSlice`，依赖来源
候选共 43 个。应通过 Maven artifact 候选版本编译/反汇编指纹比对，区分
“准确 artifact 版本”和“多个版本共享同一源码”，然后使用对应上游源码。这能消除
大块人工反编译误差，也能直接修复 `IconCompat`、HiddenApiBypass 和 desugared `-CC`
伪 Java。

其中 HiddenApiBypass 已可精确钉住版本。原 DEX 字符池保留的 CF R8 marker 为
`pg-map-id=b9e414a`、R8 `3.2.10-dev`、编译器 SHA-1
`c714d2618d85c9614f741865d64e0908d65e2c70`，与 Maven Central 的
`org.lsposed.hiddenapibypass:hiddenapibypass` 4.1–4.3 输入标记一致；只有 4.3 源码
包含 DEX `f0` 中可见的初始化失败日志和反射成员 `setAccessible(true)` 行为。因此
HiddenApiBypass 4.3 的 `HiddenApiBypass` 与 8 个 `Helper` 内部类可以直接恢复为官方
Apache-2.0 源码。字段结构还确定了 `x = Helper.AccessibleObject`、
`z = Helper.Executable`，而不是先前语义表中的 Executable/Method 组合。

AndroidX Collection 也能钉到 `androidx.collection:collection:1.2.0`：1.1.0 尚无
独立 `IndexBasedArrayIterator`，而 v29 的 `l0` 明确是该类；1.2.0 的 Java
`ArrayMap`、`SimpleArrayMap` 和 iterator 结构与 `c`、`x0`、`l0` 及 6 个内部类
一致；1.3.0 alpha 已转向 Kotlin 主实现，但当前 DEX 没有 Kotlin metadata。因此这
9 个类同样应改用 1.2.0 的 Apache-2.0 官方源码。

RikkaX ParcelableList 也已有更强证据。Maven Central 坐标为
`dev.rikka.rikkax.parcelablelist:parcelablelist`，其 1.0.0、2.0.0 和 2.0.1 三个发布版
的三个核心 Java 文件内容相同（2.0.1 release sources 只额外包含 `BuildConfig`）。DEX
中的 `d`、`d$a`、`ParcelableListSlice` 和 Creator 与官方
`BaseParcelableListSlice`、匿名 Retriever Binder 和 `ParcelableListSlice` 一致，
包括 64 KiB 分片阈值、Binder transaction 1、Parcel 回收路径以及异常日志。因此这
4 个 class definition 可以直接从 MIT 上游源码恢复；但仅凭 DEX 不能在三个 artifact
版本之间作选择，文档不应虚构一个“精确版本”。

AndroidX VersionedParcelable 可收窄到 1.1.x。官方 1.1.0 与 1.1.1
`sources.jar` 逐字节相同（SHA-256 均为
`135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b`），而 1.0.0
缺少 v29 `i1` 中可见的三组反射缓存和后续 API 结构。`i1`、`j1`、`k1` 以及保名的
`CustomVersionedParcelable`、`ParcelImpl`/Creator 共 6 个 class definition 因而可以
恢复为 1.1.x 的 Apache-2.0 源码。若需要固定构建坐标，可选 1.1.1（已检查的
AndroidX Core 候选 POM 也依赖它），但证据结论只能写“1.1.0/1.1.1 源码相同”，不能
说 DEX 唯一证明了 1.1.1。

反例是当前五个 Lifecycle 类：它们在最终 DEX 中都只剩空 class shell，没有字段或
方法。这个形态可证明 R8 保留了类名，却不足以区分 Lifecycle artifact 版本；应把它们
留在待定版本集合中，不要仅按发布时间猜一个版本。

### B. 以 v24 原文件为骨架，而不是以 JADX 为骨架

对 `ServiceManagerProxy`、Binder wrapper、Transaction exporter、Provider/Vold proxy、
PackageReceiver、Logger 和 ParcelUtils，v24 原文件已经提供类边界、命名和异常处理。
应复制结构后逐方法对照 v29 smali，只移植可证明的变化。JADX 只用来导航，不作为
待修补的源码正文。

### C. 三个业务关键失败方法已恢复为可测试策略

对模块自身行为最关键的 JADX 失败点是：

- `q0.g(...)`：MediaProvider insert/update 路径策略；
- `q0.d(...)`：MediaProvider query 过滤/改写；
- `v.f(...)`：DownloadProvider `hint` 改写。

`reconstruction/v29-java/provider-recovery` 现已逐 Smali 分支恢复这三个方法的纯 Java
策略，覆盖 `ContentValues` 写回语义、SQL selection/arguments、legacy Cursor 路径
投影、事件 flags `0/8/64` 与 observer/mount 方向，并有 78 个断言和五个固定 Smali
哈希。Binder UID、Handler 上报与真实 Cursor 包装的 Android 薄适配仍需设备差分 oracle。

### D. native 继续坚持证据边界

当前 native 重写明确列出 ashmem 缓存、ART/JNI hook、MediaProvider FUSE hook 和
open/rename hook 等未恢复部分，也明确记录了严格 daemon 名称、显式小端和逐次打开
DEX 等有意语义选择。这比假装还原原 C++ 更可靠。native host test 已加入总入口；
仍需保留“主机协议测试通过不等于 Android hook 已完成”的提示。

## 建议补充的测试（按优先级）

1. **保留 DEX provenance 回归**：已经实现；后续生成语义源码时仍必须持续运行。
2. **固定证据哈希**：已经实现，继续保留为总测试第一道门禁。
3. **v24 快照与本地 bundle 完整性**：已经实现；`tools/verify-v24-history.sh` 始终
   重建并校验 `upstream-v24` 的固定 Git tree。本地 bundle 存在时，还会执行
   `git bundle verify`、要求 complete history，并将固定 HEAD 导出树与快照逐文件
   比较。含历史签名配置的 bundle 不进入发布仓库。
4. **最小重打包差异**：已经实现；测试固定输出哈希并逐 entry 比较，只允许启动脚本
   和它的 sidecar 两处内容差异。
5. **校验 sidecar 完整性**：已经实现；测试会构造删除 `main.dex.sha256sum` 的包并
   要求失败。载荷与 sidecar 同步篡改则由 repack/native 入口的 provenance 哈希拒绝。
6. **配置 reducer 差分**：merge、对象 identity、未知 UID flags、空列表和 null config
   已覆盖；Binder death 后重连仍属于 Android adapter/设备测试范围。
7. **路径边界与 locale**：土耳其语 locale、重复斜杠、反斜杠、多用户 UID、
   255 字节 UTF-8 和多种 null 配置已覆盖；仍应补根目录本身、末尾斜杠、代理对及
   畸形 Android Parcelable 输入。
8. **原 DEX Android oracle**：API 29/30/31 上对 Media/Download insert、update、query、
   delete、bulkInsert 做表驱动差分。
9. **测试状态分层**：总入口现在明确输出“host/provenance passed”和“Android device
   integration was not run”；native host、DEX 指令等价与设备集成不会再混称为同一
   通过状态。
