# v29.0.1 恢复报告

## 1. 输入与可复现性

原始文件：`storage-isolation-zygisk-v29.0.1-release.zip`

```text
ZIP      849194bba88e6f8f7090a2312957b7f3bd9a85961a13b8c33b842bb79db34d89
main.dex a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9
```

DEX 为版本 035，包含 112 个 class definition；没有壳和 Kotlin metadata。最终 DEX
marker 为 R8 4.0.52；合入依赖还保留一个 R8 3.2.10-dev 的 CF marker。发布包四个
ABI 的 native 文件都能被 ELF 工具正常解析。

官方同名资产的 SHA-256 是
`e9f58672b8d8846389d25f67e478a06c48e4ae6d78e185a35e0797ca713a3d57`。
逐项比较后，除 `post-fs-data.sh` 和它的校验文件外，其余内容全部相同。本地脚本
在 `exec starter` 后附加了不可达的 `umount /data/adb/storage-isolation/.tmp`。

## 2. 找回的历史源码

公开历史仓库：`https://gitlab.com/RikkaAppsBot/storageredirect`

```text
HEAD    3a35193bb6d6619971e8b46711af7d59acfe2fd3
date    2021-03-25
module  v24.0.0 / versionCode 59
```

`recovery/upstream-v24/` 是该提交的干净归档，固定 Git tree 为
`177f41ee70cd5c74fc19119a7145bd853e8986ba`，由 CI 直接重建并校验。

本地取证文件 `recovery/storageredirect-v24-history.bundle` 保存全部 2915 个提交：

```sh
git clone recovery/storageredirect-v24-history.bundle storageredirect-history
```

```text
bundle size    31,989,323 bytes
bundle SHA-256 de554e36ed71fd0c76fbcf392c95d22e0d5df5ee8599bdecd54f4cc367ed0cbc
```

发布前历史扫描发现，bundle 中一个后来删除的早期 `signing.properties` 含非占位签名
配置。因此该 bundle 被明确加入根 `.gitignore`，只作为本地取证材料保存，不上传到
GitHub；当前 v24 快照不含该文件或对应 keystore。若本地 bundle 存在，测试仍会额外
校验其固定哈希、完整历史标记、HEAD 和导出树。

Software Heritage 也留有独立存档：snapshot
`swh:1:snp:3d812550b717fa7106362ab0c75bac23c0ed33e8`，root directory
`177f41ee70cd5c74fc19119a7145bd853e8986ba`。

这个仓库含 Java 注入层、system_server 桥、ContentProvider/Vold hook、native
starter、核心 daemon/server 与 Magisk 模板。它是 v29 重写最可靠的语义基线。

公开仓库只有 `master`，没有 tag、其他分支或 fork。另一个公开模块仓库只保存
v19.6–v25.1.1 二进制。经 GitHub、GitLab、Gitee 和 Software Heritage 交叉查找，
没有发现可验证的 v25–v29 官方源码；一些名称相近的 Next/Xposed 项目是独立重写，
不能冒充本项目后续源码。

## 3. v29 必须保持的 Java/native ABI

native 按固定名称查找：

```text
rikka.storageisolation.SystemProcess.main([Ljava/lang/String;)V
rikka.storageisolation.MediaProviderProcess.main([Ljava/lang/String;)V
rikka.storageisolation.DownloadProviderProcess.main([Ljava/lang/String;)V
rikka.storageisolation.SystemProcess.execTransact(IJJI)Z
```

另外必须保留：

```text
rikka.storageisolation.ModulePackageConfig
rikka.parcelablelist.ParcelableListSlice
```

native 给 system_server 入口传入：

```text
--version-code=89
--version-name=v29.0.1
--variant=zygisk
```

四个顶层入口的职责：

| 入口 | 行为 |
| --- | --- |
| `SystemProcess` | 安装 ServiceManager 代理、system_server 桥和 Vold 保护 |
| `MediaProviderProcess` | 替换发布的 `media` provider Binder |
| `DownloadProviderProcess` | 替换发布的 `downloads` provider Binder |
| `ManagerApplicationProcess` | 设置日志环境；v29 native 未发现直接引用 |

## 4. Binder 协议

### ActivityManager 桥

```text
transaction = 1600082770 = 0x5f5f5352 = "__SR"
descriptor  = android.app.IActivityManager
```

数据先写 `action:int`：

| action | 调用权限 | 作用 |
| ---: | --- | --- |
| 1 | UID 0 | 保存核心服务 Binder并注册死亡回调 |
| 2 | 任意 | ready 后返回核心服务 Binder |
| 3 | UID 0 | 标记核心服务 ready |
| 4 | UID 0 | `uid:int, enabled:byte`，增删隔离 UID |
| 5 | UID 0 | 批量加入 `int[]` UID |
| 6 | UID 0 | 返回版本名、版本号、variant |
| 7 | UID 0 | 以 root 查询 installed packages |
| 8 | UID 0 | 以 root 查询 installed applications |

