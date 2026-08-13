# v29 DEX 恢复件

- `smali/`：baksmali 从当前 `main.dex` 生成的 112 个 class definition，是修改与
  回编译时的权威基线。
- `jadx/`：JADX 生成的阅读参考。它包含无效 Java 片段，不能直接编译，也不应被
  描述为原始源码。

原 DEX SHA-256：
`a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9`。

先执行 `tools/verify-dex-provenance.sh` 可从固定哈希原 ZIP 重新反汇编并与这里完整
比较。`tools/verify-smali-roundtrip.sh` 则会用固定 SHA-256 的 smali 3.0.9
依赖完成 `smali -> dex -> smali`，并要求 112 个类的指令和元数据逐行相同。重建
DEX 的整体哈希不会相同，因为反汇编格式不保存 DEX item 的原始排列顺序；这不是
控制流差异。

入口 ABI 和语义映射见 `../../docs/RECOVERY_REPORT.md`。
