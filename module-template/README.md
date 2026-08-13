# Recovered module template

这里的安装脚本取自用户提供的 v29.0.1 ZIP。`post-fs-data.sh` 做了两个确定性修复：

- `og` 改为 `log`（官方发布包也保留了 `og`，这是有意修错，不是恢复官方字节）；
- 删除 `exec starter` 之后永远不可达的 `umount`（官方包没有这条，本项同时恢复官方
  脚本字节）。

`tools/repack-release.sh` 会从原 ZIP 复用 `main.dex`、四 ABI native payload 与原始
安装器。未变化的 16 个校验文件保持原字节，只重算启动脚本自己的 SHA-256，所以
输出与输入恰好只有两个 entry 内容不同。脚本固定时区、locale 和 umask，并通过临时
文件原子替换输出；它不会在原 ZIP 上原地写入。