native 只在事务号为 `__SR` 时转入 `SystemProcess.execTransact`。Java 方法使用隐藏的
`Parcel.obtain(long)` 包装 native Parcel 指针。

### 核心服务与回调

```text
core descriptor     moe.shizuku.redirectstorage.IService
callback descriptor rikka.storageisolation.IStorageIsolationApplication
```

关键事务：

| code | 方向/内容 |
| ---: | --- |
| 10001 | module -> core，文件或 provider 事件 |
| 10004 | system_server -> core，包变化事件 |
| 20002 | provider -> core，注册配置回调 Binder |

原生进程配置查询使用当前事务 `10005`（不能照抄 v24 的旧 `10002`）：先写
versionCode 89、packageName、processName，返回 `String[]` 开关。native FUSE/
MediaProvider 路径还使用 one-way 事务 `10006`；其完整字段顺序仅凭扁平化控制流无法
可靠命名，重写前应与核心服务端一起抓 Parcel 验证。

回调事务 2 下发全部配置，事务 4 增量更新配置。配置以 UID 的十进制字符串为 key。
核心 Binder 死亡时清空缓存并在一秒后重连。

## 5. `ModulePackageConfig` 精确 Parcel 格式

字段顺序不能改变：

```text
String packageName
int    uid
int    targetSdkVersion
int    flags
String targetPath
ArrayList<String> accessibleFolders
ArraySet<Pair<String,String>> mounts
ArraySet<Pair<String,String>> observers
```

两个 Pair 集合都按 `size:int` 后跟若干 `first:String, second:String` 编码；`-1`
表示 null。DEX 只把 `(flags & 0x800) != 0` 的项目当作增强隔离配置。

## 6. 进程与 provider 流程

```text
Zygisk pre-specialize
  -> 识别 system_server / media provider / downloads provider
  -> 从 companion 接收只读 main.dex FD
  -> app 进程向 ActivityManager 的 __SR 桥请求核心服务
  -> core 返回开关：隔离、provider hook、文件监视、rename 修复
  -> post-specialize 加载对应 Java 入口
```

system_server 等待这些服务发布：`package`、`user`、`activity`、`appops`、
`mount`、`input`、`launcherapps`，API 30+ 还包括 `permissionmgr`。对 `vold` 的
`remountUid` 调用，如果 UID 在隔离集合中则直接跳过。

MediaProvider 对 insert/update/query/delete 做路径允许、重定向和结果过滤；
DownloadProvider 主要重写插入值的 `hint` 文件 URI，并在查询结果中隐藏内部映射路径。
完整指令级实现位于 `recovery/v29-dex/smali/`。

Zygisk native 注册的 API 是 v2。companion 使用本机端序 int 和 SCM_RIGHTS：command
1 返回只读 main.dex FD 与 size；command 2 接收 UID，并用
`/data/adb/storage-isolation/.tmp/<uid>` 是否存在回答该 UID 是否启用。DEX 入口参数由
system_server 收到 `--version-code=89 --version-name=v29.0.1 --variant=zygisk`。

模块本身不执行真正的 namespace bind mount；隔离由 Storage Isolation app 安装的
`/data/adb/storage-isolation/bin/daemon-vN` 完成。starter 重建 `.tmp` 为 mode 0755 的
tmpfs、等待 zygote/zygote64、选择最大版本 daemon，然后以 `--from-zygisk` exec。
因此单独安装模块 ZIP、但没有匹配的 app 核心服务，设计上就不会工作。

## 7. 建议的语义类名

| 混淆名 | 恢复名 |
| --- | --- |
| `u0` | `ServiceManagerHook` |
| `h0` / `g0` | `ForwardingBinder` / `InterceptableBinder` |
| `a` / `b` | `ActivityManagerInterceptor` / `ActivityManagerBinderHook` |
| `n` / `s` | `ContentProviderFacade` / `ContentProviderBinderHook` |
| `o` / `q` / `r` | `ContentProviderStubApi26/30/31` |
| `q0` / `v` | `MediaProviderInterceptor` / `DownloadProviderInterceptor` |
| `d1` | `ConfigServiceClient` |
| `j0` | `StorageIsolationApplicationStub` |
| `a1` | `SystemServerBridge` |
| `l1` / `m1` | `VoldInterceptor` / `VoldBinderHook` |
| `t0` | `NativeParcelCompat` |

重命名时先保留旧类的薄兼容入口，等 native 和 Parcelable ABI 一起迁移后再删除。

## 8. 已确认缺陷

恢复版默认只修复前两项，因为它们是安装脚本级确定错误：

