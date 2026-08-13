# 名称证据说明

`class-map.tsv` 的 `role_confidence` 只表示“这个类的职责判断有多可靠”，不表示
`recovered_name` 一定是 v29 作者当时写下的原始 identifier。

这两个问题必须分开：

1. **职责是否确定**：例如 `u0` 确定会替换 `ServiceManager.sServiceManager`，所以
   `ServiceManagerHook` 的 role confidence 是 `certain`。
2. **原拼写是否确定**：没有 v29 `mapping.txt`，无法证明它当时叫
   `ServiceManagerHook`、`ServiceManagerProxy` 或其他私有名。

原 identifier 的可恢复状态按 `status` 解读：

| status | 原 identifier 能否确认 |
| --- | --- |
| `ABI` | 能；DEX/native 保留了完整名字 |
| `HISTORICAL` | 只能确认 v24 的名字，不能自动外推到 v29 |
| `SEMANTIC` | 不能；是根据 v29 行为选出的可维护新名字 |
| `LIBRARY` | 上游类身份与源码可确认；若多个 artifact 版本源码相同，只能确认版本族。R8 仍可能 relocate/shrink/inline，不能声称 DEX 与源码逐字相同 |
| `GENERATED` | 没有稳定原名；它是编译器生成物 |
| `MERGED` | 不存在唯一原名；一个 DEX 类混入了多个源类职责 |

三份映射用途不同：

- `class-map.tsv`：证据台账，优先看它；
- `recovered-r8.map`：当前 clean semantic names，适合继续维护；
- `historical-v24-r8.map`：只列出结构直接对应的 v24 名称，用来阅读演化历史，
  **不能**冒充遗失的 v29 mapping。

当前台账覆盖 94 个 class definition；smali 总数为 112。94 包含后来补入的
`rikka.parcelablelist.ParcelableListSlice`（保留 ABI）和它的匿名 `Creator`（已确认
上游库身份），所以比早期审计草案中的 92 多 2。剩余 18 个主要是已经保留名称的
AndroidX/lifecycle 类，没有为了凑数重复映射。
