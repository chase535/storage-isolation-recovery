# DEX ABI 审计工具

`DexAbi.java` 是一个无第三方依赖的 Java 11 单文件工具。它只读取标准 DEX 的
类型、成员和注解元数据，不读取或保存方法指令。规范化结果把 DEX 内部索引转换为
descriptor/member key，因此不会把 item 排序或文件偏移变化误判为 ABI 变化。

当前 oracle 是 [`module/dex-abi-v29.abi`](../../module/dex-abi-v29.abi)。它记录：

- 112 个 class definition、231 个定义字段和 446 个定义方法；
- class access、super class、interface 顺序与 source file；
- static/instance 字段的名称、类型、access 和 DEX static value；
- direct/virtual 方法的名称、prototype 和 access；
- class、field、method 与 parameter annotation，包括 `InnerClass`、
  `EnclosingClass`、`EnclosingMethod`、`MemberClasses` 和 `Signature`。

oracle 只包含上述规范化文本，不包含原 DEX、Smali、code offset 或指令。文件首行的
SHA-256 仅用于标明一次性取证来源，比较时会忽略所有以 `#` 开头的说明行。正常构建
不会读取历史 DEX，也不会把 oracle 作为 R8 输入。

手工审计当前 Java/R8 输出：

```sh
./gradlew :module:verifyDexAbi
```

该任务目前没有挂到 `check`、`assemble` 或发布载荷校验，只用于恢复期间查看差异。
它会先用固定 Android Build Tools 中的 `dexdump -c` 校验生成 DEX，再运行 Java
规范化比较。恢复未达到原始 ABI 时，手工任务按设计返回失败并打印首个差异上下文。

也可以直接运行工具：

```sh
java --source 11 tools/dex-abi/DexAbi.java stats path/to/main.dex
java --source 11 tools/dex-abi/DexAbi.java verify module/dex-abi-v29.abi path/to/main.dex
java --source 11 tools/dex-abi/DexAbi.java snapshot path/to/main.dex current.abi
```

不要用当前构建自动覆盖 oracle。oracle 更新必须先核对来源与差异，避免把恢复回归
直接固化为新的基线。
