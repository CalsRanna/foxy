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

  subgraph an["注解与生成"]
    W5["foxy_annotation"]
    W6["foxy_generator"]
  end

  subgraph lib["运行期库"]
    W1["foxy_widget<br/>通用控件"]
    W2["foxy_game<br/>definition · asset（DBC/MPQ/BLP）"]
    W4["foxy_agent<br/>Responses 客户端"]
    W7["foxy_lint<br/>分层规则插件"]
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

  F_EDIT ==>|laconic| MYSQL
  F_TOOL ==>|整表替换| MYSQL
  F_TOOL ==>|读写补丁| GAMEFILES
  F_AGENT ==>|HTTPS / SSE| LLM
  F_SET ==>|latest.yaml| GH

  F_EDIT --> W1
  W1 -->|asset| W2
  F_EDIT -->|definition| W2
  F_AGENT --> W4
  W2 --> GAMEFILES
  F_TOOL -->|asset| W2

  F_EDIT -.->|注解| W5
  W5 -.->|被生成器读取| W6
  W6 -.->|build_runner 产出 .g.dart| app
  W7 -.->|分析服务器拦截越界 import| app
```

### 1.2 竖切结构

图看起来密，是因为它是**竖切**：166 张表每张都贯穿四层，任何横向视图都会出现几百条线。下图只走一张表，用来解释线的密度从哪来。

```mermaid
flowchart LR
  subgraph one["单表竖切：creature_template"]
    direction LR
    A1["entity<br/>手写 + .g.dart"] --> A2["repository<br/>手写 + .g.dart"] --> A3["view_model<br/>手写 + .g.dart"] --> A4["page<br/>列表 · 详情 · N 个子表"]
  end

  A4 --> DB[("world.creature_template")]
  A4 --> SUB["loot · quest · vendor<br/>… 子表模块"]

  SCALE["全包合计（166 张表 × 四层）<br/>entity 167 · repository 171<br/>view_model 184 · page 256"]
  SCALE -.-> one
```

一句话：**Page 只订阅 signals，ViewModel 组织状态并调用 UseCase / Repository，Repository 经 laconic 访问 MySQL；写成功通过 EventBus 交给活动日志订阅者落库；DBC、MPQ、图标这类文件工具在独立 isolate 中跑。**

---

## 2. 包依赖

七个成员包，只有 `foxy` 是可运行应用。实线是编译期依赖，虚线是构建期或工具期依赖。

```mermaid
flowchart LR
  F["foxy"]
  W["foxy_widget"]
  G["foxy_game"]
  AG["foxy_agent"]
  AN["foxy_annotation"]
  GEN["foxy_generator"]
  LINT["foxy_lint"]

  F --> W
  F --> G
  F --> AG
  F --> AN
  W -->|asset.dart| G
  AN -->|definition.dart| G
  GEN --> AN
  F -.->|build_runner| GEN
  LINT -.->|分析服务器| F
