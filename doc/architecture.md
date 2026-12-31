# Foxy 架构图

本文用图说明 Foxy 的整体结构。文字规则以 `README.md`、`CONVENTIONS.md` 与 `doc/codegen/` 为准，图只表示形状与方向。

- [1. 总览](#1-总览)
- [2. 包依赖](#2-包依赖)
- [3. 应用内分区与分层](#3-应用内分区与分层)
- [4. 代码生成流水线](#4-代码生成流水线)
- [5. 运行时数据流](#5-运行时数据流)
- [6. 页面模块地图](#6-页面模块地图)
- [7. 基础设施与外部资源](#7-基础设施与外部资源)

---

## 1. 总览

### 1.1 系统上下文

只看「谁在用谁」：应用、workspace 包、外部资源。分层留到第 3 节，避免两种维度混在一张图里。

```mermaid
flowchart TB
  subgraph app["可运行应用 foxy（Flutter Desktop）"]
    SHELL["外壳<br/>main · FoxyApp · ScaffoldPage"]
    F_EDIT["数据表编辑"]
    F_AGENT["博学者"]
    F_TOOL["DBC / MPQ / 图标"]
    F_SET["设置 · 工作台"]
  end

  subgraph an["注解、生成与静态检查"]
    W5["foxy_annotation"]
    W6["foxy_generator"]
    W7["foxy_lint<br/>分层规则插件"]
  end

  subgraph lib["运行期库"]
    W1["foxy_ui<br/>通用控件"]
    W2["foxy_game<br/>definition · asset（DBC/MPQ/BLP）"]
    W3["foxy_core<br/>数据库 · 事务 · 事件 · DBC 表映射"]
    W4["foxy_agent<br/>Responses 客户端"]
    W8["foxy_i18n<br/>中英文文案 · FoxyMessage"]
  end

  subgraph ext["外部"]
    MYSQL[("MySQL")]
    GAMEFILES[("DBC · MPQ · BLP 文件")]
    LLM[("Responses API")]
    GH[("GitHub Releases")]
  end

  SHELL --> F_EDIT
  SHELL --> F_AGENT
  SHELL --> F_TOOL
  SHELL --> F_SET

  F_EDIT --> W3
  F_TOOL -->|DBC 同步与独立 MPQ 导出| W3
  W3 ==>|laconic| MYSQL
  W4 ==>|HTTPS / SSE| LLM
  F_SET ==>|latest.yaml / nightly.yaml| GH

  F_EDIT --> W1
  W1 -->|asset| W2
  F_EDIT -->|definition| W2
  F_EDIT --> W8
  W2 -->|message| W8
  W3 --> W8
  W4 --> W8
  F_AGENT --> W4
  W2 --> GAMEFILES
  F_TOOL -->|asset| W2

  F_EDIT -.->|注解| W5
  W5 -.->|被生成器读取| W6
  W6 -.->|build_runner 产出 .g.dart 与 .routes.g.dart| app
  W7 -.->|分析服务器拦截越界 import| app
```

### 1.2 竖切结构

图看起来密，是因为它是**竖切**：每张生成表都贯穿四层（各自位于所属业务域 `feature/game_data/<domain>/` 的 `entity/`、`repository/`、`view_model/`、`page/<module>/` 目录），任何横向视图都会出现几百条线。下图只走一张表，用来解释线的密度从哪来。

```mermaid
flowchart LR
  subgraph one["单表竖切：creature_template"]
    direction LR
    A1["entity<br/>手写 + .g.dart"] --> A2["repository<br/>手写 + .g.dart"] --> A3["view_model<br/>手写 + .g.dart"] --> A4["page<br/>列表 · 详情 · N 个子表"]
  end

  A4 --> DB[("world.creature_template")]
  A4 --> SUB["loot · quest · vendor<br/>… 子表模块"]

  SCALE["全包合计（全部生成表 × 四层）<br/>entity · repository · view_model · page"]
  SCALE -.-> one
```

一句话：**Page 只订阅 signals，ViewModel 组织状态并调用 UseCase / Repository，Repository 经 laconic 访问 MySQL；写成功通过 EventBus 交给活动日志订阅者落库；DBC、MPQ、图标这类文件工具在独立 isolate 中跑。**

---

## 2. 包依赖

九个成员包，只有 `foxy` 是可运行应用，构成「底层独立领域与文案库 → 中层运行时底座与设计系统 → 顶层应用」金字塔。实线是编译期依赖，虚线是构建期或工具期依赖。

```mermaid
flowchart LR
  F["foxy"]
  C["foxy_core"]
  W["foxy_ui"]
  G["foxy_game"]
  AG["foxy_agent"]
  I18N["foxy_i18n"]
  AN["foxy_annotation"]
  GEN["foxy_generator"]
  LINT["foxy_lint"]

  F --> C
  F --> W
  F --> G
  F --> AG
  F --> I18N
  F --> AN
  C --> G
  C --> AG
  C -->|message.dart| I18N
  W -->|asset.dart| G
  G -->|message.dart| I18N
  AG --> I18N
  AN -->|definition.dart| G
  AN -->|message.dart| I18N
  GEN --> AN
  F -.->|build_runner| GEN
  LINT -.->|分析服务器| F
  LINT -.->|分析服务器| C
  LINT -.->|分析服务器| W
```

| 包 | 工作区直接依赖 | SDK 和第三方依赖 | 边界 |
| --- | --- | --- | --- |
| `foxy` | `foxy_core`、`foxy_ui`、`foxy_game`、`foxy_agent`、`foxy_i18n`、`foxy_annotation` | Flutter、桌面插件等，见 [pubspec.yaml](../packages/foxy/pubspec.yaml) | 应用入口，开发时使用 `foxy_generator` 与 `foxy_lint` |
| `foxy_core` | `foxy_game`、`foxy_agent`、`foxy_i18n`（`message.dart`） | `collection`、`get_it`、`laconic`、`laconic_mysql`、`logger`、`meta`、`path`、`warcrafty`、`yaml`、`yaml_edit` | 不依赖 Flutter、桌面插件或业务表实体，且 `lib/` 仅使用 `message.dart` 轻量入口 |
| `foxy_ui` | `foxy_game`（`asset.dart`） | Flutter、`hugeicons_stroke_font`、`path`、`shadcn_ui` | 不依赖 `foxy_i18n`，不引用应用实体、仓储、路由、桌面插件或全局状态 |
| `foxy_game` | `foxy_i18n`（`message.dart`） | `warcrafty`、`path`、`meta` | `definition.dart` 零第三方运行时依赖，整个包不依赖 Flutter、数据库或应用配置 |
| `foxy_agent` | `foxy_i18n` | `http` | 不依赖 Flutter、数据库或应用状态 |
| `foxy_i18n` | — | 无运行时第三方依赖（开发/构建期使用 `yaml`、`path`） | 纯 Dart 国际化包，提供 `message.dart` 轻量入口与 `foxy_i18n.dart` 完整运行时 |
| `foxy_annotation` | `foxy_game`（`definition.dart`）、`foxy_i18n`（`message.dart`） | `meta` | 只放注解定义，不依赖 Flutter 或数据库 |
| `foxy_generator` | `foxy_annotation` | `build`、`source_gen`、`analyzer`、`glob` | 仅构建时使用，不依赖 Flutter 或 `foxy_i18n` |
| `foxy_lint` | — | `analysis_server_plugin`、`analyzer`、`path` | 由分析服务器加载的独立插件 |

跨包只允许使用各包 `lib/` 下的公开入口，禁止导入其他包的 `src/`。`foxy_game` 分别通过 `definition.dart` 和 `asset.dart` 提供游戏定义和资源读写；`foxy_i18n` 通过 `message.dart` 提供零第三方依赖消息标识，通过 `foxy_i18n.dart` 提供完整运行时；`foxy_ui` 通过 `foxy_ui.dart` 提供组件，非 UI 层通过纯 Dart 入口 `foxy_theme_model.dart` 引用主题枚举。

---

## 3. 应用内分区与分层

`packages/foxy/lib/` 分为 `main.dart` 与 3 个顶层分区。下图展示各分区和功能模块之间的直接依赖，箭头指向被引用方。`foxy_lint` 的 `layer_dependency_boundary` 检查分层和功能模块之间的依赖方向。

```mermaid
flowchart TB
  APP["app/<br/>foxy_app · di · router · catalog"]
  SHELL["feature/shell/<br/>bootstrap · scaffold · dashboard · more · setting"]
  AGENT["feature/agent/<br/>model · storage · semantics · tool · use_case · view_model · page"]
  INT["feature/integrity/（反向引用与完整性检查）<br/>model · repository · use_case · view_model · page"]
  SYNC["feature/data_sync/<br/>repository · model · worker · use_case · view_model · page"]
  ACT["feature/activity_log/<br/>use_case · page"]
  GD["feature/game_data/（共享 semantics 与 9 个业务域）<br/>&lt;domain&gt;_di · entity · repository · view_model · use_case · semantics · picker · page"]
  SHARED["shared/<br/>form · state · platform · ui"]
  CORE["packages/foxy_core（纯 Dart 底座）"]

  APP --> SHELL
  APP --> AGENT
  APP --> INT
  APP --> SYNC
  APP --> ACT
  APP --> GD
  APP --> SHARED
  APP --> CORE

  SHELL --> APP
  SHELL --> AGENT
  SHELL --> INT
  SHELL --> SYNC
  SHELL --> ACT
  SHELL --> SHARED
  SHELL --> CORE

  AGENT --> APP
  AGENT --> GD
  AGENT --> SHARED
  AGENT --> CORE

  INT --> APP
  INT --> AGENT
  INT --> SHARED
  INT --> CORE

  SYNC --> SHARED
  SYNC --> CORE

  ACT --> APP
  ACT --> GD
  ACT --> SHARED
  ACT --> CORE

  GD --> APP
  GD --> SHARED
  GD --> CORE

  SHARED --> APP
  SHARED --> CORE
```

核心约束：
- **底座隔离**：`packages/foxy_core` 纯 Dart 编译期隔离；`shared/` 严禁依赖 `feature/` 或业务 `repository`/`use_case`（无架构豁免）。
- **域内角色方向**：`entity`/`model`/`definition`/`semantics`/`storage`/`worker` 禁 Flutter/UI；`repository` 禁 `use_case`/`view_model`/`page`/`DatabaseTransaction`；`use_case`/`tool` 禁 `signals`/`page`；`view_model` 禁用 `page`、`router` 和 UI 组件，允许通过 `package:foxy_ui/foxy_theme_model.dart` 引用纯 Dart 主题模型；`picker` 合法适配 `repository`/`use_case` 且禁依赖 `page`。
- **游戏数据模块隔离**　`feature/game_data/` 各域可按角色规则互相引用，禁止导入或导出 `feature/` 下的其他功能模块（如 `feature/integrity/`）。新增功能目录自动受此约束。

`foxy_semantics` 从实体字段的 `@FoxyFieldMeaning` 生成语义注册表。页面选择器只负责编辑。相同字段的固定选项可以共用 `foxy_game` 常量，条件选项按业务上下文解析。例如物品子类别依赖物品类别，雕文子类别需要排除未使用的编号 0 和 10。

应用装配层用 `GameDataFieldSemantics.values` 构建 `ReferenceGraph`，再注入反向引用和完整性检查用例。活动日志和博学者直接读取同一张注册表。日志分别使用变更前后的主键、行快照和字段变更解析条件语义，依据不足时显示原值。博学者在构建只读目录时另行补充当前角色库的字段语义。

同一目标的正负编号在 `@FoxyFieldMeaning.reference` 上用 `negativeMeaning` 说明负值含义。例如 `spell_proc.SpellId` 的负值指向首级法术，规则用于所有等级。不同符号指向不同目标时使用条件语义，例如 `npc_vendor.item` 的负值取反后指向商品列表。引用图和博学者共用 `ColumnReference` 的匹配规则，默认精确匹配，`signed` 匹配两种符号，`negated` 只匹配取反值。路由生成器根据父记录关联列的同一条声明生成 `signedParent`，回退到父页面时据此取绝对值。编辑、保存和跳转到源记录时保留原始行键。

体检新增引用检查时，在实体字段语义中声明目标表、目标列和适用条件。`IntegrityScanRules` 按报告顺序选取要检查的源字段，加载元数据和执行查询共用选出的引用。`IntegrityReferenceCheck` 根据引用图中的条件和匹配方式构造查询。检查范围、提示文案和修复跳转由体检规则决定。循环、概率合计和 DBC 同步仍由各自的规则处理。

---

## 4. 代码生成流水线

4 组 `SharedPartBuilder` 在构建缓存中写入 `.g.part` 片段，由 `combining_builder` 合并为与源文件同目录的 `.g.dart`。路由用 `LibraryBuilder` 单独生成 `.routes.g.dart` 库；字段语义由自定义 `Builder` 按 9 个业务域直接写出 `game_data_field_semantics.<domain>.g.dart` part，再由宿主 `GameDataFieldSemantics.values` 合并。

```mermaid
flowchart LR
  subgraph hand["手写源（唯一真相）"]
    H1["feature/game_data/&lt;domain&gt;/entity/*_entity.dart<br/>Brief · Full · Field · FieldMeaning"]
    H2["feature/game_data/&lt;domain&gt;/repository/*_repository.dart<br/>Repository · Filter"]
    H3["feature/game_data/&lt;domain&gt;/view_model/*_view_model.dart<br/>List · Detail · LinkedList · LinkedDetail"]
    H4["feature/game_data/semantics/<br/>game_data_field_semantics.dart"]
    H5["app/catalog/<br/>foxy_feature_catalog.dart"]
    H6["app/router/<br/>route_resolver.dart"]
  end

  subgraph build["foxy_generator"]
    B1["foxy_entity"]
    B2["foxy_repository"]
    B3["foxy_view_model"]
    B4["foxy_semantics"]
    B5["foxy_feature_catalog"]
    B6["foxy_routes"]
  end

  subgraph out["生成物（提交入库，禁止手改）"]
    O1["*_entity.g.dart<br/>Brief 类 · 复合 Key 类 · Full mixin"]
    O2["*_repository.g.dart<br/>Filter 类 + Repository mixin"]
    O3["*_view_model.g.dart<br/>信号 · 控制器 · CRUD"]
    O4["game_data_field_semantics.<domain>.g.dart ×9"]
    O5["foxy_feature_catalog.g.dart"]
    O6["route_resolver.routes.g.dart<br/>RouteRegistry"]
  end

  H1 --> B1 --> O1
  H2 --> B2 --> O2
  H3 --> B3 --> O3
  H1 -->|字段注解| B4
  H4 --> B4 --> O4
  H5 --> B5 --> O5
  H6 --> B6 --> O6
  O1 -.->|part of · Full 使用 with| H1
  O2 -.->|with| H2
  O3 -.->|with| H3
  O4 -.->|part of| H4
  O5 -.->|part of| H5
  O6 -.->|import| H6
```

注解统一从 `package:foxy_annotation` 导入。Brief、复合 Key 和 Filter 生成独立的类，手写 Full 实体、Repository 和 ViewModel 用 `with` 混入对应的 mixin。字段语义和功能目录通过 `part` 接入，路由注册表用 `import` 引入。修改注解或生成器时，须在 `packages/foxy_generator/test/` 补充测试。

---

## 5. 运行时数据流

### 5.1 数据表编辑链路

```mermaid
sequenceDiagram
  autonumber
  participant P as 页面 page
  participant VM as ViewModel
  participant R as 业务 Repository
  participant DB as MySQL
  participant E as EntityWrittenEvent
  participant EB as EventBus
  participant AL as ActivityLogListener
  participant S as ActivityLogService
  participant LR as ActivityLogRepository

  P->>VM: 搜索或翻页
  VM->>R: getBriefGameTeles / countGameTeles
  R->>DB: 按筛选条件查询
  DB-->>R: 记录和总数
  R-->>VM: 列表和总数
  VM-->>P: 更新列表
  P->>VM: 保存传送点
  VM->>E: capture 开始采集
  VM->>R: storeGameTele / updateGameTele
  R->>DB: 在 trackActivityWrite 中执行写入
  DB-->>R: 写入结果
  R-->>VM: 保存成功
  VM->>E: _logActivity 调用 publish
  E->>EB: afterCommit 后发布事件
  EB-->>AL: EntityWrittenEvent
  AL->>S: recordBestEffort
  S->>LR: storeActivityLogBestEffort
  LR->>DB: 写入 activity_log
```

- 列表分页固定 `kPageSize = 50`，筛选走生成的 `XxxFilter`。
- locale 表联查由 `LocaleQuerySettings.localeEnabled` 开关控制。
- 图中以传送点为例。`EntityWrittenEvent.capture` 覆盖一次操作，业务仓库的 `trackActivityWrite` 采集行变更。`DatabaseTransaction.afterCommit` 在事务提交后发布事件，无事务时立即执行，回滚时不发布。`ActivityLogListener` 在 `app/di/shared_di.dart` 装配，通过日志服务和日志仓库写入活动日志。记录失败不影响已完成的业务写入。

### 5.2 博学者链路

```mermaid
flowchart LR
  UI["feature/agent/page<br/>对话 · 输入区 · Markdown"] --> AVM["AgentViewModel"]
  AVM --> AUC["feature/agent/use_case<br/>AgentChatUseCase"]
  AUC --> PKG["foxy_agent<br/>Responses 客户端 · SSE"]
  PKG -->|HTTPS /responses| LLM[("模型服务商")]
  PKG --> TOOL{"只读工具"}
  TOOL -->|query_sql · list_tables| DS["AgentReadOnlyDataSource<br/>复用 SELECT 权限"]
  TOOL -->|find_foxy_feature| CAT["RouterMenu + FoxyFeatureCatalog<br/>叠加模块偏好"]
  TOOL -->|list_foxy_table_coverage| COV["表覆盖统计"]
  DS -->|游戏数据| SEM["feature/game_data/semantics<br/>GameDataFieldSemantics"]
  DS -->|角色库| CHAR["feature/agent/semantics<br/>CharacterAgentFieldSemantics"]
  DS --> DB[("MySQL<br/>world · characters · auth · foxy")]
  AVM --> SESS["feature/agent/storage<br/>AgentSessionStore · data/session/"]
```

只有 `SELECT`；认证库 `account` 的凭据字段不进目录。

### 5.3 数据工具链路（DBC / MPQ / 图标）

```mermaid
flowchart LR
  subgraph ui["工作流 ViewModel（单例）"]
    DI["DBC 导入"]
    DE["DBC 导出"]
    MP["MPQ 导出"]
    CE["组合导出"]
    IC["图标提取"]
  end
  subgraph uc["use_case"]
    IU["import_dbc"]
    EU["export_dbc"]
    MU["mpq_export"]
    CU["combined_export"]
    XU["extract_game_icons"]
  end
  subgraph worker["isolate worker"]
    IMW["dbc_import worker"]
    DEW["dbc_export worker"]
    MPW["runMpqExportWorker"]
    PAW["runMpqPackWorker"]
    IW["game_icon_extract worker"]
  end
  subgraph file["foxy_game（asset.dart）"]
    R2["DbcFileReader"]
    WR["DbcFileWriter"]
    PK2["MpqFilePacker"]
    EX["GameIconExtractor"]
  end

  DI --> IU --> IMW
  DE --> EU --> DEW
  MP --> MU --> MPW
  CE --> CU
  CU -->|第一步，导出 DBC| DEW
  CU -->|导出成功后打包目录| PAW
  IC --> XU --> IW
  DBCF[("dbc 目录")] --> R2 --> IMW
  IMW -->|写暂存表并切换| DB2[("MySQL")]
  DB2 -->|读行| DEW
  DB2 -->|读行| MPW
  DEW --> WR
  MPW --> WR
  WR -->|DBC 导出| DBCF
  WR -->|独立 MPQ 导出| TMP[("临时 DBC 目录")]
  MPW -->|导出成功后打包| PK2
  TMP --> PK2
  PAW -->|复用导出目录| PK2
  IW --> EX
  PK2 --> MPQF[("MPQ 补丁")]
  EX --> ICON[("data/icon")]
```

DBC 导入、DBC 导出和独立 MPQ 导出的 worker 会连接数据库。独立 MPQ 导出使用 `DbcExportWorker.loadRows` 读取记录并写入临时目录。一键导出只在第一步读库，第二步直接打包已导出的 DBC 文件。目录打包和图标提取只读写文件。表映射与原始行序字段由 `foxy_core` 定义，文件处理由 `foxy_game` 提供，应用层负责任务编排和数据库同步。

---

## 6. 页面模块地图

`RouterMenu.module` 定义默认标题、说明、图标和业务分组。列表页的 [FoxyListModule](codegen/usage.md#列表页声明) 将菜单绑定到主实体，并声明筛选文案。`FoxyFeatureCatalog` 由这些声明、实体表名和详情标签页生成。`FeatureRepository` 按枚举名合并 `foxy.features` 中的偏好，忽略已移除的入口。已设置非零 `sort_order` 的模块优先按该值升序排列，其余模块按注册顺序追加。没有记录的模块在首次固定或收藏时写入偏好。

游戏数据页面位于 `lib/feature/game_data/<domain>/page/<module>/`（9 个业务域，每个模块一个目录），壳页面位于 `lib/feature/shell/page/`。列表页统一用 `FoxyListPageLayout`，详情页由「主表单 + 若干子表 Tab」组成。

```mermaid
flowchart TB
  subgraph shell["外壳与全局"]
    S1["scaffold · bootstrap<br/>主外壳 · 首次连接"]
    S2["dashboard · more<br/>工作台 · 功能目录"]
    S3["setting<br/>外观 · 游戏环境 · 数据工具 · 偏好与助手 · 关于 Foxy"]
    S4["agent<br/>博学者"]
  end

  subgraph game["游戏世界数据"]
    G1["生物 · 物品 · 任务 · 法术"]
    G2["游戏对象 · NPC 与对话"]
    G3["条件 · SmartAI · 掉落模板"]
    G4["路径点 · 禁用 · 模板池"]
    G5["传送点 · 世界事件 · 副本模板 · 副本准入 · 区域触发器"]
  end

  subgraph dbc["DBC 同步页（foxy.dbc_*）"]
    D1["区域 · 阵营 · 成就 · 天赋"]
    D2["技能 · 宝石 · 雕文 · 货币"]
    D3["节日 · 缩放"]
  end

  S1 --> S2
  S1 --> S3
  S1 --> S4
  S2 --> game
  S2 --> dbc
  S3 -->|导入导出 · MPQ · 图标| dbc
```

传送点 `game_tele` 和世界事件 `game_event` 位于世界库。独立模块有列表页和详情页，是否提供子表编辑取决于模块。生物模板可编辑掉落和任务关联等子表，条件和 SmartAI 脚本的独立详情页没有子表页签。

生物实例（`creature`）的独立列表展示 GUID 和模板名称，并按这两项筛选，通过详情页新增和编辑实例，按 `creature.guid` 绑定一对一附加属性（`creature_addon`）。生物模板的「刷新实例」标签按 `creature.id` 筛选并隐藏模板名称列，在 `FoxyFormDialog` 中新增和编辑实例。两个入口复用同一套表单字段和保存逻辑。

生物实例详情的「移动覆盖」按已保存的 GUID 关联 `creature_movement_override.SpawnId`，表单独立声明，沿用生物模板的移动参数布局和枚举选项。只读写该实例的覆盖值，未配置的字段保留 `NULL`，显式设置的 `0` 不转为空值。

游戏对象实例（`gameobject`）的独立列表展示 GUID 和模板名称，并按这两项筛选，详情页按 `guid` 绑定一对一附加属性（`gameobject_addon`）。游戏对象模板的「刷新实例」标签按已保存的模板编号筛选 `gameobject.id`，复用实例列表并隐藏模板名称列，在弹窗中新增和编辑。

生物实例和游戏对象实例详情的「SmartAI 脚本」标签复用模板页的脚本列表和编辑器。实例首次保存后才启用，按 `smart_scripts.entryorguid = -GUID` 和 `source_type`（生物为 0，游戏对象为 1）筛选和预填，只使用已保存的 GUID，不混入模板脚本。

生物模板和生物实例的「路径点」标签分别读取各自「附加属性」中已保存的 `path_id`，未配置时禁用，实例不回退到模板。两个标签与独立路径点模块共用 `waypoint_data` 列表与编辑字段。独立入口新增时默认创建新路径，标签内新增时默认追加到当前路径。修改同一路径的节点会影响所有引用该路径的记录。

---

## 7. 基础设施与外部资源

```mermaid
flowchart LR
  subgraph infra["foxy_core · shared · feature 适配层"]
    I1["foxy_core database<br/>连接 · 事务 · 迁移 · 错误映射"]
    I2["foxy_core config · shared Preferences<br/>config.yaml · 目录 · 封面"]
    I3["feature/data_sync/worker · foxy_game asset<br/>DBC/MPQ 同步与 isolate worker"]
    I4["feature/agent/storage<br/>AgentSessionStore"]
    I5["shared/platform<br/>update · window · font"]
    I6["foxy_core logging<br/>data/error.log"]
  end

  subgraph di["app/di（get_it 显式装配：di · shared_di · feature_di · game_data_di 与各域 &lt;domain&gt;_di）"]
    D1["LazySingleton<br/>Repository · UseCase"]
    D2["Singleton<br/>跨页面状态 · 工作流 VM"]
    D3["Factory<br/>页面级列表 / 详情 / 对话 VM"]
  end

  subgraph meta["元数据库（foxy / foxy_nightly）"]
    M1["migrations · features"]
    M2["activity_log"]
    M3["dbc_* 镜像表"]
  end

  subgraph disk["运行目录"]
    K1["config.yaml"]
    K2["data/session · data/icon · data/cover"]
    K3["data/azerothcore/dbc"]
    K4["data/error.log"]
  end

  D1 --> I1
  D2 --> D1
  D3 --> D1
  I1 --> M1
  I1 --> M2
  I1 --> M3
  I2 --> K1
  I4 --> K2
  I5 --> K2
  I3 --> K3
  I6 --> K4
  I5 -->|releases/latest/download/latest.yaml| GH[("GitHub Releases")]
  I5 -->|releases/download/nightly/nightly.yaml| GH
```

`main()` 初始化 Flutter 绑定、打开错误日志并注册异常处理，然后依次执行 `DI.ensureInitialized()` → `UpdateSwapper.cleanupStaleTemp()` → `loadPreferences()` → `WindowInitializer.ensureInitialized()` → `runApp(FoxyApp())` → `WindowInitializer.showWhenReady()`。连接数据库后由 `BootstrapApplicationUseCase` 建库、跑迁移、加载功能目录。
