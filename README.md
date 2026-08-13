# Storage Isolation v29.0.1 recovery workspace

这个目录把一份仅剩发布包的 Magisk/Zygisk 模块，整理成了可审计、可复现、
也能继续重写的恢复工程。原始文件
`storage-isolation-zygisk-v29.0.1-release.zip` 始终保持不变。

## 先说结论

- 发布包本身完整；所有安装期 SHA-256 都可以通过。
- 发布包里的 Java DEX 没有加壳，已经恢复为 smali，并生成了只读的 JADX
  参考源码。
- 94/112 个 DEX 类已有双轨语义/历史映射；四组可识别依赖已换回固定哈希的官方
  sources，三个最复杂的 provider 方法也已从 Smali 逐分支恢复并测试。
- 找到了 RikkaAppsBot 留在 GitLab 的真实历史源码，公开历史截至 v24.0.0；
  仓库保存固定 Git tree 的源码快照，含旧签名配置的完整 bundle 仅在本地留存。
- 本地 ZIP 与官方 v29.0.1 的有效载荷逐字节一致，唯一差异是本地
  `post-fs-data.sh` 末尾多了一条不可达的 `umount` 及相应校验值。
- 官方脚本和本地脚本都有一个确定的拼写错误：`og` 应为 `log`。

这不是“猜一个差不多的实现”。恢复材料按证据强度分成三层：

| 目录 | 用途 | 可信度 |
| --- | --- | --- |
| `recovery/upstream-v24/` | 最后公开提交的固定 Git tree 源码快照 | 原始源码 |
| `recovery/v29-dex/smali/` | 从当前 `main.dex` 无损反汇编得到 | 指令级等价 |
| `recovery/v29-dex/jadx/` | 便于阅读的反编译参考 | 不能直接当源码编译 |
| `reconstruction/v29-java/` | v24 名称、v29 smali 与上游依赖共同恢复的 Java | 关键源码可编译 |
| `recovery/v29-native/` | 原 ELF 元数据、反汇编和固定哈希字符串证据 | 二进制证据 |
| `reconstruction/v29-native/` | Zygisk 协议、参数、路径和 FD 传递的 C++20 重构 | 主机可编译/测试 |
| `module-template/` | 从当前包提取并修正启动脚本的安装模板 | 可重打包 |
| `reconstruction/core/` | 从 v29 指令重写的可单测路径/协议领域逻辑 | 可编译源码 |
| `recovery/recover_native_strings.cpp` | 在沙箱内执行固定哈希 ELF 的字面量解密器 | 分析工具（会执行代码） |

## 最快的使用方式

验证原包：

```sh
./tools/verify-release.sh storage-isolation-zygisk-v29.0.1-release.zip
```

生成只修复启动脚本、其余二进制完全复用原包的版本：

```sh
./tools/repack-release.sh \
  storage-isolation-zygisk-v29.0.1-release.zip \
  out/storage-isolation-zygisk-v29.0.1-recovered.zip
```

执行恢复工程自检：

```sh
./tests/run.sh
```

## 持续集成

GitHub Actions 配置位于 `.github/workflows/ci.yml`。它在固定的 Ubuntu 24.04 与
JDK 17 环境中运行完整 host/provenance 测试，校验固定哈希的 Android framework
编译依赖，随后生成确定性的恢复模块 ZIP 并作为 14 天保留的私有 workflow artifact
上传。Actions 使用最小 `contents: read` 权限，第三方 action 均固定到 commit SHA。

CI 构建的是已验证的 Java/Smali、host C++ 协议层和复用原始四 ABI payload 的模块
ZIP；它不会把仍缺少 ART/JNI、FUSE 与 libc hook 实现的 native 骨架描述成完整的
Android `.so` 源码构建。Android 真机集成仍需另行执行。

## 为什么没有把 JADX 输出叫作“源码”

v29 DEX 经 R8 4.0.52 最终编译；其中的依赖 CF marker 还记录 R8 3.2.10-dev。
原有类名、局部变量名和部分泛型信息已经不可逆。
JADX 还会在复杂 `finally`、隐藏 API 与桥接方法处产生伪 Java。因此：

- `smali` 是精确修改 v29 DEX 的基线；
- `jadx` 只用于理解；
- 语义化重写应从 v24 原始源码迁移，并逐项对照 v29 smali/ABI。

详细协议、类名恢复、已知缺陷和迁移顺序见
[`docs/RECOVERY_REPORT.md`](docs/RECOVERY_REPORT.md)。
清理后的 Java 入口与双轨命名证据见
[`reconstruction/v29-java/README.md`](reconstruction/v29-java/README.md)；native
边界见 [`reconstruction/v29-native/README.md`](reconstruction/v29-native/README.md)。

## 构建边界

历史工程依赖 Android SDK/NDK、已停止服务的 Bintray 仓库、Riru 和完整隐藏 API
桩，不能在一台普通 Linux 主机上原样一键构建。`repack-release.sh` 提供的是当前
v29 发布物的可复现修复路径；源码重编译所需的现代化迁移清单记录在报告中。

## 权利说明

历史仓库根目录没有 LICENSE，GitLab API 也没有声明仓库许可证。本工程因此没有
擅自给恢复代码附加开源许可证。请只在你对原代码拥有相应权利或获得授权的范围内
使用、修改和分发。各第三方目录仍服从它们各自携带的许可证。
