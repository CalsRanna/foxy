# Foxy 迭代路线图（v1.5 → v2.0）

> 状态：执行中（`v1.5.0` 核心能力已实现，准备进入 `v1.5.1`）

随着 Foxy 在 `v1.4.x` 完成 `foxy_core` / `foxy_game` 分包、`app/shared/feature` 三分区重构、近百张 World DB 与 DBC 核心表编辑、DBC/MPQ 一键导出、活动日志（Diff / 撤销 / SQL 导出）以及「博学者」只读查询底座，项目已跨过「单表 CRUD 编辑器」阶段。

本文规划 `v1.5` 至 `v2.0` 的演进方向，目标是将 Foxy 打磨为 AzerothCore（WoW 3.3.5a）社区**原生高性能、覆盖 World DB + DBC + MPQ + 图标 + 数据体检 + AI 协同的一体化开源标杆工作台**。

---

## 一、演进原则：双轨并行

自 `v1.5` 起，每个大版本统一遵循「**主菜 + 配菜**」双轨节奏：

- **核心体验跃迁（主菜）**：聚焦 1 组高辨识度、竞品难以替代的工作台级能力，持续拉高产品上限与社区口碑。
- **关键断点补表（配菜）**：不再盲目平铺长尾表，而是每版精准补齐 1 组卡在现有模块链路断点上的高频表，让常用魔改闭环没有明显短板。

```mermaid
flowchart LR
    V14["v1.4.5 基线<br/>全量 CRUD · DBC/MPQ · 只读博学者"]
    V15["v1.5 关系与体检<br/>Where Used · 数据体检 · 博学者联动 · 世界实例补表"]
    V16["v1.6 所见即所得<br/>Tooltip/法术预览 · 掉落模拟 · SmartAI 翻译 · 联调与 DBC 补表"]
    V20["v2.0 全球标杆<br/>AI 变更草案 · 中英双语 · 变更集打包 · 跨平台发布"]

    V14 --> V15 --> V16 --> V20
```

---

## 二、Phase 1：`v1.5` — 数据关系图谱、一致性体检与「博学者」打通

> **目标**：将已沉淀的 265+ 条外键引用语义与近百张表串联成网，解决「改删前不敢确认影响范围」「打包前缺乏断链校验」「博学者查完仍需手动翻找页面」三大高频痛点。
>
> **发布节奏**：按小步快跑拆分为 `v1.5.0`（共享底座 + Where Used + 博学者联动）→ `v1.5.1`（数据一致性体检）→ `v1.5.2`（断点补表组 A）。

### 2.1 共享底座（已完成 · `v1.5.0`）

| 组件 | 实际落点 | 职责与复用关系 |
| --- | --- | --- |
| `ReferenceGraph` | `packages/foxy/lib/app/catalog/reference_graph.dart` | 消费 `packages/foxy/lib/feature/agent/semantics/agent_field_semantics.g.dart` 中的静态与条件引用边，按目标 `(table, column)` 构建只读反向索引，并覆盖 `conditions`、`smart_scripts` 与带符号/取反外键（如 `game_event_creature.eventEntry`、`spell_group.spell_id`）的匹配规则。 |
| `RouteResolver` | `packages/foxy/lib/app/router/route_resolver.dart`（含 `foxy_routes` 生成的 `route_resolver.routes.g.dart`） | 建立「物理表名 + 主键值 / `foxy://` 深链 → `PageRouteInfo` + `RouterMenu`」映射，复用 `TableDisplayNames` 展示中文表名，统一服务 **Where Used 跳转**、**体检前往修复** 与 **博学者回复直达**。 |

### 2.2 核心能力

1. **反向引用查询（Where Used）**（已完成 · `v1.5.0`）
   - 详见设计提案 [where-used-and-integrity-check.md](where-used-and-integrity-check.md) 方案一。
   - 通过 `FoxyDetailHeaderActionsScope` 在详情页顶栏右上角统一注入「引用查询」图标按钮（仅非新建态且存在入边时展示，支持 `⌘U`/`Ctrl+U`）。
   - 右侧抽屉（`WhereUsedSheet`）按来源表分组展示命中条数、命中列与前 50 条记录预览，点击直达对应详情页；未导入的 `foxy.dbc_*` 自动跳过并温和提示；关闭抽屉自动丢弃未完成查询。
