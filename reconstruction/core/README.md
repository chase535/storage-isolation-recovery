# Testable v29 domain rewrite

这个目录把 v29 DEX 中最容易因反编译器失真、也最适合单元测试的规则写成了纯 Java：

- Binder action/transaction 常量；
- 配置 flag 合并与 callback transaction 2/4 reducer；
- 路径边界和文件名清理；
- DownloadProvider `hint` 重写；
- MediaStore URI code 的默认目录映射；
- MediaProvider insert/update 的允许、拒绝和 observer 重定向。

代码不依赖 Android SDK，可用 JDK 直接执行：

```sh
./reconstruction/core/test.sh
```

它是 Android hook 层的可测试“领域内核”，不是拿来替换 `main.dex` 的独立 DEX。
真实 Binder、`ContentValues`、`Uri`、Cursor 和 hidden API 适配仍以
`recovery/v29-dex/smali` 为权威。这样拆分可以先验证路径策略，再连接容易随 Android
版本变化的 framework 接口。

路径比较的默认实现固定 `Locale.ENGLISH`，这是对 v29 无参数 `toLowerCase()` 的稳定性
修正；`startsWithIgnoreCaseV29` 与土耳其语回归用例单独保留原行为边界，避免把修正
误写成字节级等价恢复。
