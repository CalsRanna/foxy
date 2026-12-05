# Foxy 架构图

本文用图说明 Foxy 的整体结构。文字规则以 `README.md`、`CONVENTIONS.md` 与 `doc/codegen/` 为准，图只表示形状与方向。

- [1. 总览](#1-总览)
- [2. 包依赖](#2-包依赖)
- [3. 应用内分层](#3-应用内分层)
- [4. 代码生成流水线](#4-代码生成流水线)
- [5. 运行时数据流](#5-运行时数据流)
- [6. 页面模块地图](#6-页面模块地图)
- [7. 基础设施与外部资源](#7-基础设施与外部资源)

---

## 1. 总览

```mermaid
flowchart TB
  subgraph shell["外壳"]
    APP["main · FoxyApp · ScaffoldPage"]
  end

  subgraph features["业务功能"]
    EDIT["数据表编辑"]
    AGENT["博学者"]
    TOOLS["DBC / MPQ / 图标"]
    SETTING["设置 · 工作台"]
  end

  subgraph layers["应用分层"]
    VM["view_model"]
    UC["use_case"]
    REPO["repository"]
    DATA["entity · model · constant"]
    INFRA["infrastructure"]
    EVENT["event"]
  end

  subgraph pkgs["workspace 包"]
    WIDGET["foxy_widget"]
    GAMEFILE["foxy_game_file"]
    GAMEDEF["foxy_game_definition"]
    AGENTPKG["foxy_agent"]
    GEN["foxy_generator"]
  end

  subgraph ext["外部"]
    MYSQL[("MySQL")]
    FILES[("DBC · MPQ · BLP")]
    LLM[("Responses API")]
  end

  APP --> features
  features --> VM
  VM --> UC
  VM --> REPO
  UC --> REPO
  UC --> EVENT
  EVENT --> UC
  REPO --> DATA
  REPO --> INFRA
  UC --> DATA
  INFRA --> DATA
  INFRA --> MYSQL
  INFRA --> FILES
  features --> WIDGET
  DATA --> GAMEDEF
  AGENT --> AGENTPKG
  AGENTPKG --> LLM
  WIDGET --> GAMEFILE
  GAMEFILE --> FILES
  GEN -.->|生成 .g.dart| layers
```

一句话：**Page 只订阅 signals，ViewModel 组织状态并调用 UseCase / Repository，Repository 经 laconic 访问 MySQL；写成功通过 EventBus 交给活动日志订阅者落库；DBC、MPQ、图标这类文件工具在独立 isolate 中跑。**

---

## 2. 包依赖

八个成员包，只有 `foxy` 是可运行应用。实线是编译期依赖，虚线是构建期或工具期依赖。

```mermaid
flowchart LR
  F["foxy"]
  W["foxy_widget"]
  GF["foxy_game_file"]
  GD["foxy_game_definition"]
  AG["foxy_agent"]
  AN["foxy_annotation"]
  GEN["foxy_generator"]
  LINT["foxy_lint"]

  F --> W
  F --> GF
  F --> GD
  F --> AG
  F --> AN
  W --> GF
  AN --> GD
  GEN --> AN
  F -.->|build_runner| GEN
  LINT -.->|分析服务器| F
```

| 包 | 允许依赖 | 禁止 |
| --- | --- | --- |
| `foxy` | 其余 5 个 Foxy 包 + Flutter 全套 | — |
| `foxy_widget` | 只 `foxy_game_file` | 不引用应用实体、仓储、路由、全局状态 |
| `foxy_game_file` | `warcrafty`、`path`、`meta` | 不依赖 Flutter、数据库、应用配置 |
| `foxy_agent` | `http` | 不依赖 Flutter、数据库、应用状态 |
| `foxy_game_definition` | 无 | 纯 Dart，无运行时第三方库 |
| `foxy_annotation` | `foxy_game_definition`、`meta` | 只放注解定义，不依赖 Flutter 或数据库 |
| `foxy_generator` | `foxy_annotation`、`build`、`source_gen`、`analyzer` | 不依赖 Flutter |
| `foxy_lint` | `analysis_server_plugin`、`analyzer`、`path` | 独立插件，不被依赖 |

跨包只允许走各自 `lib/<包名>.dart` 公共入口，禁止导入其他包的 `src/`。

---

## 3. 应用内分层

`foxy/lib/` 分 13 个层，由 `foxy_lint` 的 `layer_dependency_boundary` 强制矩阵约束。

```mermaid
flowchart TB
  PAGE["page"] --> ROUTER["router"]
  PAGE --> WIDGET["widget"]
  PAGE --> THEME["theme"]
  PAGE --> VM["view_model"]
  WIDGET --> VM
  VM --> UC["use_case"]
  VM --> REPO["repository"]
  VM --> EVENT["event"]
  UC --> REPO
  UC --> EVENT
  UC --> ENTITY
  REPO --> INFRA["infrastructure"]
  EVENT --> INFRA
  INFRA --> MODEL
  INFRA --> CONST

  subgraph data["数据与常量"]
    ENTITY["entity"]
    MODEL["model"]
    CONST["constant"]
    EXC["exception"]
  end

  ENTITY --> CONST
  ENTITY --> MODEL
  MODEL --> CONST
  CONST --> MODEL
  THEME --> MODEL
```

`constant/ ↔ model/` 是唯一的双向边：`dbc_locale_fields` 需要本地化模型，`dbc_definitions` 需要 locale 模型引用。

### 布局约束表

| 层 | 可依赖 |
| --- | --- |
| `page` | constant, entity, exception, infrastructure, model, page, router, theme, use_case, view_model, widget |
| `widget` | constant, entity, exception, infrastructure, model, theme, router, view_model, widget |
| `view_model` | constant, entity, event, exception, infrastructure, model, repository, use_case, view_model |
| `use_case` | constant, entity, event, exception, infrastructure, model, repository, use_case |
| `repository` | constant, entity, exception, infrastructure, model, repository |
| `event` | entity, infrastructure, model, event |
| `infrastructure` | constant, exception, model, infrastructure |
| `entity` | constant, entity, model |
| `model` | constant, model |
| `constant` | constant, model |
| `theme` | model, theme |
| `router` | entity, model, page, router |
| `exception` | exception |

额外硬约束：`entity/`、`model/` 禁止 Flutter / shadcn / signals_flutter 等 UI 包；`use_case/` 禁止 `signals`；`package:foxy_widget` 只允许出现在 `page/`、`widget/`、`theme/`；`widget/picker/delegate/` 是唯一被豁免可依赖 `repository/` 的 `widget/` 子目录（其中 `foxy_locale_picker_delegates.dart` 还豁免调用 `use_case/locale/apply_database_locale_changes_use_case.dart`）。

---

## 4. 代码生成流水线

160 余张表的样板不手写，由注解驱动 5 组 `SharedPartBuilder` 产出 `.g.dart` part，再混入手写类。

```mermaid
flowchart LR
  subgraph hand["手写源（唯一真相）"]
    H1["entity/*_entity.dart<br/>Brief · Full · Field · FieldMeaning"]
    H2["repository/*_repository.dart<br/>Repository · Filter"]
    H3["view_model/*_view_model.dart<br/>List · Detail · LinkedList · LinkedDetail"]
    H4["constant/agent_field_semantics.dart"]
    H5["router/foxy_feature_catalog.dart"]
  end

  subgraph build["foxy_generator"]
    B1["foxy_entity"]
    B2["foxy_repository"]
    B3["foxy_view_model"]
    B4["foxy_semantics"]
    B5["foxy_feature_catalog"]
  end

  subgraph out["生成物（提交入库，禁止手改）"]
    O1["*_entity.g.dart<br/>Brief / Key / Full mixin"]
    O2["*_repository.g.dart<br/>Filter 类 + Repository mixin"]
    O3["*_view_model.g.dart<br/>信号 · 控制器 · CRUD"]
    O4["agent_field_semantics.g.dart"]
    O5["router/foxy_feature_catalog.g.dart"]
  end

  H1 --> B1 --> O1
  H2 --> B2 --> O2
  H3 --> B3 --> O3
  H4 --> B4 --> O4
  H5 --> B5 --> O5
  O1 -.->|with| H1
  O2 -.->|with| H2
  O3 -.->|with| H3
  O4 -.->|part of| H4
  O5 -.->|part of| H5
```

四条铁律：注解只从 `package:foxy_annotation` 导入；Entity / Repository / ViewModel 生成物一律是 mixin，手写类 `with` 它们（Semantics 与 FeatureCatalog 产出全局元数据注册表）；同一 part 内的生成器按类名排序写入；改注解或生成器必须补 `packages/foxy_generator/test/`。

---

## 5. 运行时数据流

### 5.1 数据表编辑链路

```mermaid
sequenceDiagram
  autonumber
  participant P as 页面 page
  participant VM as ViewModel（生成）
  participant R as Repository（生成）
  participant D as Database（laconic）
  participant DB as MySQL
  participant EB as EventBus
  participant AL as ActivityLogListener

  P->>VM: initSignals / search / paginate
  VM->>R: getBriefXxx / countXxx / store / update / destroy
  R->>D: laconic.table(...)
  D->>DB: SQL
  DB-->>D: rows
  D-->>R: 实体 / 计数
  R-->>VM: 结果
  VM-->>P: SignalBuilder 重绘
  VM->>EB: fire(EntityWrittenEvent)
  EB-->>AL: on EntityWrittenEvent
  AL->>R: recordBestEffort（失败不影响业务写）
```

- 列表分页固定 `kPageSize = 50`，筛选走生成的 `XxxFilter`。
- locale 表联查由 `LocaleQuerySettings.localeEnabled` 开关控制。
- 活动日志是唯一横切写入口，位于 `use_case/activity_log/`，不在生成的 Repository 里。

### 5.2 博学者链路

```mermaid
flowchart LR
  UI["page/agent<br/>对话 · 输入区 · Markdown"] --> AVM["AgentViewModel"]
  AVM --> AUC["use_case/agent<br/>AgentChatUseCase"]
  AUC --> PKG["foxy_agent<br/>Responses 客户端 · SSE"]
  PKG -->|HTTPS /responses| LLM[("模型服务商")]
  PKG --> TOOL{"只读工具"}
  TOOL -->|query_sql · list_tables| DS["ReadOnlyDataSource<br/>复用 SELECT 权限"]
  TOOL -->|find_foxy_feature| CAT["FoxyFeatureCatalog + foxy.features"]
  TOOL -->|list_foxy_table_coverage| COV["表覆盖统计"]
  TOOL -->|字段语义| SEM["agent_field_semantics"]
  DS --> DB[("MySQL<br/>world · characters · auth · foxy")]
  AVM --> SESS["AgentSessionStore<br/>data/session/"]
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
    DBW["dbc_import / dbc_export worker"]
    MPW["mpq_export worker"]
    IW["game_icon_extract worker"]
  end
  subgraph file["foxy_game_file"]
    R2["DbcFileReader / Writer"]
    PK2["MpqFilePacker"]
    EX["GameIconExtractor"]
  end

  DI --> IU --> DBW
  DE --> EU --> DBW
  MP --> MU --> MPW
  CE --> CU --> DBW
  CU --> MPW
  IC --> XU --> IW
  DBW -->|暂存表切换后整表替换 foxy.dbc_*| DB2[("MySQL")]
  DBW --> R2
  MPW --> PK2
  IW --> EX
  R2 --> DBCF[("dbc 目录")]
  PK2 --> MPQF[("MPQ 补丁")]
  EX --> ICON[("data/icon")]
```

每个 worker 在独立 isolate 中连接数据库并读写文件，UI 只消费进度、取消与错误信号。

---

## 6. 页面模块地图

`lib/page/` 共 60 个模块目录、250 余个页面文件。列表页统一用 `FoxyListPageLayout`，详情页由「主表单 + 若干子表 Tab」组成。

```mermaid
flowchart TB
  subgraph shell["外壳与全局"]
    S1["scaffold · bootstrap<br/>主外壳 · 首次连接"]
    S2["dashboard · more<br/>工作台 · 功能目录"]
    S3["setting<br/>编辑偏好 · 游戏环境 · AI 模型"]
    S4["agent<br/>博学者"]
  end

  subgraph game["游戏世界数据"]
    G1["生物 · 物品 · 任务 · 法术"]
    G2["游戏对象 · NPC 与对话"]
    G3["条件 · SmartAI · 掉落模板"]
    G4["路径点 · 禁用 · 模板池"]
  end

  subgraph dbc["DBC 同步页（foxy.dbc_*）"]
    D1["区域 · 阵营 · 成就 · 天赋"]
    D2["技能 · 宝石 · 雕文 · 货币"]
    D3["传送 · 节日 · 游戏事件 · 缩放"]
  end

  S1 --> S2
  S1 --> S3
  S1 --> S4
  S2 --> game
  S2 --> dbc
  S3 -->|导入导出 · MPQ · 图标| dbc
```

模块明细：`creature_template`、`item`、`quest`、`spell`、`game_object`、`gossip_menu`、`condition`、`smart_script` 各自带列表页、详情页与子表编辑视图（如 `creature_loot_template`、`creature_quest_starter`、`item_random_properties`）。

---

## 7. 基础设施与外部资源

```mermaid
flowchart LR
  subgraph infra["infrastructure/"]
    I1["database<br/>连接 · 事务 · 迁移 · 错误映射"]
    I2["config · preferences<br/>config.yaml"]
    I3["dbc · mpq<br/>sync util · isolate workers"]
    I4["agent<br/>AgentSessionStore"]
    I5["update · window · font · cover · server"]
    I6["logging<br/>data/error.log"]
  end

  subgraph di["di.dart（get_it 显式装配）"]
    D1["LazySingleton<br/>Repository · UseCase"]
    D2["Singleton<br/>跨页面状态 · 工作流 VM"]
    D3["Factory<br/>页面级列表 / 详情 / 对话 VM"]
  end

  subgraph meta["foxy 元数据库"]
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
  I5 -->|releases/latest.yaml| GH[("GitHub Releases")]
```

启动顺序：`main()` 打开错误日志 → 捕获未处理异常 → `WindowInitializer` → `DI.ensureInitialized()` → 读取偏好 → `runApp(FoxyApp)`。连接数据库后由 `BootstrapApplicationUseCase` 建库、跑迁移、加载功能目录。
