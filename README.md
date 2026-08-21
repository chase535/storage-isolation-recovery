# Storage Isolation v29

这是一个按标准 Gradle 多模块方式整理、可从源码构建的 Storage Isolation v29
Java/C++ 工程。安装包中的 `main.dex`、四个 ABI 的 Zygisk 库和 starter 都由当前
源码生成，仓库不再保存或回退到预编译 DEX/ELF。

## 项目结构

```text
core/             纯 Java 路径、配置和 provider 策略
runtime/          可读的 Android Binder、Parcelable 与运行时适配层
inject/           注入进程入口、Binder/provider hook 与发布 DEX 源码
platform-stubs/   仅用于编译的 hidden API 签名，不进入运行产物
native/           Zygisk/companion、JNI/Binder/path hook、starter 与主机测试
module/           从源码汇总 DEX/四 ABI ELF 的确定性 Magisk ZIP 构建
```

旧的 JADX、Smali、反汇编、映射表、历史源码镜像和取证脚本不属于正常工程源码，
已经从当前项目树移除。

## 构建

需要：

- JDK 26（CI 固定使用 Temurin 26.0.2+10）；
- 用于主机测试的 CMake 和支持 C++20 的编译器；
- Android SDK Platform 35、Build Tools 35.0.0、SDK CMake 3.22.1、NDK
  27.2.12479018；
- `ANDROID_SDK_ROOT`，或在 `local.properties` 中设置 `sdk.dir`。

版本及 Build Tools 优化器/平台 JAR 校验值均记录在
[`gradle.properties`](gradle.properties)。例如可通过 `sdkmanager` 安装 Android
工具链：

```sh
sdkmanager \
  'platforms;android-35' \
  'build-tools;35.0.0' \
  'cmake;3.22.1' \
  'ndk;27.2.12479018'
```

然后执行：

```sh
./gradlew clean check :module:assemble
```

输出位于：

```text
module/build/distributions/storage-isolation-zygisk-v29.0.1.zip
module/build/distributions/storage-isolation-zygisk-v29.0.1.zip.sha256
```

构建会先运行 Java/JUnit 与主机 C++ 测试，再用固定版本的 R8 对 Java 代码执行
Release 缩减和优化（保留动态 ABI 名称），并用 NDK 的 Release 配置生成
`libstarter.so` 及四 ABI 的 `libstorage-isolation.so`。Release 产物会移除常规状态和
verbose 日志，保留 warning/error 故障诊断。随后会校验 DEX 入口、ELF 架构/导出
符号、ZIP 文件清单和每个文件的 SHA-256。GitHub Actions 安装相同版本的工具链、做
两次干净打包并校验 ZIP 可复现性，然后上传 ZIP 与校验文件。

## 运行时依赖

本仓库已经是可独立检出和从源码构建的增强模块工程，但它不是脱离 Storage
Isolation 应用单独运行的完整产品。安装脚本要求应用侧 server 版本至少为 348；
启动器还会执行该应用安装到 `/data/adb/storage-isolation/bin/daemon-v*` 的 core
daemon。Binder 配置与文件监控事件同样由应用侧服务提供。构建模块无需另一个源码
仓库，实际使用时仍须安装兼容的 Storage Isolation 应用与 core daemon。

## 恢复边界

这是基于可用制品、旧版本源码与 ABI 行为恢复出的逻辑一致实现，不承诺与遗失源码
逐字或逐字节相同。CI 能证明工程在固定工具链下可以完整源码构建；ART/JNI、Binder、
MediaProvider FUSE 和真实文件系统行为仍应在目标 Android 版本与四种 ABI 的设备上
做集成验证后再用于生产环境。

更详细的模块关系见 [`docs/architecture.md`](docs/architecture.md)。

## 权利说明

原项目根目录没有公开许可证，本仓库不擅自附加许可证。请只在你拥有相应权利或已
获得授权的范围内使用、修改和分发。第三方代码的归属见
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
