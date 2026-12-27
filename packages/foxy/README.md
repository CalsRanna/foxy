# foxy

Foxy 桌面主应用包（Flutter），面向 AzerothCore 3.3.5a 数据库、DBC 与 MPQ 资源的图形化编辑工具。

## 分区目录

源码按 `app/`、`shared/`、`feature/` 三个顶层分区组织：

- `lib/app/`：应用外壳、装配与全局目录，包括路由表、表/深链路由解析器（`RouteResolver`）与侧栏菜单（`router/`）、生成式功能目录、外键关系图谱（`ReferenceGraph`）、快捷键注册表（`FoxyShortcut`）、设置项枚举与表中文显示名（`catalog/`）、分区依赖装配（`di/`）与根壳（`foxy_app.dart`）；显示主题、配色方案与系统字体应用在 `foxy_ui`。
- `lib/shared/`：跨功能复用的应用侧基础设施与 UI，包括字段控制器与分页版本混入（`form/`）、全局状态（`state/`）、窗口/字体/更新器适配（`platform/`）及通用弹窗、表单作用域、实体/枚举/标志位/本地化选择器与 Markdown（`ui/`）。
- `lib/feature/`：按业务域内聚的功能模块：
  - `shell/`：首次引导、主外壳、工作台、更多与设置页。
  - `agent/`：「博学者」对话界面、详情记录上下文挂载、会话存储、角色库字段语义、只读工具与用例。
  - `integrity/`：反向引用查询（Where Used）与数据一致性工具。
  - `data_sync/`：DBC 导入导出、MPQ 打包、一键联合导出与图标提取工作流及后台 worker。
  - `activity_log/`：活动日志详情 Diff、SQL 补丁导出与事务回滚。
  - [`game_data/semantics/`](lib/feature/game_data/semantics/game_data_field_semantics.dart) 维护引用图、活动日志和博学者共用的游戏数据字段语义注册表。
  - `game_data/<domain>/`：9 个游戏数据业务域（`creature`/`dialogue`/`item`/`loot`/`quest`/`reference`/`rule`/`spell`/`world`），各域内聚 `entity/`、`repository/`、`view_model/`、`use_case/`、`semantics/`、`picker/`、`page/`。

完整说明、架构图与构建流程见仓库根 [README.md](../../README.md)、[CONVENTIONS.md](../../CONVENTIONS.md) 与 [doc/architecture.md](../../doc/architecture.md)。

## 验证

```sh
dart run build_runner build
dart analyze
flutter test
```
