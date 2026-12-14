# 反向引用查询与数据一致性体检设计提案

> 状态：共享底座与方案一（Where Used）已在 `v1.5.0` 落地；方案二（数据一致性体检）规划于 `v1.5.1`

随着 Foxy 已覆盖近 50 张世界库与 DBC 核心表，日常魔改中逐渐出现两个跨模块痛点：

1. 修改或删除某条基础记录（物品、法术、生物、任务、刷新池、阵营等）前，无法快速确认**哪些表正在引用它**；
2. 批量调整掉落、任务、事件或同步 DBC 后，缺乏自动化手段提前发现**悬空外键、概率越界、循环引用与 DBC 缺失**等会导致服务端报错或客户端异常的问题。

本文记录**反向引用查询（Where Used）**与**数据一致性体检（Data Integrity Check）**两项能力的设计思路、边界约束与待决策项，供后续评估排期。

---

## 一、共享底座：外键关系图谱与路由解析

两项能力共同依赖两份元信息，均可以复用现有代码，无需另行维护手工大表：

1. **外键关系图谱（反向索引）**
   - `packages/foxy/lib/feature/agent/semantics/agent_field_semantics.g.dart` 已通过 `@FoxyFieldMeaning` 代码生成沉淀了静态与条件跨表引用边。
   - 只读索引服务 `ReferenceGraph`（`packages/foxy/lib/app/catalog/reference_graph.dart`）按目标 `(table, column)` 聚合所有指向它的 `(sourceTable, sourceColumn, fieldLabel)`，自动随新模块演进保持同步。
   - 对条件列（如 `conditions`、`smart_scripts`、`*_loot_template`）与带符号/取反外键（如 `game_event_creature.eventEntry`、`spell_group.spell_id`）在图谱中按 `ReferenceMatchMode`（`exact` / `signed` / `negated`）与条件分支规则统一建模。

2. **表与主键 → 详情页路由解析器**
   - 复用 `TableDisplayNames.of(...)` 获取表中文名。
   - `RouteResolver`（`packages/foxy/lib/app/router/route_resolver.dart`，配合 `foxy_routes` 生成的 `route_resolver.routes.g.dart`）建立「物理表名 + 主键值 / `foxy://` 深链 → `PageRouteInfo` + `RouterMenu`」映射，支持点击命中记录后一键跳转至对应详情页（子表与 `*_locale` 表回退到所属父表详情页）。

---

## 二、方案一：反向引用查询（Where Used，已在 `v1.5.0` 实现）

### 目标
在任意被其他表引用的实体详情页中，一键查看“谁引用了当前记录”，并支持直达来源记录。

### 入口与交互
- **触发入口**：通过 `FoxyDetailHeaderActionsScope` 在 `FoxyDetailPageLayout` 顶栏右上角统一注入轻量图标按钮「查看引用此记录的位置」（同时支持全局快捷键 `⌘U`/`Ctrl+U`）。
  - 仅在记录已持久化（非新建态）且外键图谱中存在至少一条指向该表的入边时展示。
- **右侧抽屉展示（`WhereUsedSheet`）**：
  - 顶部显示目标记录标识（如 `物品模板 #19019 · 雷霆之怒，逐风者的祝福之剑`）与命中总数摘要，支持「全部展开 / 全部折叠」。
  - 主体按**引用来源表分组**展示（默认展开前 3 组）：表中文名、物理表名、引用列、命中条数，以及前 50 条记录的简要预览（主键 + 名称/描述 + 命中字段标签）。
  - 点击单条命中记录关闭抽屉并经 `RouterFacade.pushDetail` 导航到对应详情页（保留面包屑返回）；若某表命中超过 50 条，显示“仅展示前 50 条，共 X 条”，避免大结果集卡顿。

### 查询与性能约束
- **只读查询**：所有反查 SQL 仅做只读 `SELECT` / `COUNT`，不写任何表。
- **零值与负值处理**：默认忽略目标 ID `<= 0` 的查询；对于带符号引用列（如 `spell_group.spell_id` 负值表示子组、`game_event_creature.eventEntry` 负值表示事件隐藏），按表语义显式匹配 `ABS(col)` 或 `[id, -id]`。
- **DBC 表存在性保护**：若某来源表属于 `foxy.dbc_*` 且用户尚未导入该 DBC，自动跳过并在弹窗底部给出温和提示，不因表不存在报错。
- **并发与取消**：按来源表分组并发执行，限制单次最大并发度（如 4–6）；关闭弹窗时丢弃未完成请求的结果。