2. **数据一致性体检（Data Integrity Check）**（待实施 · `v1.5.1`）
   - 详见设计提案 [where-used-and-integrity-check.md](where-used-and-integrity-check.md) 方案二。
   - 首批覆盖 9 类核心规则：掉落物品缺失、商人物品/扩展价格缺失、任务关联断链、生物配置断链、刷新池/事件断链与成环、掉落组概率越界（> 100%）、引用掉落断链或嵌套成环、`item_template` 与 `dbc_item` 失步、世界库 ↔ 已导入 DBC 引用缺失。
   - 支持**增量体检模式**（仅扫描近期 `foxy.activity_log` 涉及的记录，避开原版库历史噪音），以及流式进度、中途取消和 Markdown / CSV 报告导出。
3. **「博学者」与编辑界面双向打通**（已完成 · `v1.5.0`）
   - **回复实体可点击直达**：在 `foxy_markdown.dart` 与 `agent_page.dart` 中支持 `foxy://` 实体、模块列表与设置分区直达链接（自动解包被反引号包裹的链接），点击后通过 `RouteResolver` 直接跳转至对应 Foxy 页面。
   - **详情页一键「问博学者」**：通过 `FoxyDetailHeaderActionsScope` 在所有已保存实体详情页顶栏右上角提供快捷入口（支持 `⌘L`/`Ctrl+L`）；点击后自动新建独立会话，并在输入框上方挂载「当前记录上下文」标签（携带当前表名、主键与关键字段摘要，可清除），等待用户补充问题后再发送。

### 2.3 断点补表组 A（世界刷新实例与副本入口闭环，待实施 · `v1.5.2`）

补齐目前「有模板/路径/刷新池/事件，但缺地图刷新实例与传送触发」的核心业务断层：

- **世界生物实例**：`creature` + `creature_addon` + `creature_formations`（独立管理模块 + `creature_template` 详情「刷新实例」子标签，并为 `pool_creature` / `game_event_creature` 补齐 `guid` 选择器）。
- **世界游戏对象实例**：`gameobject` + `gameobject_addon`（独立管理模块 + `gameobject_template` 子标签）。
- **区域触发器与副本入口**：`areatrigger_teleport`、`areatrigger_involvedrelation`、`areatrigger_tavern`、`access_requirement`、`instance_template`。

### 2.4 验收标准

- 任意被引用实体详情页可快速完成 Where Used 聚合查询并准确跳转，未导入 DBC 表不报错。
- 数据一致性体检在全量 AzerothCore 世界库上流式执行不阻塞 UI、支持取消，增量模式能准确聚焦近期活动日志记录。
- 博学者回复中的实体可点击直达编辑页；从详情页发起提问可正确注入记录上下文。
- 补表组 A 全部通过 `./check.sh`（代码生成、`foxy_lint`、单测与集成测试）。

---

## 三、Phase 2：`v1.6` — 所见即所得预览、推演与联调闭环

> **目标**：打造社区最具视觉辨识度与传播力的招牌能力，摆脱「盲填数字 → 进游戏才发现不对」的试错循环。

### 3.1 核心能力

1. **魔兽原生风格实时预览**
   - **物品 Tooltip 预览**：在物品详情页实时渲染游戏内黑底边框 Tooltip（品质色、BLP 图标、绑定类型、装备部位与护甲/伤害、属性词条、绿字特效、套装效果、耐久与金银铜售价）。
   - **法术描述占位符解析器**：在纯 Dart 包 `foxy_game` 中实现 `Spell.dbc` 模板变量求值（`$s1` / `$d` / `$t1` / `$m1` / `$a1` / `$o1` / `$q1` 等），在法术详情与物品附带法术处直接展示游戏内真实文案。
   - **任务对话框预览**：羊皮纸风格预览接取/进行中/交付文本，模拟 `$N`（玩家名）、`$C`（职业）、`$R`（种族）、`$B`（换行）与性别分支 `$G男:女;`。
2. **掉落模拟抽样器（Monte Carlo）**
   - 在纯 Dart 层按 AzerothCore 真实掉落规则（`GroupId = 0` 独立判定、`GroupId > 0` 组内互斥、`MinCount` / `MaxCount`、`QuestRequired`、多层 `reference_loot_template` 嵌套）实现模拟引擎。
   - 在各掉落标签页提供「模拟 1,000 / 10,000 次」弹窗，展示每件物品的实测掉率、理论参考值、期望获取次数与嵌套来源路径。
3. **SmartAI & Conditions 自然语言翻译**
   - 为 `smart_scripts` 与 `conditions` 列表和详情提供人类可读摘要（如 `血量 ≤ 30% → 对当前目标施放 [寒冰箭 #116] → 链接动作 #2`），复用 `foxy_game` 参数定义与实体名称缓存。
