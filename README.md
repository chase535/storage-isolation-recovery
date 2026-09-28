# Storage Isolation v29

这是一个按标准 Gradle 多模块方式整理、可从源码构建的 Storage Isolation v29
Java/C++ 工程。安装包中的 `main.dex`、四个 ABI 的 Zygisk 库和 starter 都由当前
源码生成，仓库不再保存或回退到预编译 DEX/ELF。

## 项目结构

```text
runtime/          可读的 Android Binder、Parcelable 与运行时适配层
inject/           注入进程入口、Binder/provider hook 与发布 DEX 源码
platform-stubs/   仅用于编译的 hidden API 签名，不进入运行产物
native/           Zygisk/companion、JNI/Binder/path hook、starter 与主机测试
module/           从源码汇总 DEX/四 ABI ELF 的确定性 Magisk ZIP 构建
```

旧的 JADX、Smali、反汇编、历史源码镜像和取证脚本不属于正常工程源码，
已经从当前项目树移除。`inject` 内的文件、类型、字段和方法均使用真实职责命名，
不再把 `a.java`、`a1.java` 一类发布版混淆名当作源码名。
`module/r8-v29-release.map` 仅在 Release 构建时把这些语义名称映射回原 DEX ABI；
它不包含字节码指令或实现逻辑。

## 构建

需要：

- JDK 26
- 用于主机测试的 CMake 和支持 C++20 的编译器；
- Android SDK Platform 37.0、Build Tools 35.0.0、SDK CMake 3.22.1、原发布版所用的
  NDK 23.1.7779620（r23b）；
- `ANDROID_SDK_ROOT`，或在 `local.properties` 中设置 `sdk.dir`。

版本、原版 R8 4.0.52、Build Tools 和平台 JAR 校验值均记录在
[`gradle.properties`](gradle.properties)。例如可通过 `sdkmanager` 安装 Android
工具链：

```sh
sdkmanager \
  'platforms;android-37.0' \
  'build-tools;35.0.0' \
  'cmake;3.22.1' \
  'ndk;23.1.7779620'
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

构建会先运行 Java/JUnit 与主机 C++ 测试，再从 R8 官方仓库取得经过 SHA-256
验证的 4.0.52，并按原版 compatibility 模式对纯 Java 代码执行 Release 缩减和优化
（保留动态 ABI 名称）。JDK 26 添加、旧 R8 无法读取的可选参数元数据会在 R8 输入
JAR 中以纯 Java class-file 转换移除，不改变方法描述符或字节码逻辑。随后用 NDK 的
Release 配置生成
`libstarter.so` 及四 ABI 的 `libstorage-isolation.so`。Release 产物会关闭 native
调试日志和 xHook 内部日志。随后会校验 DEX 入口、ELF 架构/导出、64 位 ELF 的 16 KiB
`PT_LOAD` 对齐、ZIP 文件清单和每个文件的 SHA-256。GitHub Actions 在现有
`check` 中验证 API 30-37 的 hidden-ABI 契约；Android 17/API 37 同时固定官方
SDK Platform 37.0 revision 2，并对照正式发布的 `android-17.0.0_r1` AOSP 接口。
主构建使用相同固定工具链、做
两次干净打包并校验 ZIP 可复现性，然后上传 ZIP 与校验文件。

## Android 兼容范围

最低安装与构建 API 均为 Android 11（API 30），Android 10 及以下不再支持。当前验证
范围是 Android 11-17（API 30-37）。可复现 Release 构建固定使用正式发布、
并已校验哈希的 API 37 `android.jar`；hidden ABI 另按正式 AOSP release 契约验证。
Native 模块使用官方 Zygisk API v5，并以 Zygisk Next 1.5.0-843 的标准 Zygisk
模块加载路径作为兼容目标；没有复制其另行提供、仍处于草案阶段的闭源扩展 API。
`compileSdk` 只决定编译时可见的公开 API，不限制 DEX 在较新系统上加载。模块 ZIP
不是 APK、没有
`AndroidManifest.xml`，因此不存在可设置的模块 `targetSdk`；注入后适用的是宿主
系统进程或应用的 target SDK 行为，代码按运行时 API level 选择 Binder 与
MediaProvider ABI。

逐版本 ABI、SDK 验证方式和真机验证边界见
[`docs/ANDROID_COMPATIBILITY.md`](docs/ANDROID_COMPATIBILITY.md)。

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

更详细的模块关系见 [`docs/architecture.md`](docs/architecture.md)，AndroidX 源码版本
与校验信息见 [`docs/ANDROIDX_SOURCE_PROVENANCE.md`](docs/ANDROIDX_SOURCE_PROVENANCE.md)。

## 权利说明

原项目根目录没有公开许可证，本仓库不擅自附加许可证。请只在你拥有相应权利或已
获得授权的范围内使用、修改和分发。第三方代码的归属见
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