---

## 三、方案二：数据一致性体检（Data Integrity Check）

### 目标
在开服测试、导出 SQL 或打包 MPQ 前，对世界库与已导入的 DBC 表执行一键只读体检，集中暴露配置断链与数值异常，并支持点击直达修复。

### 入口与交互
- **模块入口**：在「更多」页面注册独立工具入口（分类归入数据工具，或在工作台提供快捷入口）。
- **扫描流程**：
  1. 左侧/顶部可勾选要运行的规则分组（默认全选），点击「开始体检」。
  2. 逐项流式更新进度与已发现的问题计数，支持中途「取消」。
  3. 结果按严重级别（**错误** / **警告**）与规则分类筛选，每条问题展示：规则名、所属表、记录主键、异常原因说明，以及「前往修复」跳转按钮。

### 首批推荐规则清单

| 分类 | 规则 | 级别 | 检查内容 |
| --- | --- | --- | --- |
| 悬空外键 | 掉落物品缺失 | 错误 | `*_loot_template` 中 `Reference = 0` 但 `Item` 在 `item_template` 中不存在 |
| 悬空外键 | 商人出售缺失物品 | 错误 | `npc_vendor` / `game_event_npc_vendor` 引用不存在的 `item_template` 或 `dbc_item_extended_cost` |
| 悬空外键 | 任务关联缺失 | 错误 | `creature_queststarter/ender`、`gameobject_queststarter/ender`、`game_event_*_quest` 引用不存在的生物/物体/任务 |
| 悬空外键 | 生物配置断链 | 警告 | `creature_template` 的 `lootid`、`gossip_menu_id`、`faction`（若已导入 DBC）指向不存在的记录 |
| 悬空外键 | 刷新池与事件断链 | 错误 | `pool_pool` / `game_event_pool` 引用不存在的 `pool_template`，或 `game_event_prerequisite` 存在断链/循环 |
| 掉落逻辑 | 掉落分组概率越界 | 警告 | 同一 `(Entry, GroupId)`（`GroupId > 0`）中各行 `Chance` 之和超过 `100` |
| 掉落逻辑 | 引用掉落断链或成环 | 错误 | `Reference > 0` 在 `reference_loot_template` 中不存在，或 `reference_loot_template` 形成嵌套环 |
| 世界库 ↔ DBC | 物品未同步到 `Item.dbc` | 警告 | 已导入 `foxy.dbc_item` 时，存在仅在 `item_template` 中、未同步到 `dbc_item` 的自定义物品（客户端易显示问号） |
| 世界库 ↔ DBC | DBC 引用缺失 | 警告 | 已导入对应 `foxy.dbc_*` 时，世界库引用的 `Spell`、`FactionTemplate`、`AreaTable`、`ItemDisplayInfo` 等 ID 不存在 |

### 误报与性能控制
- **空表 / 未导入 DBC 自动跳过**：未导入的 `foxy.dbc_*` 表自动标记“已跳过（未导入）”，不产生假阳性错误。
- **基准库噪音隔离**：部分官方原版 AzerothCore 世界库本身可能存在历史遗留断链；规则应明确区分“致命错误”与“提示警告”，每条规则限制默认返回上限（如前 200 条）以防止 UI 卡顿。
- **纯 SQL 聚合检测**：悬空引用优先使用 `LEFT JOIN ... WHERE target.pk IS NULL`（或 `NOT EXISTS`）在 MySQL 侧过滤，避免把十几万行拉回 Dart 内存。

---

## 四、决策记录与待确认项

1. **交付节奏**（已确认）：先在 `v1.5.0` 交付共享底座与「反向引用查询」，再在 `v1.5.1` 交付「数据一致性体检」。
2. **「数据一致性体检」的入口定位**（待 `v1.5.1` 启动前确认）：作为「更多」里的独立功能卡片，还是整合进「设置 → 数据工具」中？
3. **体检结果导出**（已纳入 `v1.5.1` 规划）：支持导出为 Markdown / CSV，方便团队协作分工修复。
4. **基线过滤需求**（已纳入 `v1.5.1` 规划）：支持按近期 `foxy.activity_log` 提供增量体检模式，避开原版数据库自带的历史告警。
