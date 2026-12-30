# Foxy

Foxy 是面向 AzerothCore（WoW 3.3.5）的桌面数据库编辑器，支持编辑世界数据、同步客户端 DBC、生成 MPQ 补丁和提取游戏图标。可通过 AI 助手「博学者」用自然语言查询游戏数据。

Windows 便携版下载 · [稳定版](https://github.com/CalsRanna/foxy/releases/latest) · [Nightly 每日测试版](https://github.com/CalsRanna/foxy/releases/tag/nightly)

**试用 Nightly 前请备份数据。** 稳定版使用 `foxy`，Nightly 使用 `foxy_nightly`，首次使用 Nightly 需重新导入 DBC。连接同一套 AzerothCore 时，世界库、角色库和认证库仍然共享。切回稳定版不会撤销对世界库的编辑。需要完全隔离时，请使用单独的测试实例。

## 功能特性

- **数据表管理**。编辑生物、物品、任务、法术、游戏对象、对话菜单、SmartAI、掉落模板、条件及 DBC 数据。支持分页筛选、详情表单、关联子表、复制、删除和复合主键。
- **反向引用查询（Where Used）**。已保存且支持反查的记录可在详情页顶栏点击引用查询按钮，或按 `⌘U`/`Ctrl+U`。Foxy 只查询 `ReferenceGraph` 登记的来源表和字段，按表展示命中列和前 50 条记录，可跳转到支持的详情页。未导入的 DBC 表会跳过并提示。
- **数据体检**。从侧栏打开「数据体检」，按规则检查世界库和已导入的 DBC 数据，定位断链引用、掉落循环和掉落组概率异常等问题。问题详情列出来源表、记录和字段，有对应编辑页时可直接跳转修复。
- **跨模块搜索**。按 `⌘K`/`Ctrl+K` 打开快速跳转，输入编号或名称搜索物品、生物模板、任务和法术。
- **博学者**。在世界库、角色库、认证库和 Foxy 库中执行只读查询，支持筛选、排序、分页、分组统计、字段语义查询（含动态条件列分支解释）、关联记录展开，以及游戏实体搜索（`search_game_entities`）、活动变更查询（`list_activity_changes`）、Foxy 界面入口指引（`find_foxy_feature`）和各库表覆盖统计（`list_foxy_table_coverage`）。支持与编辑界面双向打通：回复中的 `foxy://` 链接可直达对应详情页、列表页或设置分区；详情页点击「向博学者询问此记录」（或按 `⌘L`/`Ctrl+L`）可新建空白会话并挂载当前记录上下文与关键字段摘要。
- **中文本地化**。可在「设置 → 偏好与助手」启用「使用独立本地化表」，优先展示 `*_locale` 表中的文本，也可编辑 DBC 的 16 语言字段。
- **DBC 同步与 MPQ 导出**。后台 isolate 执行 DBC 导入与导出，支持进度、取消和完整性校验；支持打包为客户端 MPQ 补丁，或一键同时导出服务端 DBC 与客户端 MPQ（仅读库一次）。
- **图标提取**。从客户端 MPQ 归档提取 BLP 图标，支持 DXT1、DXT3、DXT5 解码、本地缓存和内存 LRU 缓存。
- **活动日志**。创建、更新、删除和复制操作记录到 `foxy.activity_log`，可在工作台查看最近动态，支持字段级变更 Diff 详情、SQL 补丁导出与事务回滚（撤销）。
- **Windows 便携版更新**。支持检查新版本、取消下载、SHA-256 校验和重启后替换程序。
- **首次引导**。连接数据库后，可按需配置客户端和服务端目录。点击「进入应用」后，Foxy 会按已配置的目录检查并导入 DBC 或提取图标。跳过的项目可在设置中补做。依赖 DBC 的功能需先导入对应表，例如传送点列表需要地图表 `dbc_map`。
- **桌面操作**。支持外观主题与系统界面字体切换、窗口尺寸记忆、右键菜单和面包屑导航。快捷键统一注册在 `FoxyShortcut`，常用包括快速跳转 `⌘K`/`Ctrl+K`、保存表单 `⌘S`/`Ctrl+S`、引用查询 `⌘U`/`Ctrl+U`、向博学者询问当前记录 `⌘L`/`Ctrl+L`、展开/收起侧栏 `⌘B`/`Ctrl+B`、打开设置 `⌘,`/`Ctrl+,`，以及一键导出 DBC + MPQ `⌘⇧E`/`Ctrl+Shift+E`。

## 技术栈

- **Flutter Desktop**(Windows 为主,macOS / Linux 亦构建)
- **Dart 3.13+** / Flutter 3.47.x stable
- **laconic + laconic_mysql**:查询构建器与 MySQL 驱动
- **signals / signals_flutter**:响应式状态管理
- **shadcn_ui + hugeicons_stroke_font** 界面组件与图标
- **auto_route**:声明式路由;**get_it**:依赖注入
- **build_runner + source_gen**:自研代码生成器
- **warcrafty**:DBC/MPQ/BLP 解析

## 仓库结构

本仓库使用 Dart pub workspace，包含九个包。

```
foxy/
├── packages/
│   ├── foxy/                 # Flutter 应用(唯一可运行包)
│   │   ├── lib/              # 应用源码(见下方架构)
│   │   ├── test/             # 按契约测试、分区测试与集成测试分类
│   │   ├── tool/             # 发布工具与更新器
│   │   └── windows|linux|macos/  # 平台工程
│   ├── foxy_agent/           # 纯 Dart 的 Responses 客户端、会话与只读工具
│   ├── foxy_annotation/      # 代码生成注解定义(Entity/Repository/ViewModel)
│   ├── foxy_core/            # 纯 Dart 运行时底座（数据库、事务、迁移、事件总线、配置、异常、日志与多语言字段表）
│   ├── foxy_game/            # 纯 Dart 游戏定义（definition.dart）与客户端资产读写（asset.dart）
│   ├── foxy_i18n/            # 纯 Dart 国际化（文案目录、类型化词条访问器、生成器与词条校验）
│   ├── foxy_generator/       # source_gen 代码生成器(读注解,产出 .g.dart)
│   ├── foxy_lint/            # 项目专属 analyzer 插件
│   └── foxy_ui/          # Flutter 共用组件、游戏图标显示及其测试
├── doc/                      # 架构图、路线图、模块开发清单与代码生成系统文档
├── check.sh                  # 本地与 CI 共用的排序、格式、分析与分包测试
├── compose.yaml              # 本地 MySQL、AzerothCore 数据与 DBC 初始化
└── pubspec.yaml              # workspace 根
```

## 架构概览

核心设计：**注解声明 + 代码生成**。手写代码只通过 `@Foxy*` 注解声明「表是什么」，机械样板（列表行 DTO、完整实体、仓库 CRUD、表单控制器、ViewModel 信号、游戏数据字段语义注册表、模块功能目录与表/主键路由注册表）由六个 build_runner builder 生成到 `.g.dart` / `.routes.g.dart` 文件，手写类通过 `with` 混入生成的 mixin 或直接消费生成的注册表。

```
Page (SignalBuilder 订阅) ──► ViewModel (signals + 表单控制器) ──► UseCase / Repository ──► MySQL
                                                        └──► EventBus ──► ActivityLogListener ──► foxy.activity_log
```

- **Entity**:`@FoxyBriefEntity` / `@FoxyFullEntity` 声明表结构,物理列名只在此出现一次。
- **Repository**:`@FoxyRepository` / `@FoxyFilter` 生成分页查询、过滤、CRUD 与 `linkKey` 子表查询层。
- **ViewModel**:`@FoxyListViewModel` / `@FoxyDetailViewModel` 等生成列表/表单状态与控制器。
- **UseCase**:跨表事务逻辑(对话菜单、locale 同步等)手写,注入 `DatabaseTransaction`。

应用源码按 `app/`、`shared/`、`feature/` 三个顶层分区组织：

```text
packages/foxy/lib/
├── app/                     # 应用外壳、装配与全局目录
│   ├── catalog/             # 生成式功能目录、外键关系图谱（ReferenceGraph）、快捷键注册表、设置目录与表显示名
│   ├── di/                  # 分区依赖装配（shared / feature / game_data）
│   ├── router/              # auto_route 声明式路由、路由解析器（RouteResolver）与菜单定义
│   └── foxy_app.dart        # 应用主题与路由外壳
├── shared/                  # 跨功能复用的应用侧组件与平台适配
│   ├── form/                # 字段控制器与查询版本混入
│   ├── state/               # 基础状态 ViewModel
│   ├── platform/            # 窗口初始化、偏好存储、系统字体与更新器服务
│   └── ui/                  # 通用弹窗、表单作用域、实体/枚举/标志位/本地化选择器与 Markdown
├── feature/                 # 按业务域内聚的功能模块
│   ├── shell/               # 首次引导、主外壳、工作台、更多与设置页
│   ├── agent/               # 博学者对话界面、记录上下文、会话存储、角色库字段语义、只读工具与用例
│   ├── integrity/           # 反向引用查询（Where Used）与数据一致性工具
│   ├── data_sync/           # DBC 导入导出、MPQ 打包与图标提取工作流及后台 worker
│   ├── activity_log/        # 活动日志详情、SQL 补丁导出与事务回滚
│   ├── game_data/semantics/ # 引用图、活动日志和博学者共用的字段语义注册表
│   └── game_data/<domain>/  # 9 个游戏数据业务域（creature/dialogue/item/loot/quest/reference/rule/spell/world）
│                            # 各域内聚 entity / repository / view_model / use_case / semantics / picker / page
└── main.dart                # 应用入口
```

纯 Dart 运行时底座（MySQL 连接、事务、迁移、仓储混入、事件总线、业务异常、配置、日志、表单解析、DBC 表映射与多语言字段表）位于 `packages/foxy_core/`。各分区边界由 `foxy_lint` 的 `layer_dependency_boundary` 强制守护，新增文件的具体规则见 `CONVENTIONS.md`。

界面文案与国际化运行时（`locales/` 中英文目录、`FoxyTexts` 类型化词条访问器、分组 `Foxy*Messages` / `FoxyMessage` 消息常量、构建期生成器 `tool/generate_i18n.dart`）位于零运行时第三方依赖的纯 Dart 包 `packages/foxy_i18n/`，统一入口 `package:foxy_i18n/foxy_i18n.dart`，不依赖 Flutter 的底层包可从 `package:foxy_i18n/message.dart` 导入消息标识、分组常量和类型化消息入口 `FoxyMessageAccessors.msg`。`foxy_core` 与应用层直接从本包取文案，不经 `foxy_core` 转出；界面接入（`FoxyTextScope`、`FoxyLanguageMode` 语言选择状态）留在应用层。详见 [国际化说明](doc/i18n.md)。

布局、表格、分页、表单布局、上下文菜单、视觉设计 Token（字号/间距/圆角/图标尺寸）、快捷键芯片和游戏图标显示位于 `packages/foxy_ui/lib/src/`,应用统一通过 `package:foxy_ui/foxy_ui.dart` 使用。该包依赖 Flutter、`shadcn_ui`、`hugeicons_stroke_font`、`path` 和 `foxy_game`（仅导入 `asset.dart`）,不引用 `foxy` 的实体、仓储、路由或应用状态。`FoxyBlpIconProvider`、`FoxyGameAssetIcon` 和 `FoxyIconText` 是公开显示接口;`FoxyBlpDecoder` 及解码结果、异常类型是包内实现,不从公共入口导出。

游戏枚举、标志位、数值范围、Condition/SmartScript/GameObject/Disable 参数定义以及 `FlagItem`、`IntegerFieldSpec` 位于纯 Dart 包 `packages/foxy_game/` 的 `package:foxy_game/definition.dart` 入口（零第三方运行时依赖）;DBC 文件读写与头校验、MPQ 读取与打包、图标提取和路径规则位于同包的 `package:foxy_game/asset.dart` 入口。依赖方向为 `foxy → foxy_core / foxy_i18n / foxy_ui / foxy_game / foxy_agent / foxy_annotation`、`foxy_core → foxy_i18n / foxy_game / foxy_agent`、`foxy_game / foxy_agent / foxy_annotation / foxy_generator → foxy_i18n`、`foxy_ui → foxy_game` 与 `foxy_annotation → foxy_game`。组件渲染、引用对象查询、SQL 拼接、暂存表切换与任务编排留在应用与 `foxy_core` 中;提取的 BLP 原始文件由 `foxy_ui` 解码显示。

`foxy_agent` 提供 Responses 流式客户端、会话状态和只读工具。应用在 `feature/agent/use_case/` 实现 MySQL 查询与表目录，从 [`GameDataFieldSemantics`](packages/foxy/lib/feature/game_data/semantics/game_data_field_semantics.dart) 读取游戏数据字段语义（含动态条件分支），在 `feature/agent/semantics/` 补充角色库语义，在 `feature/agent/tool/` 提供 `find_foxy_feature`、`list_foxy_table_coverage`、`search_game_entities`、`list_activity_changes` 等工具，并在 `feature/agent/storage/` 保存会话。协议与工具接口见 [foxy_agent 文档](packages/foxy_agent/README.md)。

## 快速开始

### 我有一键端

如果你已经有本地可运行的 AzerothCore 一键端，无需安装 Flutter 或 Docker，直接按下面五步上手：

1. **下载并启动**：从 [GitHub Releases](https://github.com/CalsRanna/foxy/releases/latest) 下载 Windows 便携版 ZIP，**完整解压**到任意文件夹（不要在压缩包内直接双击），先启动一键端自带的 MySQL / MariaDB 服务，再运行解压目录中的 `foxy.exe`。
2. **MySQL 账号怎么填**：在连接界面依次填写「主机地址」「端口」「世界数据库」「用户名」「密码」。如果不清楚账号或端口，打开一键端服务端目录里的 `worldserver.conf`，找到 `WorldDatabaseInfo` 一行，其格式为 `主机;端口;用户名;密码;世界数据库`（例如 `127.0.0.1;3306;acore;acore;acore_world`），逐项对应填入即可。一键端常见端口为 `3306`（部分集成包会改为 `3307` 等端口，以配置文件为准）；所填账号需要对世界库有读写权限，并具备创建和迁移 `foxy` 元数据库的权限（常见为 `root` 或已授权账号）。
3. **连哪个库**：「世界数据库」填写存放物品、生物、任务、掉落等游戏数据的世界库名（AzerothCore 默认为 `acore_world`，部分一键端可能为 `world`），**不要**填写角色库（`acore_characters`）或认证库（`acore_auth`）。连接成功后，Foxy 会自动创建独立的 `foxy` 元数据库（Nightly 为 `foxy_nightly`）存放 DBC 工作表、收藏、活动日志与体检记录，不会向世界库添加多余的表。
4. **客户端在哪个盘（首次设置引导）**：连接后会弹出「首次设置引导」：
   - **第 1 步（客户端目录）**：选择你电脑上 WoW 3.3.5 客户端的**根目录**（无论在 C/D/E 哪个盘，确认该目录下直接包含 `Wow.exe` 和 `Data` 文件夹，且 `Data` 内有 `zhCN` 等含 `.mpq` 文件的语言目录；不要选桌面快捷方式、登录器目录，也不要直接选进 `Data\zhCN`）。用于提取游戏图标和导出客户端 MPQ 补丁。
   - **第 2 步（服务端目录）**：选择一键端服务端根目录（或包含 `dbc` / `data\dbc` 子目录的目录），Foxy 会自动向下定位 `.dbc` 文件所在目录，用于导入和导出服务端 DBC。
   - 如果暂时没有客户端或只想先改世界库，对应步骤可先点「跳过」，后续随时可在「设置 → 游戏环境」补配。
5. **连上后第一件事**：
   - **先备份**：动手改数据前，先备份世界库和服务端原始 `dbc` 目录，方便误改后回退。
   - **导入 DBC 与提取图标**：若已在引导中配好目录，点「进入应用」后 Foxy 会自动检查并引导导入 DBC 和提取图标；跳过的项目可在「设置 → 数据工具」手动执行（法术、传送点、部分名称与图标依赖已导入的 DBC）。
   - **小步验证闭环**：从侧栏打开「物品模板」或「生物模板」微调一条测试记录并保存；涉及 DBC 修改时到「设置 → 数据工具」执行「一键导出 DBC + MPQ」（`Ctrl+Shift+E`），顺手用侧栏「数据体检」确认无断链引用。
   - **导出后生效顺序（先服务端、后客户端）**：
     - **服务端**：确认新 DBC 已写入服务端 `dbc` 目录并重启 `worldserver` 使其加载（纯世界库表修改也可在 GM 控制台执行对应 `.reload <表名>`，例如 `.reload item_template`；DBC 改动需重启服务端）；
     - **客户端补丁**：确认 MPQ 补丁已放入客户端 `Data\zhCN\`。WoW 3.3.5 按补丁名排序覆盖，字母（`A`–`Z`）优先级高于数字（`4`–`9`），如果目录中已有 `patch-zhCN-Z.MPQ` 会覆盖默认的 `patch-zhCN-5.MPQ`，导出时可改用更高优先级文件名或合并补丁；
     - **清理缓存**：完全关闭 `Wow.exe` 后删除 `<客户端目录>\Cache\WDB\zhCN`（或整个 `Cache` 目录），再重新登录进游戏验收。

> 以下章节面向从源码构建或使用本地 Docker 环境的开发者。

### 环境要求

- Flutter 3.47.x stable 与 Dart SDK `^3.13.0`。CI 使用 Flutter 3.47.8。
- macOS 端构建需 macOS 12.0+(Flutter 3.47 与 file_selector_macos 0.9.5+2 起要求)与 Xcode,原生插件统一使用 Swift Package Manager,无需安装 CocoaPods
- MySQL 5.7 / 8.x 或 MariaDB 10.x（建议 utf8mb4，账号需有权限创建和迁移对应渠道的 Foxy 元数据库）

### Docker 准备本地数据库与 DBC

没有安装 AzerothCore 服务端时,可在仓库根目录通过一个 Compose 文件准备 Foxy 所需的数据:

```bash
docker compose up -d
docker compose logs -f db-import client-data
```

需要 Docker Engine / Docker Desktop(包含 Compose)。`database` 启动 MySQL 8.0,`db-import` 等数据库健康后导入官方 AzerothCore 数据,`client-data` 下载官方 v20.0 数据包并仅解压 DBC 到 `packages/foxy/data/azerothcore/dbc`。无需克隆或编译 AzerothCore。首次会下载约 1.2 GB 的数据压缩包及 Docker 镜像,需要联网;两个初始化容器成功退出(`Exited (0)`)是正常状态,MySQL 会持续运行。

Foxy 仍作为本机桌面应用运行,连接参数填写:

| 配置 | 默认值 |
| --- | --- |
| 主机 | `127.0.0.1` |
| 端口 | `63306` |
| 数据库 | `acore_world` |
| 用户名 | `root` |
| 密码 | `foxy_local_dev` |

首次引导没有游戏客户端时，可在客户端目录步骤点「跳过」。跳过 DBC 导入后，依赖这些表的列表暂时不可用。如需导入 DBC，在服务端目录步骤选择本机的 `<仓库目录>/packages/foxy/data/azerothcore`，然后点击「进入应用」。该目录不需要服务端程序。Foxy 会自动创建元数据库（稳定版为 `foxy`，Nightly 为 `foxy_nightly`）。DBC 文件位于本机目录，不能填写容器内的 `/data` 路径。

MySQL 数据保存在命名卷,DBC 保存在已被 Git 忽略的 `packages/foxy/data/` 目录。再次启动会保留已有 DBC 文件,不会覆盖 Foxy 导出的修改。日常停止使用 `docker compose stop`,重新启动使用 `docker compose up -d`;`docker compose down` 保留数据,而 `docker compose down -v` 会删除数据库卷。

如果此前已下载到仓库根目录的 `data/azerothcore/`，请在启动新版 Compose 配置前退出 Foxy，停止 `client-data` 服务，并将 `azerothcore/` 整体移到 `packages/foxy/data/`。保留其中的 `.dbc-v20.0` 下载标记，并在 Foxy 的「游戏环境」中重新选择服务端目录，即可继续使用已有 DBC。

可在第一次启动前通过环境变量 `FOXY_MYSQL_PORT`、`FOXY_MYSQL_PASSWORD` 修改端口和密码;数据库卷初始化后修改变量不会更改现有 MySQL 密码。默认只绑定本机回环地址。AzerothCore 官方镜像目前仅提供 x86_64 版本,Compose 已指定 `linux/amd64`,ARM 电脑需要 Docker 的 x86_64 仿真支持。

上游参考:[AzerothCore Docker 配置](https://github.com/azerothcore/acore-docker)、[客户端数据 v20.0](https://github.com/wowgaming/client-data/releases/tag/v20.0)。

### 运行

Windows 便携版可从 GitHub Releases 下载 ZIP，完整解压后在解压目录运行 `foxy.exe`。

从仓库根目录执行以下命令。

```bash
cd packages/foxy
flutter pub get
flutter run -d windows
```

修改注解、路由或生成器后，在 `packages/foxy` 中运行 `dart run build_runner build` 重新生成代码。各包的验证命令见下方测试说明。

macOS 使用 `flutter run -d macos` 或 `flutter build macos --release`,Flutter 会自动生成并解析 Swift Package Manager 插件依赖。使用 Xcode 时打开 `packages/foxy/macos/Runner.xcworkspace`。新增原生插件时需确认其 macOS 实现支持 Swift Package Manager。

Linux 使用 `flutter run -d linux`。

### 配置

Foxy 将数据库连接、游戏目录和模型服务商设置写入运行目录下的 `config.yaml`。首次运行可通过界面填写。下面是使用本地 Compose 数据并跳过图标提取后的配置示例，目录改为本机实际路径。

```yaml
host: 127.0.0.1
port: 63306
database: acore_world
username: root
password: foxy_local_dev
use_ssl: false
server_dir: D:/foxy/packages/foxy/data/azerothcore
dbc_dir: D:/foxy/packages/foxy/data/azerothcore/dbc
client_setup_skipped: true
```

在「设置 → 游戏环境」选择服务端根目录时，Foxy 会定位 DBC 子目录并保存 `server_dir` 和 `dbc_dir`。选择客户端根目录 `client_dir` 后，Foxy 会识别 MPQ 目录并保存到 `mpq_dir`。一键导出、DBC 导入导出、MPQ 导出和图标提取均位于「数据工具」。

### 切换更新渠道

Windows 版可在「设置 → 关于 Foxy → 更新渠道」选择稳定版或 Nightly。在弹窗中点击「保存」只会将选择写入本地，不会立即检查更新。下次手动或自动检查更新时，Foxy 会使用所选渠道。点击「下载并切换」并重启后才会切换版本。即使最新稳定版的版本号低于当前 Nightly，也可以切回。

`config.yaml` 中的 `update_channel` 可设为 `stable` 或 `nightly`，未设置时跟随当前运行版本。此选项只决定检查哪个渠道。运行中的程序始终使用自身渠道的元数据库，两边分别建库和迁移，不互相复制 DBC、收藏、活动日志和完整性检查记录。切回原渠道会重新使用该渠道已有的数据。

### 使用博学者

1. 在「设置 → 偏好与助手 → AI 模型」填写兼容 Responses 协议的服务商 Base URL、模型名称和 API Key。Foxy 会向 `{Base URL}/responses` 发送请求。本地服务允许匿名访问时，API Key 可留空。
2. 打开侧栏「博学者」开始对话。查询步骤可展开，回复支持 Markdown 和代码复制。支持推理摘要的模型可在配置中启用该选项。

助手通过 `query_sql` 查询目录中的基础表，复用当前 MySQL 连接及其 `SELECT` 权限。角色库和认证库默认使用 `acore_characters` 和 `acore_auth`，可通过 `config.yaml` 中的 `characters_database` 和 `auth_database` 覆盖，修改后重启 Foxy。认证库的 `account` 只开放非凭据字段，`secret_digest` 不在查询目录中。

对话内容和工具查询结果会发送给配置的模型服务商。会话自动命名，关闭后可继续。数据库密码和模型 API Key 以明文保存在本机的 `config.yaml` 中。

### 本地数据

源码运行时，运行目录为 `packages/foxy/`。便携版使用解压目录。以下路径均相对于运行目录，`config.yaml` 和 `data/` 已被 Git 忽略。

| 路径 | 内容 |
| --- | --- |
| `config.yaml` | 数据库、游戏目录、编辑偏好和模型服务商设置 |
| `data/azerothcore/` | Docker Compose 准备的 DBC 文件和下载标记 |
| `data/session/` | 博学者的会话记录、标题和续聊上下文 |
| `data/icon/` | 从游戏客户端提取的图标缓存 |
| `data/cover/` | 首次引导使用的自定义封面 |
| `data/error.log` | 本次运行的警告和错误日志，每次启动时清空，反馈问题时可附上 |

## 测试

在仓库根目录可运行 `./check.sh` 一次性执行成员排序、格式化、工作区 `dart analyze` 与全部分包测试；也可在 `packages/foxy` 中单独运行 `flutter analyze` 和 `flutter test`。应用测试按被测职责和跨模块行为组织。

- **跨模块契约测试**（`test/contract/`）：覆盖 `codegen`（生成产物序列化/主键/刷新）、`database_editing`（复合主键与编辑查询语义）、`editor`、`game_data`（实体/仓储/DBC 映射对游戏定义的使用）与 `identity`（活动日志 ID、locale 草稿、路由面包屑），纯内存运行。
- **分区测试**（`test/app/`、`test/shared/`、`test/feature/`、`test/tool/`）：与 `lib/` 分区目录及更新器工具一一对应，覆盖主题与目录、表单与选择器、博学者、DBC/MPQ 同步、活动日志及各业务域页面与流程。
- **集成测试**（`test/integration/`，标签 `integration`）。使用真实 MySQL 验证建库与迁移、仓储读写、DBC 导入导出往返，以及博学者的统计与引用展开。默认跳过。本地可先运行 `docker run -d --rm -p 127.0.0.1:3307:3306 -e MYSQL_ROOT_PASSWORD=foxy mysql:8.0` 创建一次性实例，待 MySQL 就绪后执行 `flutter test test/integration --tags integration --run-skipped -j 1`。追加 `--dart-define=FOXY_CHANNEL=nightly` 可验证 Nightly。重建当前渠道元数据库和替换其中 `dbc_*` 表的用例分别通过 `FOXY_TEST_MYSQL_ALLOW_DROP=1`、`FOXY_TEST_MYSQL_ALLOW_DBC_WRITE=1` 在一次性实例上启用。
- **运行时底座测试**（`packages/foxy_core/test/`）：在该包目录运行 `dart test`，覆盖配置解析、数据库连接与事务、迁移运行器、异常映射、表单解析与日志工具。
- **国际化测试**（`packages/foxy_i18n/test/`）：在该包目录运行 `dart test`，覆盖中英文词条完整性、参数与复数规则、引用词条与生成器输入校验。
- **助手核心测试**（`packages/foxy_agent/test/`）。在包目录运行 `dart analyze` 和 `dart test`，覆盖 Responses 流式协议、工具调用、统计和引用展开。应用侧的会话存储、只读查询适配和交互测试位于 `packages/foxy/test/feature/agent/`。
- **生成器测试**(`packages/foxy_generator/test/`):`dart test` 纯 Dart 运行。
- **lint 测试**(`packages/foxy_lint/test/`):analyzer 官方测试框架。
- **组件测试**(`packages/foxy_ui/test/`):在该包目录运行 `flutter test`,覆盖表单布局、动态 Tab、表格滚动保持、BLP 像素解码、图片缓存和显示。BLP/PNG 样本随测试保存在该包中。
- **游戏定义与资产测试**(`packages/foxy_game/test/`):在该包目录运行 `dart test`,`test/definition/` 覆盖枚举、标志位、动态参数含义和标签展开（验证与 AzerothCore 服务端取值的一致性），`test/asset/` 覆盖 DBC 读取、写入与往返、头校验、文件替换、MPQ 打包读取与图标提取。数据库同步、任务取消与工作流测试仍留在 `foxy`。

## 构建与发布

推送 `v*` tag 会触发发布流水线 `.github/workflows/release.yml`。

1. 更新 `packages/foxy/pubspec.yaml` 的 `version`，并在 `packages/foxy/CHANGELOG.md` 添加 `## vX.Y.Z`，流水线按 tag 读取对应段落。
2. 提交改动后，运行 `git tag vX.Y.Z && git push origin vX.Y.Z`。
3. 发布作业构建 Windows 版与更新器，打包 ZIP，生成包含 SHA-256 和最近三条发布记录的 `latest.yaml`，并发布 GitHub Release。

如需重跑发布，可删除该 tag 后重新推送。同一 tag 的新任务会取消仍在进行的发布任务。

[`ci.yml`](.github/workflows/ci.yml) 在推送到 `main` 或发起指向 `main` 的 PR 时运行。Windows 作业先在 CI 工作区清除并重新生成 `packages/foxy/lib` 下的 `*.g.dart` 和 `*.gr.dart`，如有新增、修改或删除的文件就会报错。通过后运行与本地相同的 [`check.sh`](check.sh)。Linux 作业在 MySQL 8 容器中分别验证稳定版和 Nightly 的数据库行为。

稳定版从 `releases/latest/download/latest.yaml` 检查更新，依次比较版本号和构建号。启用自动检查后，进入工作台时只检查所选渠道。每个渠道检查成功后 24 小时内跳过自动检查。也可在「设置 → 关于 Foxy」手动检查更新，或直接跳转 GitHub Releases 查看更新日志。

新版更新器会保留 `config.yaml`、`data/azerothcore/`、`data/session/`、`data/icon/`、`data/cover/`、`data/error.log` 和旧 `session/`。从会话仍存放在运行目录 `session/` 的旧版升级时，请先退出 Foxy 并备份该目录，再将新版 ZIP 覆盖解压到原目录。如果 `data/session/` 尚未创建，新版首次打开助手时会迁移旧目录。

### Nightly 每日测试版

[`nightly.yml`](.github/workflows/nightly.yml) 计划于北京时间每天 03:17 运行，也可在 GitHub Actions 的 **Nightly Windows → Run workflow** 选择 `main` 手动触发。只构建当前 `main` 上通过推送 CI 且尚未发布为 Nightly 的最新提交。首次发布从最近稳定版起收集提交说明，后续从上一次 Nightly 起收集，无需修改版本文件或更新日志。

工作流更新固定的 `nightly` 预发布，保留最近三个 Windows ZIP 供手动回退，更新日志仅包含本次提交列表。选择 Nightly 后从 `releases/download/nightly/nightly.yaml` 检查更新，同渠道按工作流运行编号比较新旧。反馈问题时请附上「关于 Foxy」中的日期、短提交 SHA 和构建号。

## 文档

- [CONVENTIONS.md](CONVENTIONS.md) — 项目硬性约定(命名、代码生成铁律、lint、错误处理、UI、数据库、测试)
- [doc/architecture.md](doc/architecture.md) — 架构图（系统总览、包依赖、应用内分层、代码生成流水线、运行时数据流、模块地图与基础设施）
- [doc/i18n.md](doc/i18n.md) — 界面语言与国际化开发说明（YAML 词条、生成器、消息模型与静态守卫）
- [doc/roadmap.md](doc/roadmap.md) — 产品路线图（`v1.5` 至 `v2.0` 交付规划、远期探索方向及关键设计约束）
- [doc/codegen/README.md](doc/codegen/README.md) — 代码生成系统架构
- [doc/codegen/usage.md](doc/codegen/usage.md) — 模块开发指南
- [doc/codegen/generators.md](doc/codegen/generators.md) — 生成器实现详解
- [doc/codegen/extending.md](doc/codegen/extending.md) — 扩展生成器
- [doc/module-workflow.md](doc/module-workflow.md) — 按独立入口、父页子表或双入口选择模块开发与验收步骤
- [packages/foxy/CHANGELOG.md](packages/foxy/CHANGELOG.md) — 版本更新记录

## 许可

[MIT](LICENSE) © 2026 Cals Ranna
