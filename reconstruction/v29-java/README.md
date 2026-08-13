# v29 Java 语义恢复

这里是在 `recovery/v29-dex/smali/` 的指令级基线上继续做的可读源码恢复。
目标是把已经验证的 ABI、Binder 协议和对象职责写回逻辑一致的 Java，而不是把
JADX 输出伪装成丢失的原始源码。

## 能恢复到什么程度

- `mapping/class-map.tsv` 给每个已处理类记录 DEX 名、建议语义名、证据和职责置信度。
- `mapping/recovered-r8.map` 是 ProGuard/R8 方向的阅读映射，可供 JADX 重命名类、
  字段和关键方法。
- `mapping/historical-v24-r8.map` 是另一条只读轨道，只列 v24 结构对应名；它不证明
  v29 仍使用相同私有 identifier。详细口径见 `mapping/NAME_LEGEND.md`。
- `vendor/` 保留精确匹配的 HiddenApiBypass、AndroidX Collection、RikkaX
  ParcelableList 和 AndroidX VersionedParcelable 官方源码、sources jar、许可证与固定
  校验值；见 `vendor/SOURCES.md`。
- `src/main/java/` 是人工清理过、Java 语法有效的关键实现。目前包括配置
  Parcelable、provider 五种请求、`__SR` bridge、native Parcel 包装和 Binder
  分片列表。
- `provider-recovery/` 逐指令恢复 JADX 控制流失败的 `q0.g`、`q0.d/q0.h` 和 `v.f`，
  提供 host 可编译策略、Android 薄适配说明、Smali 行号证据和 78 个分支断言。
- 未人工重写的方法仍以 `recovery/v29-dex/smali/` 为权威；JADX 文件只用于辅助
  阅读。

没有原始 `mapping.txt`、源码仓库或编辑器备份时，无法数学上恢复注释、局部变量名、
文件拆分和原作者对私有类的精确拼写。这里严格把名称分成：

`class-map.tsv` 的 `role_confidence` 衡量的是职责判断，不是原始名字置信度。例如
`u0` 的 ServiceManager hook 职责可以是 `certain`，但 clean name
`ServiceManagerHook` 仍是语义命名；v24 对应的 `ServiceManagerProxy` 单独记录在
historical 轨道。

库类是一个更强的例外：与官方源码结构吻合的 24 个 `LIBRARY` class definition
可以恢复其真实类身份。其中 HiddenApiBypass 4.3 的 `x`/`z` 精确对应
`Helper.AccessibleObject`/`Helper.Executable`；AndroidX Collection 1.2.0 的 9 个
class definition 对应 `ArrayMap`（含 6 个内部类）、`SimpleArrayMap` 和
`IndexBasedArrayIterator`。`d`、`d$a` 和保留 ABI 的 `ParcelableListSlice`/匿名
`Creator` 与 RikkaX ParcelableList 的 64 KiB Binder 分片实现逐结构吻合；`i1`、
`j1`、`k1` 则对应 AndroidX VersionedParcelable 1.1.x。具体版本的可判定边界见下文，
这些类身份结论不再是仅凭“看起来相似”的命名。

版本号证据必须和类身份分开。ParcelableList 1.0.0、2.0.0、2.0.1 的三个核心
Java 文件内容完全相同，因此 DEX 不能单独证明用了哪一个 artifact；仓库固定保存
2.0.1 `release-sources` 作为可重复样本。VersionedParcelable 1.1.0 和 1.1.1 的整个
sources jar 字节相同，DEX 只能证明 1.1.x 源码身份；依赖解析倾向 1.1.1，所以保存
1.1.1，但这不是由 DEX 唯一确定的版本号。

| 状态 | 含义 |
| --- | --- |
| `ABI` | 名称/描述符在 DEX 中保留，native 或 Parcelable ABI 可直接验证 |
| `HISTORICAL` | v24 有同职责同结构类，但仍不能证明 v29 私有名称完全相同 |
| `SEMANTIC` | 由 v29 类型、调用点和数据流确定的可维护名称 |
| `LIBRARY` | AndroidX、HiddenApiBypass、RikkaX 等依赖代码的源码身份识别 |
| `GENERATED` | D8/R8 生成的 lambda 或 API outline，本来就未必有独立源文件 |
| `MERGED` | R8 把多个源类横向合并，不能诚实地还原成单一“原始类” |

## ABI 名称不能实际重命名

下面这些名称必须继续存在于最终 DEX；mapping 里的重命名只是反编译器显示层：

```text
rikka.storageisolation.SystemProcess
rikka.storageisolation.SystemProcess.main([Ljava/lang/String;)V
rikka.storageisolation.SystemProcess.execTransact(IJJI)Z
rikka.storageisolation.MediaProviderProcess
rikka.storageisolation.DownloadProviderProcess
rikka.storageisolation.ModulePackageConfig
rikka.parcelablelist.ParcelableListSlice
```

