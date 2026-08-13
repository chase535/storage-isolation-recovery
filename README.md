# Storage Isolation v29

这是一个按标准 Gradle 多模块方式整理的 Storage Isolation v29 Java/C++ 工程。

## 项目结构

```text
core/             纯 Java 路径、配置和 provider 策略
runtime/          Android Binder、Parcelable 与运行时适配代码
platform-stubs/   仅用于编译的 hidden API 签名，不进入运行产物
native/           CMake 管理的 C++20 协议层及主机测试
module/           Magisk 模板、固定哈希 prebuilt 与确定性 ZIP 构建
```

旧的 JADX、Smali、反汇编、映射表、历史源码镜像和取证脚本不属于正常工程源码，
已经从当前项目树移除。

## 构建

需要 JDK 17、CMake 和支持 C++20 的编译器：

```sh
./gradlew clean check :module:assemble
```

输出位于：

```text
module/build/distributions/storage-isolation-zygisk-v29.0.1.zip
module/build/distributions/storage-isolation-zygisk-v29.0.1.zip.sha256
```

GitHub Actions 会执行相同的 Gradle/JUnit/CMake 构建，并上传模块 ZIP。

## 当前边界

`runtime` 是可编译、可检查的 Java 实现，但尚未包含发布 DEX 的全部进程入口和
provider hook；`native` 也尚未包含完整 ART/JNI、FUSE 与 libc hook。因此可安装模块
暂时使用 `module/src/main/prebuilt/` 中经过固定 SHA-256 校验的 `main.dex` 和四 ABI
native 库。构建不会把这些文件伪装成由不完整源码重新生成。

更详细的模块关系见 [`docs/architecture.md`](docs/architecture.md)。

## 权利说明

原项目根目录没有公开许可证，本仓库不擅自附加许可证。请只在你拥有相应权利或已
获得授权的范围内使用、修改和分发。第三方代码的归属见
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