```

| 包 | 允许依赖 | 禁止 |
| --- | --- | --- |
| `foxy` | 其余 4 个运行期/注解包 + Flutter 全套 | — |
| `foxy_widget` | 只 `foxy_game`（`asset.dart`） | 不引用应用实体、仓储、路由、全局状态 |
| `foxy_game` | `warcrafty`、`path`、`meta`（`definition.dart` 零第三方依赖） | 不依赖 Flutter、数据库、应用配置 |
| `foxy_agent` | `http` | 不依赖 Flutter、数据库、应用状态 |
| `foxy_annotation` | `foxy_game`（`definition.dart`）、`meta` | 只放注解定义，不依赖 Flutter 或数据库 |
| `foxy_generator` | `foxy_annotation`、`build`、`source_gen`、`analyzer` | 不依赖 Flutter |
| `foxy_lint` | `analysis_server_plugin`、`analyzer`、`path` | 独立插件，不被依赖 |

跨包只允许走各自 `lib/` 下的公开入口（`foxy_game` 为 `definition.dart` 与 `asset.dart`，其余为 `<包名>.dart`），禁止导入其他包的 `src/`。

---

## 3. 应用内分层

`foxy/lib/` 分 13 个层，由 `foxy_lint` 的 `layer_dependency_boundary` 强制矩阵约束。下图只画**文件数 ≥ 3 的边**，线宽表示被左侧层多少文件引用；文件数为 import 该层的**文件数**，不是 import 行数。

```mermaid
flowchart TB
  PAGE["page<br/>256 文件"]
  WIDGET["widget<br/>25 文件"]
  VM["view_model<br/>184 文件"]
  UC["use_case<br/>27 文件"]
  REPO["repository<br/>171 文件"]
  INFRA["infrastructure<br/>42 文件"]
  EVENT["event<br/>2 文件"]

  subgraph data["数据与常量"]
    ENTITY["entity<br/>167 文件"]
    MODEL["model<br/>13 文件"]
    CONST["constant<br/>11 文件"]
    EXC["exception<br/>1 文件"]
  end

  ROUTER["router<br/>13 文件"]
  THEME["theme<br/>2 文件"]

  PAGE ==>|247| WIDGET
  PAGE ==>|239| VM
  PAGE ==>|213| EXC
  PAGE ==>|133| ENTITY
  PAGE -->|75| PAGE
  PAGE -->|68| ROUTER
  PAGE -->|28| THEME
  PAGE -->|16| MODEL
  PAGE -->|4| INFRA
  PAGE -->|4| UC

  WIDGET -->|13| WIDGET
  WIDGET -->|11| VM
  WIDGET -->|4| THEME
  WIDGET -->|4| ENTITY
  WIDGET -->|4| EXC
  WIDGET -->|4| INFRA
  WIDGET -.->|3 豁免| REPO
  WIDGET -.->|1 豁免| UC

  VM ==>|168| INFRA
  VM ==>|165| ENTITY
  VM ==>|165| REPO
  VM ==>|160| EVENT
  VM -->|171| VM
  VM -->|23| MODEL
  VM -->|16| UC
  VM -->|9| EXC

  UC -->|19| INFRA
  UC -->|16| REPO
  UC -->|15| ENTITY
  UC -->|14| UC
  UC -->|13| EVENT
  UC -->|10| MODEL
  UC -->|9| EXC
  UC -->|5| CONST

  REPO ==>|166| ENTITY
  REPO ==>|164| INFRA
  REPO -->|170| REPO
  REPO -->|29| MODEL
  REPO -->|1| EXC

  EVENT -->|1| ENTITY
  EVENT -->|1| MODEL
  EVENT -->|1| INFRA

  INFRA ==>|31| INFRA
  INFRA -->|6| CONST
  INFRA -->|5| MODEL
  INFRA -->|5| EXC

  ENTITY -->|5| CONST
  ENTITY -->|1| MODEL
  MODEL -->|2| CONST
  CONST -->|1| MODEL
  THEME -->|1| MODEL
  ROUTER -->|9| ROUTER
  ROUTER -->|4| ENTITY
  ROUTER -->|1| MODEL
  ROUTER -.->|1 生成物| PAGE
```

线宽（`==>`）只表示量级，不代表合法性。**虚线只有两处，且都不是规则违例：**

- `widget → repository` / `widget → use_case`：`widget/picker/delegate/` 整目录被 `isWidgetPickerDelegateFile()` 豁免，`foxy_locale_picker_delegates.dart` 另加 `// ignore: foxy_lint/layer_dependency_boundary`。
- `router → page`：只来自 `router.gr.dart` 一个生成文件，规则对 `.g.dart` 直接跳过。

`constant/ ↔ model/` 是唯一的双向环，但量极小（`model → constant` 2 个文件、`constant → model` 1 个文件），视觉上不应与主干线等重。

**这张图会误导的两点，读图时请修正：**

1. **`page → exception` 213 个文件看起来像重度依赖**，实际全部指向同一个 `foxy_exceptions.dart`（7181 字节，放异常类型）。它的量说明「异常类型被到处引用」，不说明耦合。
2. **`view_model → infrastructure` 168 个文件、`repository → infrastructure` 164 个文件**，其中绝大多数是 `mysql_error_util` / `parse_util` 这类工具（161 / 72 条），只有 19 个 VM 真正调用 `LoggerUtil`。这是「工具函数放在 infrastructure」的必然结果，不是业务层穿透基础设施。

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
  subgraph file["foxy_game（asset.dart）"]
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
