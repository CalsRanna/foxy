# foxy

Foxy 桌面主应用包（Flutter），面向 AzerothCore 3.3.5a 数据库、DBC 与 MPQ 资源的图形化编辑工具。

## 分层目录

- `lib/entity/`：数据库表实体、列表 DTO 与复合主键（由 `@FoxyFullEntity` / `@FoxyBriefEntity` 生成）。
- `lib/model/`：跨层纯数据协议（DBC 本地化、选择器模型、任务进度、主题等）。
- `lib/constant/`：DBC 表映射、多语言字段注册表、共享表中文显示名与生成的 Agent 字段语义表（含动态条件列语义）。
- `lib/infrastructure/`：数据库、配置、日志、字体、更新、窗口、迁移与 DBC/MPQ worker。
- `lib/repository/`：单表物理仓储（由 `@FoxyRepository` 生成查询与写操作）。
- `lib/use_case/`：跨表事务编排、导入导出、活动日志与 Agent 只读数据源（无响应式 `Signal` 状态）。
- `lib/view_model/`：页面与工作流状态管理（`signals`）。
- `lib/router/`：路由表、侧边栏菜单、集中快捷键注册表（`FoxyShortcut`）、生成式功能目录（`FoxyFeatureCatalog`）与博学者导航/表覆盖工具。
- `lib/widget/` 与 `lib/page/`：业务组件与功能页面。

完整说明、架构图与构建流程见仓库根 [README.md](../../README.md)、[CONVENTIONS.md](../../CONVENTIONS.md) 与 [doc/architecture.md](../../doc/architecture.md)。

## 验证

```sh
dart run build_runner build
dart analyze
flutter test
```
