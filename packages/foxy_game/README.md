# foxy_game

Foxy 的纯 Dart 游戏领域包，按两个独立公开入口划分：

- `package:foxy_game/definition.dart`：AzerothCore / 3.3.5a 游戏枚举、标志位、数值范围与动态参数元数据（零第三方运行时依赖，不碰 `dart:io`）。
- `package:foxy_game/asset.dart`：DBC 读写、MPQ 读取与打包、图标提取与路径规则（基于 `warcrafty`、`path` 与 `dart:io`）。

不提供合并总入口，禁止跨包导入 `src/`。实现按子域分别放在 `lib/src/definition/` 与 `lib/src/asset/`。

## 公开入口

### `package:foxy_game/definition.dart`

- 物品、生物、任务、法术、角色初始数据等枚举、标志位与数值定义。
- Condition、SmartScript、GameObject、Disable 参数的含义、选项和引用类型。
- `FlagItem`：位值、标签、分组以及掩码标签展开。
- `IntegerFieldSpec<R>` 及其子类型：数字、枚举、位掩码和引用参数的描述。

该入口仅依赖零第三方运行时依赖的 `package:foxy_i18n/message.dart`，不依赖第三方库、Flutter、资产子模块、数据库或应用状态；`foxy_annotation` 仅导入此入口。参数定义只描述引用的种类，具体组件渲染、引用对象查询和编辑流程由 `foxy` 处理。DBC 表映射 `DbcDefinitions`、多语言字段注册 `DbcLocaleFields` 及 DBC 本地化协议位于 `foxy_core`。

### `package:foxy_game/asset.dart`

| 接口 | 职责 |
| --- | --- |
| `DbcFileReader` | 校验头部容量，按 schema 读取字段值，保留原文件行索引 |
| `DbcFileWriter` | 字段归一化、写入、回读校验、文件复制与替换 |
| `DbcFileException` | DBC 文件读写异常与诊断信息 |
| `MpqFilePacker` | 将已有 DBC 文件打包到 MPQ 的 `DBFilesClient` 目录，支持进度与取消 |
| `GameIconExtractor`、提取 worker 与进度模型、`GameIconPaths` | 图标提取、归档优先级与路径规则 |

`DbcHeaderGuard`、`GameMpqSource` 与 `WarcraftyMpqSource` 属于包内实现细节，不从公共入口导出（仅包内测试直接引用）。

`GameIconExtractor` 和提取 worker 由调用者传入客户端目录与输出目录，保存原始 BLP 文件。`GameIconPaths` 定义运行目录下的 `data/icon/<归一化名称>.blp` 缓存布局与图标名称归一化规则；BLP 解码、图片缓存适配与图标显示位于 `foxy_ui`（该包仅导入 `asset.dart`）。

DBC 接口接收 `warcrafty` 的 `DbcSchema`，不接收应用的数据库表定义。读取结果携带 `index` 和字段名到值的 `values`，写入器按传入记录顺序写文件。`foxy_core` 定义 DBC 表映射和保存原始行序的隐藏列 `__dbc_order`。主应用负责数据库同步、暂存表切换、配置保存和任务编排。

独立导出 MPQ 时，应用先从数据库读取记录并生成 DBC 文件。一键导出时，打包步骤直接复用刚导出的 DBC 目录。`MpqFilePacker` 和图标提取器只处理文件，无需连接数据库。打包按文件名排序，返回已打包文件数。空目录不创建归档，取消时保留原目标并清理临时文件。

## 验证

在本包目录运行：

```sh
dart analyze
dart test
```

- `test/definition/`：通过公开入口验证游戏取值、位掩码、动态参数定义和标签展开。
- `test/asset/`：覆盖 DBC 文件往返、行顺序、字符串和字段类型、头部容量校验、文件替换、MPQ 打包读取及取消。

测试全部纯 Dart 运行，无需 Flutter、游戏客户端或数据库。实体、仓储、DBC 表映射与真实数据库导入导出测试保留在 `foxy/test/`；BLP 解码和图片显示测试保留在 `foxy_ui/test/`。