1. `og -p w ...` 是拼写错误；最小修复是 `log -p w ...`，不擅自改变日志等级。
2. `exec starter` 之后的 `umount` 永远不会运行；已删除，不假装它能清理资源。
3. DownloadProvider 的日志标签误写成 `SRMediaProvider`。
4. API 26/30 的 `update()` 缺少拦截注解，API 31 才有。
5. Binder 死亡重试路径重新获取 Binder 后，仍可能调用旧的局部引用。
6. 旧 native 的可变参数 open hook 无条件读取 mode 有未定义行为；重写时只在
   `O_CREAT` 或需要 mode 的 `O_TMPFILE` 情况读取第三参数。

3–6 会改变运行行为，源码迁移时应分别建立设备回归测试后再修。
其中官方 v29.0.1 ZIP 也含第 1 项的 `og`，所以 `log` 是明确但有意的修复；官方 ZIP
不含本地包追加的第 2 项，因此删除 `umount` 同时有官方原字节作旁证。

## 9. v24 到 v29 的可验证变化

- v25 重做 MediaStore 路径处理，加入不可访问目录拒绝、provider 文件监视、
  `GROUP BY` 注入兼容、isolated app 事件和 Android 12 适配。
- v26 加入 Zygisk；加入 OnePlus/OPPO DownloadManager 兼容和 Android 11
  MediaStore export rule 处理。
- v27 在没有 sdcardfs 的系统恢复跨应用目录访问，并减少 provider 误拦截。
- v28.1 开始清理 `DISPLAY_NAME`、`RELATIVE_PATH` 中的危险路径片段。
- v28.2 到 v29 把核心服务最低版本从 345 提升到 348。DEX 的实质变化集中在配置
  服务连接：删除专用 HandlerThread，改用 main looper；provider 发布后才连接；
  Binder 死亡重连增加空值保护并清配置；反射代理解包真实 target exception。
- v29 的 Zygisk/Riru `main.dex` 完全相同。四 ABI native 均有变化，starter 新增
  mount/umount/mkdir/readlink/unlink 等依赖；导入表只能证明职责变化，不能单独证明
  每个控制流细节。

## 10. 可维护迁移顺序

1. 先从 `upstream-v24/inject` 恢复有意义的类名和单元边界。
2. 将包名迁至 `rikka.storageisolation`，保留上面的六个 ABI 类/方法。
3. 以 v29 smali 校正 `__SR` action 1–8、ParcelableListSlice 和配置回调。
4. 分别移植 API 26、30、31 ContentProvider 调用签名，不用普通 SDK 的公开桩替代。
5. 从历史 Riru native 代码和同作者 Sui 的 Zygisk 入口迁移 companion、DEX loader、
   Binder execTransact hook；不要在 `postAppSpecialize` 做 mount namespace 改动。
6. 最后才替换发布包中的 native 预编译件，并在 API 23/26/29/30/31/33 的真机或
   emulator 上做测试。

`reconstruction/core` 已把配置 flag、桥协议、路径边界、MediaProvider 和
DownloadProvider 的核心决策写成 Java 8 可编译代码，并配有主机测试。它刻意不引用
Android hidden API；迁移时让 ContentProvider adapter 把 `ContentValues` 转成
`Request`，再把 `PolicyDecision` 写回即可。

`reconstruction/v29-java` 进一步提供了 94/112 个 DEX class definition 的双轨映射
（v24 历史名与 clean 语义名分开）和 14 个清理后的关键 Java 文件；它们已使用 API 33
`android-all` 加隐藏 `IContentProvider` 编译桩通过编译检查。能从依赖指纹唯一或源码
等价恢复的类直接采用带许可证和固定哈希的官方 sources，而不是手抄 JADX。
当前固定的上游源码为 HiddenApiBypass 4.3、AndroidX Collection 1.2.0、RikkaX
ParcelableList（核心源码在 1.0.0/2.0.0/2.0.1 相同）和 AndroidX
VersionedParcelable 1.1.x（1.1.0/1.1.1 sources jar 相同）。
另外，JADX 控制流失败的 MediaProvider `q0.g`、query `q0.d/q0.h` 和
DownloadProvider `v.f` 已在 `reconstruction/v29-java/provider-recovery/` 按 Smali
逐分支恢复为 host 可编译策略，并由固定 Smali 哈希与 78 个断言约束；Android
`ContentValues`/`Bundle`/Cursor 只保留为薄适配层。

`reconstruction/v29-native` 已恢复 Zygisk v2 companion 协议、参数解析、路径规则和
`SCM_RIGHTS` FD 传递，并通过 GCC、`-Werror`、ASan/UBSan 与真实 Unix FD 往返测试；
ART/JNI、FUSE、libc hook 仍是明确的未完成 Android 层，不能把主机测试等同于真机可用。

历史工程使用 AGP 4.1.3、Gradle 6.7、NDK 20/21，并引用已下线的 Bintray 和自定义
Hikari toolchain；直接执行旧 `gradlew` 不是可靠构建路径。应先迁移依赖和 hidden API
stubs，再谈完全源码重编译。