因此，真正集成时应保留这些入口，给私有混淆类逐步换成语义实现；不要直接把
`recovered-r8.map` 当成可用于重新混淆发布包的原始 mapping。

可用较新的 JADX 读取语义映射：

```sh
jadx \
  --mappings-path reconstruction/v29-java/mapping/recovered-r8.map \
  --mappings-mode read \
  -d out/v29-readable main.dex
```

## 已人工清理的关键代码

`ModulePackageConfig` 的 Parcel 顺序是逐条从 smali 验证的：

```text
String packageName
int uid
int targetSdkVersion
int flags
String targetPath
ArrayList<String> accessibleFolders
ArraySet<Pair<String,String>> mounts
ArraySet<Pair<String,String>> observers
```

`SystemServerBridge` 保留 `0x5f5f5352` / `__SR` 的 action 1–8、只有 action 2
允许非 root、action 7/8 清除 Binder identity 后查询包列表等行为。请求类型保留
API 26/30/31 的参数形态和 DEX 中实际被读取的字段。

ParcelableList 的最接近原始形式不是 `src/main/java` 里便于单独编译的 DEX 规范化
版本，而是 `vendor/parcelablelist-2.0.1/src/` 中逐字提取的官方源码。后者保留原泛型
抽象层、匿名 Binder、注释与 64 KiB 分片实现；前者继续作为与当前 DEX 形态贴近的
可编译适配代码。VersionedParcelable 同理，官方完整源码放在对应 vendor 目录，
没有把被 R8 删除的类强行伪装成发布 DEX 中仍存在。

为了得到合法 Java，少数优化后 DEX 形态必须规范化：

- DEX 可以把只在某条构造路径显式写入、其他路径保持默认 `null` 的字段标为
  `final`；Java 源码不能这样表达，`QueryRequest`/`UpdateRequest` 中相应字段使用
  非 `final`。
- R8 把 `LazyServiceBinder.Factory` 的唯一实现特化成 `IPackageManager`，人工源码
  恢复了它的单方法工厂接口。
- DEX 类 `g` 同时含 AndroidX 空数组、模块版本和存储路径工具，明确记为
  `MergedRuntimeState`，不猜测一个不存在的原始单文件。
- 日志调用不是 Binder/Parcel ABI；bridge 源码只保留必要警告，未追求每条发布版
  优化后日志指令相同。

v29 的 `LazyServiceBinder.transact` 在 `DeadObjectException` 后重新连接，却仍通过旧
局部 Binder 重试。人工源码暂时保留此行为并加了注释，避免在“恢复”阶段偷偷改变
运行逻辑；后续修复应单独做设备回归。

## 验证与编译边界

运行不需要网络的结构检查：

```sh
./reconstruction/v29-java/verify.sh
```

它检查每个 mapping 目标都确实存在于 112-class smali 基线、名称无重复、关键 ABI
未被改名，并核对配置 Parcel 读取顺序。

当前 semantic 台账覆盖 94/112 个 class definition；其中 2 个是补入台账的
`ParcelableListSlice`（保留 ABI）及其匿名 `Creator`（上游库身份），因而早期 92 的
审计计数已更新为 94。
当前 status 计数为 `ABI=6`、`GENERATED=11`、`HISTORICAL=3`、`LIBRARY=24`、
`MERGED=1`、`SEMANTIC=49`；职责置信度计数为 `certain=73`、`high=20`、`medium=1`。

这些 Android adapter 不能只用桌面 JDK 编译，因为普通公开 `android.jar` 不包含
`IContentProvider`、`IPackageManager`、`ParceledListSlice`、隐藏的 `Parcel.obtain(long)`
等接口；API 31/33 签名还需要对应版本的 hidden-API compile stubs。v24 的
`recovery/upstream-v24/inject-stub` 可作起点，但必须补齐 v29 的 API 31/33 签名，
不能为了让 javac 通过而换成不兼容的公开接口。

如果已有 API 33 的 Robolectric `android-all`（或等价的完整 framework compile
jar），可以执行纯编译检查：

```sh
./reconstruction/v29-java/compile-check.sh /path/to/android-all-api33.jar
```

`compile-stubs/android/content/IContentProvider.java` 只合并 v29 实际引用的 API
26/30/31 `query` 签名，绝不能被打进最终 DEX。它解决的是单一 platform jar 无法同时
暴露三代隐藏签名的问题，不参与运行时实现。

不依赖 Android 的路径、flag 和 bridge 常量已经在 `reconstruction/core` 提供主机
编译测试：

```sh
./reconstruction/core/test.sh
```

最终的等价性验证仍应是：hidden-API stubs 编译、R8/D8 生成 DEX、与 smali 对照
关键方法，再在 API 26/30/31/33 设备上跑 Binder 和 provider 回归。

三个 provider 关键方法可独立验证：

```sh
./reconstruction/v29-java/provider-recovery/verify.sh
```