4. **开发联调增强（多环境 Profile + SOAP 热重载）**
   - **多连接配置**：`config.yaml` 兼容升级为多 Profile 管理（本地 Docker / 测试服 / 线上服），顶栏增加环境色标与高危操作提示。
   - **AzerothCore SOAP 热重载**：可选配置服务端 SOAP 地址与 GM 凭据，在保存支持热重载的表后支持一键 `.reload <table_name>`，并提供面向测试角色的快捷操作（如 `.additem`）。

### 3.2 断点补表组 B（DBC 外观/称号与高频辅助表）

- **DBC 模块**：`dbc_creature_display_info`（闭合生物模型外观）、`dbc_char_titles`（闭合称号与成就奖励）、`dbc_map`、`dbc_talent_tab`。
- **世界库辅助模块**：`spell_target_position`（传送落点）、`points_of_interest`（闭合 `gossip_menu_option.ActionPoiID`）、`quest_greeting`、`mail_level_reward`。

### 3.3 验收标准

- 物品 Tooltip、法术占位符解析与掉落模拟引擎均具备纯 Dart 单元测试，覆盖常见装备类型、嵌套掉落组与边界法术公式。
- 掉落模拟 10,000 次抽样在后台 isolate 执行，不阻塞主界面。
- 多环境切换后数据库连接、会话与环境标识隔离清晰；未配置 SOAP 时界面零干扰。

---

## 四、Phase 3：`v2.0` — 全球开源标杆与 AI 协同工作台

> **目标**：从中文圈工具成长为面向全球 AzerothCore 社区的标杆开源工作台。

### 4.1 核心能力

1. **「博学者」人机协同变更草案（Plan → Diff → Apply）**
   - 保持「AI 永不直接写库」的安全红线：在 `foxy_agent` 新增结构化变更草案工具（支持单表/跨表 `insert` / `update` / `delete` 提案，附带原因与影响说明）。
   - Foxy 界面将草案渲染为**可逐条勾选的字段级 Diff 预览卡片**（复用字段中文/英文名、枚举与标志位翻译及旧值对比）。
   - 用户确认后在单个事务内落库，并自动写入 `foxy.activity_log`，天然继承**一键撤销**与 **SQL 补丁导出**。
2. **中英双语国际化（i18n：`zh_CN` / `en_US`）**
   - 接入 `flutter_localizations` 与 ARB，覆盖壳层导航、表单标签、错误文案、表显示名与设置项。
   - 扩展 `@FoxyFieldMeaning`、`foxy_game` 游戏定义与博学者系统提示，支持随界面语言切换中/英文语义。
3. **变更集与 AC Module 补丁打包（Changeset）**
   - 在 `foxy.activity_log` 基础上引入轻量的「工作变更集（Changeset / 标签）」，按魔改需求隔离不同批次的数据库与 DBC 改动。
   - 一键导出符合 AzerothCore `mod-*` 规范的补丁包（标准 `data/sql/db-world/*.sql` + 增量 MPQ + Markdown 变更说明），便于 Git 管理与社区分享。
4. **跨平台发布与社区门面升级**
   - 扩展 `.github/workflows/release.yml` 产出 **Windows ZIP + macOS DMG/ZIP + Linux tar.gz**。
   - 推出双语 `README.md`（英文主 README + 中文 `README_zh.md`），补充高质量截图/动图（主题切换、Tooltip 预览、Where Used & 体检、掉落模拟、博学者 Diff 落库）与竞品能力对比，对接 AzerothCore 官方 Wiki 与开源社区。

### 4.2 验收标准

- 博学者变更草案在事务回滚、权限与主键校验、撤销重放及恶意语句拦截方面具备完整单测与集成测试。
- 切换 `en_US` 后核心页面、菜单、设置、体检与博学者均无残留中文硬编码。
- Windows / macOS / Linux 三端 Release 流水线稳定产出可用安装包。

---

## 五、`v1.5` 关键决策记录

### 已确认（`v1.5.0` 生效）

1. **i18n 底座时机**：留到 `v2.0` 再统一抽离，`v1.5` 期间保持纯中文，聚焦核心功能交付。
2. **`v1.5` 发布节奏**：采用小步快跑策略，拆分为 `v1.5.0`（共享底座 + Where Used + 博学者联动）→ `v1.5.1`（数据一致性体检）→ `v1.5.2`（断点补表组 A）。
3. **详情页「问博学者」交互**：点击后自动新建独立会话，并在输入框上方挂载「当前记录上下文」标签，等待用户补充问题后再发送。

### 待决策（`v1.5.1` 启动前确认）

1. **「数据一致性体检」入口定位**：放在「更多」页面的独立工具卡片，还是整合进「设置 → 数据工具」？
