# CONVENTIONS.md

Foxy 的项目级**硬性约定**（可判定的规则，不是建议）。行为准则见 `AGENTS.md`；架构与流程见 `README.md` 与 `doc/`；新增模块的逐步执行清单见 `doc/module-workflow.md`。

## 1. 语言与文案

- 代码注释一律英文（`//`、`///`、yaml `#`）。Dart 注释与测试描述（`test`/`testWidgets`/`testGoldens`/`group`）由 `foxy_lint` 的 `english_comments` / `english_test_descriptions` 强制；YAML 注释由 `packages/foxy_lint/test/comment_language_test.dart` 拦截。
- 界面文案以中文为基准并同步维护英文。文档（README / AGENTS / CONVENTIONS / doc）用中文。
- 技术日志和内部诊断消息一律英文，包括代码生成的日志、测试断言诊断消息与命令行工具的诊断输出。
- 异常消息一律英文 —— 由 lint `no_chinese_throw` 强制。
- `lib/` 导入统一 `package:` 绝对路径，禁止相对导入（`always_use_package_imports`，在工作区根 `analysis_options.yaml` 开启并由全部 9 个成员包继承；`test/` 目录下引入同目录私有测试辅助文件不受此限）。
- 提交信息 `type(scope): description`，描述用英文，如 `feat(codegen): add parent-key query layer`；主干分支 `main`。

### 界面文案国际化

- 新增产品文案写入 `packages/foxy_i18n/locales/zh-CN/` 和 `en-US/` 的 YAML。中文定义参数类型，英文只写占位符名称。路径、引用和校验规则见[国际化说明](doc/i18n.md)。
- 在 `packages/foxy_i18n` 运行 `dart run tool/generate_i18n.dart`，提交同步生成的词条 ID、消息常量、访问器和预编译目录。禁止手改生成文件。根目录的 `./check.sh` 校验产物是否同步，并通过 `dart run tool/check_unused_i18n.dart` 拦截未在 `lib/` 引用的死词条。
- 页面在构建时从 `context.t` 读词。跨层或排队的提示使用 `FoxyTexts.msg` 创建 `FoxyMessage`，仅构造消息的底层代码从 `message.dart` 使用同一实例 `FoxyMessageAccessors.msg`（无参数消息可直接引用分组生成的 `Foxy*Messages` 编译期常量），展示时由 `context.t.resolve` 解析。保留用户输入、游戏数据和历史记录原值。
- 产品文案统一由 YAML 管理。编译期注解、枚举、菜单、设置项、表显示名和静态游戏定义引用分组生成的 `Foxy*Messages` 常量（如 `FoxyMetadataMenuMessages`、`FoxyMetadataTableMessages`、`FoxyMetadataCreatureMessages`、`FoxyFilterMessages`、`FoxyTabMessages`、`FoxyGameItemMessages`，类型为 `FoxyMessage`）；`foxy_ui` 独立使用时使用 `FoxyUiStrings.fallback` 中文兜底，由 `FoxyTextScope` 注入 `FoxyUiLabels` 提供当前译文。静态标签在显示时用 `context.t.resolve` 解析，禁止按译文判断业务逻辑。
- 生成代码引用 `FoxyTexts` / `FoxyMessage` 时，由其 `part` 宿主文件导入 `package:foxy_i18n/foxy_i18n.dart`。生成器只产出 `.g.dart` 片段，不写入 import，宿主文件须自行保证导入。
- 依赖 UI 组件的 `FoxyTextScope` 放在 `shared/ui`，界面语言偏好枚举 `FoxyLanguageMode` 放在 `shared/state`。
- `page`、`shared/ui`（`foxy_text_scope.dart` 兜底除外）、`view_model`、`entity`、`picker`、`foxy_ui`（`foxy_ui_labels.dart` 兜底除外）与 `foxy_game` 中禁止直接引用 `FoxyTexts.chinese` 或硬编码中文字符串字面量（含中文/全角标点）—— 由 lint `no_hardcoded_chinese_texts` 强制。面向 LLM 工具/提示词和历史库表快照的规范中文留在非 UI 角色中显式传入。

## 2. 命名与结构

命名与文件布局在**代码生成时**校验：

- 类名 ↔ 文件名 snake_case：`XxxEntity` ↔ `xxx_entity.dart`，`XxxRepository` ↔ `xxx_repository.dart`，`XxxViewModel` ↔ `xxx_view_model.dart`；列表行 DTO 为 `BriefXxxEntity`。
- 列表查询方法名为 `getBrief` / `count` 加 `pluralize` 生成的复数名，如 `getBriefGemProperties` / `countGemProperties`。单条记录的方法名为 `getXxx` / `storeXxx` / `updateXxx` / `destroyXxx` / `createXxx` / `copyXxx`，过滤器类为 `XxxFilter`。
- 参与生成的 Entity、Repository 和 ViewModel 必须声明 `part 'xxx.g.dart';` 并混入 `_XxxMixin`。实体还需保留委托工厂 `factory Xxx.fromJson(...) => _XxxMixin.fromJson(...);`。
- 注解统一通过 `package:foxy_annotation/foxy_annotation.dart` 导入。生成器声明见 [foxy_generator/build.yaml](packages/foxy_generator/build.yaml)，扫描范围以 [foxy/build.yaml](packages/foxy/build.yaml) 的 `generate_for` 为准。范围外的文件会被**静默跳过**。
- 物理列名只在 `@FoxyFullField('column')` 出现一次，其余从 Entity 派生。

9 个 workspace 包与主应用三元分区职责：

- `foxy_game` 是纯 Dart 游戏领域包，按双公开入口划分为 `package:foxy_game/definition.dart`（枚举、标志位、数值范围、动态参数元数据、`FlagItem`、`IntegerFieldSpec`，零第三方运行时依赖）与 `package:foxy_game/asset.dart`（DBC 文件读写与头校验、MPQ 读取与打包、图标提取及路径规则）；不设合并总入口，禁止跨包导入 `src/`。
- `foxy_agent` 是纯 Dart 包，放 Responses 流式客户端、会话状态与内置只读工具；入口为 `package:foxy_agent/foxy_agent.dart`，禁止跨包导入 `src/`。
- `foxy_i18n` 是零运行时第三方依赖的纯 Dart 国际化包（零 Flutter 依赖），完整运行时入口为 `package:foxy_i18n/foxy_i18n.dart`，底层包可只导入 `package:foxy_i18n/message.dart` 获取 `FoxyMessageId`、`FoxyMessage`、分组编译期消息常量（`Foxy*Messages`）和 `FoxyMessageAccessors.msg` 而不拉入预编译数据表，禁止跨包导入 `src/`。集中放置文案目录（`locales/`，业务模块在 `modules/*.yaml`，游戏静态定义按领域在 `game/*.yaml`）、类型化词条访问器（`FoxyTexts` / `FoxyTexts.msg`）、分组编译期消息常量（`Foxy*Messages`）以及构建期编译器与生成器（`tool/`）。`foxy_core` 与应用层从本包取文案，不经 `foxy_core` 转出。
- `foxy_core` 是纯 Dart 运行时底座包（零 Flutter/桌面插件依赖），统一入口为 `package:foxy_core/foxy_core.dart`，禁止跨包导入 `src/`。集中放置数据库连接、事务、Schema 迁移（`src/database/migration/`）、`RepositoryMixin` / `DbcLocaleRepositoryMixin`、活动日志核心记录与事件（`ActivityLogEntity` / `ActivityActionType` / `ActivityLogDetails` / `ActivityLogRepository` / `ActivityLogService` / `ActivityLogListener` / `EventBus` / `EntityWrittenEvent`）、业务异常（`FoxyException`）、配置与目录解析（`ConfigUtil` / `ServerDirResolver` / `CoverSelector`）、技术日志（`LoggerUtil`）、纯 Dart 表单解析/格式化、DBC schema 与多语言字段注册表（`DbcDefinitions` / `DbcLocaleFields` / `DbcLocale`）、数据库多语言事务用例（`ApplyDatabaseLocaleChangesUseCase`）。
- `foxy_ui` 放项目共用的无业务依赖视觉主题与 UI 组件（统一入口 `FoxyTheme`、`FoxyThemeData`、`FoxyColorScheme`、`FoxyThemeTransition`、布局含 `FoxyDetailPageLayout` 与 `FoxyPageHeader`、表格含 `FoxyTableLayoutUtil` 与 `FoxyListToolbarScope`、分页、表单布局、上下文菜单与游戏图标显示），UI 层通过 `package:foxy_ui/foxy_ui.dart` 使用，非 UI 配置/状态层通过纯 Dart 入口 `package:foxy_ui/foxy_theme_model.dart` 导入 `FoxyThemeMode` / `FoxyThemePreset`，禁止跨包导入其 `src/`。文件名以 `foxy_` 开头，公开类以 `Foxy` 开头、私有类以 `_Foxy` 开头。
- `foxy_annotation` / `foxy_generator` / `foxy_lint` 为纯 Dart 注解、代码生成与静态分析插件包（`foxy_generator/lib/src/` 按 `shared/`、`entity/`、`repository/`、`view_model/`、`catalog/`、`semantics/` 分组）。
- 主应用 `packages/foxy/lib/` 分为 `main.dart` 与 3 个顶层分区：
  - `app/`：应用外壳 `foxy_app.dart`、模块化装配 `app/di/`（`di.dart`、`shared_di.dart`、`feature_di.dart`、`game_data_di.dart`）、路由与菜单定义 `app/router/`、全局功能目录与元信息 `app/catalog/`（`FoxyFeatureCatalog`、`FeatureDomain`、`FoxyShortcut`、`SettingSection`、`TableDisplayNames` 等）。
  - `shared/`：绑定 Flutter / Signals / 桌面插件的应用共享层，严禁依赖 `feature/` 或业务 `repository`/`use_case`。细分为 `shared/form/`（`FieldController`、`QueryVersionMixin`）、`shared/state/`（`FoxyStateViewModel`）、`shared/platform/`（`SharedPreferencesUtil`、`SystemFontService`、`UpdateService`、`UpdateSwapper`、`WindowInitializer`）、`shared/ui/`（`dialog/`、`form/`、`picker/`、`common/`）。
  - `feature/`：所有垂直业务模块：
    - `feature/shell/`：壳页面与全局视图（`bootstrap`、`scaffold`、`dashboard`、`more`、`setting` 及壳页专用组件）。
    - `feature/agent/`：博学者完整闭环（`model/`、`storage/`、`semantics/`、`tool/` 全部 4 个内置工具、`use_case/`、`view_model/`、`page/`）。
    - `feature/integrity/` 负责反向引用查询与数据完整性检查（`model/`、`repository/`、`use_case/`、`view_model/`、`page/`）。
    - `feature/data_sync/`：DBC/MPQ/图标同步工具完整闭环（`repository/dbc_export_repository.dart`、`model/`、`worker/`、`use_case/`、`view_model/`、`page/`）。
    - `feature/activity_log/`：活动日志展示、SQL 导出与回滚用例（`use_case/`、`page/`）。
    - `feature/game_data/semantics/` 维护各业务域共用的字段语义注册表 `GameDataFieldSemantics` 与 `IntegerFieldSpec` 到 `ColumnSemantics` 的共享转换器 `IntegerFieldSemantics`。引用图、活动日志和博学者共用这份数据。条件分支放在所属域的 `semantics/`，博学者专用的角色库语义留在 `feature/agent/semantics/`。
    - `feature/game_data/<domain>/`：全部游戏表按 9 个业务域归仓（`creature`、`item`、`quest`、`spell`、`loot`、`world`、`dialogue`、`rule`、`reference`），每域内部按 `<domain>_di.dart`、`entity/`、`repository/`、`view_model/`、`use_case/`（按需）、`semantics/`（按需）、`picker/`（`<domain>_entity_picker_delegates.dart` 与 `<domain>_locale_picker_delegates.dart`）、`page/` 统一组织。
- Linux 与 Windows 的原生启动代码统一放各自的 `runner/`，平台根目录的 CMake 配置通过 `add_subdirectory("runner")` 引入；`flutter/` 保留 Flutter 管理的构建与插件注册文件。

## 3. 代码生成铁律

- **禁止手改 `*.g.dart` 和 `*.gr.dart`**。修改生成输入后，编译前按[模块开发清单](doc/module-workflow.md)重新生成，相关产物随源码提交。定制行为在手写类中[覆写生成方法](doc/codegen/usage.md#覆写模式)。
- 主表仓库用 `@FoxyRepository(listQuery: true)` 声明列表查询，子表用 `linkKey` 声明关联键。独立列表页用一个顶层 `const` 声明 [FoxyListModule](packages/foxy/lib/app/catalog/foxy_list_module.dart)，将菜单、主实体和筛选文案提供给生成器。
- 改动注解定义或生成器**必须**补[生成器测试](packages/foxy_generator/test/)，见[扩展指南](doc/codegen/extending.md)。

## 4. foxy_lint 规则

`packages/foxy_lint` 是项目专属 analyzer 插件。

- 从 Dart 3.10 / Flutter 3.38 起，`flutter analyze` 和 `dart analyze` 也会启动**分析服务器**加载插件。本地和 CI 统一通过 `check.sh` 校验 `dart analyze` 的退出码和输出，防止插件解析失败时静默跳过。
- 每次分析服务器启动时，插件管理器都会在 `~/.dartServer/.plugin_manager/<hash>/` 的合成包里执行 `dart pub upgrade` 解析插件依赖，这需要能访问 pub；解析失败时 CLI 会打印 `An error occurred while executing an analyzer plugin ...` 并跳过插件继续分析。
- 规则同时由自身测试（`packages/foxy_lint/test/`，官方 `analyzer_testing` 框架）端到端保证。
- 启用与否在**工作区根** `analysis_options.yaml` 的 `plugins.foxy_lint.diagnostics` 中显式声明，并由全部 9 个成员包通过 `include:` 继承（路径相对根文件解析，见 dart-lang/sdk#61477）。极少数合法例外在目标代码行就地使用 `// ignore: foxy_lint/<rule>` 并附英文原因说明。

当前启用的规则如下。

| 规则 | 含义 |
| --- | --- |
| `annotation_file_mismatch` | `@Foxy*` 注解类必须位于对应生成器扫描的文件后缀中 |
| `avoid_top_level_declarations` | 应用与数据/UI 包的 `lib/` 允许顶层私有辅助函数、私有 `const` 和入口函数 `main`、`run*Worker`。其余顶层变量和函数放入所属类。工具包与 `foxy_agent` 豁免 |
| `class_file_name_match` | 命名空间类名与所在文件名 PascalCase 保持一致 |
| `detail_form_layout` | 详情表单用 `FoxyFormRow.detail`，每行传入 1 至 4 个字段，允许动态字段。组件固定四列等宽并补齐空列，字段不再包 `Expanded`、`Flexible` 或手填空格。分节标题禁用旧称「基础信息」 |
| `detail_page_use_standard_layout` | `*_detail_page.dart` 必须使用 `FoxyDetailPageLayout`，首 Tab 为「基本信息」，复合 `recordKey` 用 `:` 分隔，禁止使用 `SingleChildScrollView` |
| `dialog_filter_bar_use_filter_input` | `FoxyDialog.filterBar` 的 `fields` 与自定义选择器弹窗必须统一使用 `FoxyDialog.filterInput` |
| `english_comments` | Dart 代码注释（`//`、`///`、`/* ... */`）必须英文 |
| `english_test_descriptions` | 测试与分组描述（`test`/`testWidgets`/`testGoldens`/`group`）必须英文 |
| `entity_scalar_only` | Entity 的实例字段按列声明，显式或推断类型均不得为 `List`、`Map` 或 `Set`。静态查找表和局部计算可用集合 |
| `form_item_label_use_i18n` | `FoxyFormItem(label: ...)` 的标签必须来自 i18n：`context.t` 词条访问器、`context.t.resolve(...)` / `context.t.resolveOr(...)`（消息不得来自 `FoxyMessage.literal`）或 `null` / 省略；局部变量、形参实参与无副作用方法返回值会向下追溯，条件与 switch 表达式的每个分支都须满足，禁止硬编码字符串字面量 |
| `foxy_filter_type_match` | `@FoxyFilter` 的构造器必须与目标列的 Dart 类型一致（`text`→`String`、`integer`→`int`、`decimal`→`double`、`boolean`→`bool`） |
| `foxy_form_dialog_layout` | `FoxyFormDialog` 表单用 `FoxyFormRow.dialog`，每行传入 1 至 3 个带标签的 `FoxyFormItem`，组件固定三列等宽并补齐空列。动态字段在原列中切换 |
| `foxy_form_dialog_use_save_actions` | 含 `FoxyFormDialog` 的页面禁止手写取消弹窗与 `viewModel.persist()`，统一走 `FoxyFormDialog.saveActions` |
| `foxy_ui_naming` | `foxy_ui` 文件名须以 `foxy_` 开头，公开类以 `Foxy` 开头、私有类以 `_Foxy` 开头 |
| `layer_dependency_boundary` | 检查 `app`/`shared`/`feature` 分层、域内角色方向和 `foxy_ui` 边界。`feature/game_data/` 各域可按角色规则互相引用，禁止导入或导出 `feature/` 下的其他功能模块。`entity`/`model`/`definition`/`worker` 禁 Flutter/UI，`use_case`/`tool` 禁 `signals`，`shared` 禁 `feature` |
| `list_page_use_standard_layout` | `*_list_page.dart` 必须使用 `FoxyListPageLayout` 与 `FoxyTableSection`，`FoxyDataTable` 必传 `loading`/`queryVersion`。`filters` 直接写列表字面量，或调用同一个类中仅含 `=> [...]` 或 `{ return [...]; }` 的方法。每项使用带 `onSubmitted` 的 `FoxyStringInput`（文本）/`FoxyIntFilterInput`（整数） |
| `locale_picker_use_central_delegates` | 页面层的 `FoxyLocalePicker` 必须使用所属业务域 `picker/<domain>_locale_picker_delegates.dart` 集中注册的委托，禁止就地实例化（供功能目录生成器自动发现全部可编辑 locale 表） |
| `min_table_column_width` | 表格列宽至少 120（含整数与浮点字面量） |
| `no_bare_shad_badge` | UI 源码禁止直接实例化裸 `ShadBadge`（统一使用 `FoxyBadge`） |
| `no_bare_shad_dialog` | 业务代码禁止直接实例化裸 `ShadDialog`（统一使用 `FoxyDialog` / `FoxyFormDialog`） |
| `no_bare_shad_sonner` | 业务代码禁止直接调用 `ShadSonner.of`（统一使用 `DialogUtil.instance.success`） |
| `no_chinese_throw` | 异常消息必须英文 |
| `no_disallowed_button` | UI 源码禁止使用 Material/Cupertino 按钮及裸 `ShadButton` / `ShadIconButton`（统一使用 `FoxyButton` / `FoxyIconButton` / `FoxySegmentedControl`） |
| `no_disallowed_state_management` | 禁止导入 Provider / Riverpod / Bloc 状态管理包 |
| `no_flex_in_view` | View 文件禁止 `flex:` 具名参数，等间距用 `Expanded` |
| `no_hardcoded_chinese_texts` | `page`、`shared/ui`（`foxy_text_scope.dart` 除外）、`view_model`、`entity`、`picker`、`foxy_ui`（`foxy_ui_labels.dart` 除外）与 `foxy_game` 禁止直接引用 `FoxyTexts.chinese` 或硬编码中文字符串字面量（含中文/全角标点），必须从 `context.t`、显式 `FoxyTexts` 参数或 `FoxyMessage` 获取文案 |
| `no_inline_banner` | UI 源码禁止定义或实例化行内提示/警告横幅（`ShadAlert`、`MaterialBanner` 及 `*Banner` 组件） |
| `no_k_prefixed_static_member` | 禁止 `k` 前缀静态常量成员命名 |
| `no_letter_spacing` | UI 源码禁止显式传入 `letterSpacing:`（含 `0`），字距统一交给字体默认值；确需字距时先证明必要性再立令牌 |
| `no_linked_detail_delete_action` | 一对一关联表单禁止添加删除按钮或调用关联 ViewModel 的 `destroy()` |
| `no_package_src_import` | 禁止跨包导入/导出工作区封装包的私有 `src/` |
| `no_page_brightness_branch` | UI 源码禁止判断 `Brightness.dark`/`light` 或访问 `.isDark`（豁免 `FoxyTheme` 与 `FoxyApp`） |
| `no_readonly_in_view` | View 文件禁止 `readOnly: true`（字段一律可编辑） |
| `no_redundant_dialog_width_constraint` | 含 `FoxyFormDialog` 的页面禁止再套冗余 `ConstrainedBox(maxWidth: ...)` |
| `no_sized_box_spacing` | 禁止使用无 `child:` 的单轴数字 `SizedBox` 做元素间距（改用 `spacing:` / `runSpacing:`） |
| `no_unapproved_tooltip` | UI 源码禁止新增 `Tooltip`、`RawTooltip`、`ShadTooltip` 或传入 `tooltip:` 参数（显式 `null` 除外）。图标的无障碍描述使用 `semanticLabel` |
| `picker_field_requires_meaning` | 对可直接解析的字段绑定，`FoxyEnumPicker`、`FoxyFlagPicker`、`FoxyEntityPicker` 和 `FoxySignedEntityPicker` 分别检查枚举、位标志、引用目标和条件语义。动态分支可用 `.conditional`，常量选项也须声明语义。间接绑定按[模块开发清单](doc/module-workflow.md)补测试 |
| `primary_key_must_be_editable` | 普通详情表单和一对一关联表单均须保留 `@FoxyFullField(key: true)` 对应的输入框，编辑时不得隐藏、禁用或改为只读 |
| `repository_no_save` | Repository 不得暴露裸 `save*`，改用生成的 store/update/destroy |
| `repository_no_transaction` | Repository 禁止引用 `DatabaseTransaction` 或调用 `.transaction(...)` |
| `router_menu_unique_icons` | `RouterMenu` 枚举各项的侧边栏 `icon` 必须互不重复 |
| `shad_button_no_style_override` | UI 源码 `FoxyButton`/`ShadButton` 禁止传入 `hoverBackgroundColor:`、`padding:`、`height:` 或非 `double.infinity` 的 `width:`（统一走 `FoxyTheme` 与 `FoxyButtonSize`，纯图标按钮用 `FoxyIconButton`） |
| `shad_button_use_enabled` | `FoxyButton`/`ShadButton` 禁用必须使用 `enabled:`，禁止 `onPressed: cond ? null : ...` |
| `shortcut_use_registry` | UI 源码中的键盘快捷键必须统一登记在 `FoxyShortcut`，禁止直接实例化 `SingleActivator` |
| `standard_input_placeholder` | 列表页在 `FoxyListModule.filters` 中按显示顺序引用 `FoxyFilterMessages.*` 常量，基准格式为 `中文（column）`（定义在 `filters.yaml`），筛选框的 `placeholder` 按顺序使用 `context.t.resolve(_module.filters.字段名)`。详情/子表表单 `placeholder` 必须为非空英文列名 |
| `subtable_use_standard_section` | 含 `FoxyDataTable` 的子表视图必须使用 `FoxyTableSection` + `loading`/`queryVersion` |
| `table_standard_confirm_copy` | 含 `FoxyDataTable` 的列表页和子表视图禁止直接调用或引用通用 `confirm`。对当前文件中类型名以 `ViewModel` 结尾的对象，`copy` 放在 `DialogUtil.instance.copyRecord` 回调中，`destroy` 和 `removeRelation` 放在 `deleteRecord` 回调中 |
| `table_use_record_actions_menu` | 列表/子表右键菜单必须调用 `FoxyContextMenu.showRecordActions` 并传入 `busy` |
| `use_foxy_alpha` | UI 源码颜色透明度（`withValues(alpha:)` / `withOpacity` / `withAlpha`）与 `Opacity(opacity:)` 禁止游离数字字面量，必须使用 `FoxyTheme.alpha*`（`Subtle`/`Muted`/`Strong`） |
| `use_foxy_color` | UI 源码禁止硬编码 `Color(...)`、`Colors.*`、`CupertinoColors.*` 或直接读取 `ShadTheme`/`Theme` 颜色方案，必须统一通过 `FoxyTheme` 获取 |
| `use_foxy_font_size` | UI 源码 `fontSize:` 禁止数字字面量，必须使用 `FoxyTheme.fontSize*`（`Small`/`Body`/`Title`） |
| `use_foxy_font_weight` | UI 源码 `fontWeight:` 禁止使用 `FontWeight.*`，必须使用 `FoxyTheme.fontWeight*`（`Regular`/`Medium`/`Semibold`） |
| `use_foxy_icon_size` | UI 源码 `Icon(..., size:)` 禁止数字字面量，必须使用 `FoxyTheme.iconSize*`（`Sm`/`Md`） |
| `use_foxy_line_height` | UI 源码 `TextStyle(height:)` / `copyWith(height:)` 禁止数字字面量，必须使用 `FoxyTheme.lineHeight*`（不约束布局 `height:`） |
| `use_foxy_motion` | UI 源码动画 `duration:` 禁止 `Duration(...)` 字面量、`curve:` 禁止 `Curves.*`，必须使用 `FoxyTheme.motionFast` / `motionNormal` / `motionCurve` |
| `use_foxy_padding` | UI 源码 `EdgeInsets.*` 非零参数禁止数字字面量（必须使用 `FoxyTheme.spacing*`），且禁止混用 `EdgeInsetsDirectional` |
| `use_foxy_radius` | UI 源码 `BorderRadius.circular` / `Radius.circular` 禁止数字字面量，必须使用 `FoxyTheme.radius*`（`Sm`/`Md`/`Lg`） |
| `use_foxy_spacing` | UI 源码 `spacing:` / `runSpacing:` 禁止数字字面量，必须使用 `FoxyTheme.spacing*`（`Xs`/`Sm`/`Md`/`Lg`/`Xl`/`2xl`） |
| `view_model_no_router_facade` | ViewModel 不得触碰路由 |

规则一律以 warning 规则注册（`registerWarningRule`），**默认开启**；要关闭某条规则需在根 `analysis_options.yaml` 的 `diagnostics:` 中显式写 `<rule>: false`。

## 5. 错误处理

- 业务错误继承密封类 [`FoxyException`](packages/foxy_core/lib/src/exception/foxy_exceptions.dart)，由 `package:foxy_core/foxy_core.dart` 导出。常见错误包括 `RecordNotFoundException`、`DuplicateKeyException`、`ValidationException` 和 `UpdateException`（带 `UpdateErrorKind`）。活动日志另有 `ActivityConflictException` 和 `ActivityDatabaseException`，副本准入和编队成员冲突分别使用 `DungeonAccessConflictException` 和 `FormationMemberConflictException`。完整清单见密封类定义。
- 异常 `implements Exception`（无 `Exception:` 前缀），消息一律英文，仅供日志。
- 异常到用户提示的映射统一放在 `FoxyExceptions.describe(error)`；`foxy_agent` 等协议包异常由应用侧所属模块（如 `feature/agent/model/agent_error_message.dart` 的 `AgentErrorMessage.describe`）先行映射后回退到 `FoxyExceptions.describe`。界面通过 `DialogUtil.instance.errorMessage(...)` 展示延迟消息。
- 驱动边界的重复键判定统一走 `MysqlErrorUtil.isDuplicateEntry`：`LaconicException.driver == 'mysql' && code == '1062'`（不遍历 cause 链，不解析消息）。

## 6. 状态管理与 UI

- 状态用 **signals / signals_flutter**（VM 暴露公开 `signal(...)` 字段，页面用 `SignalBuilder`）；禁止 Provider / Riverpod / Bloc。
  - 新增或修改页面时，`SignalBuilder` 统一从 `package:signals_flutter/signals_flutter.dart` 导入。只用信号的 ViewModel 从 `package:signals/signals.dart` 导入。
  - **UseCase 层不持有响应式状态**：`use_case/` 禁止导入 `signals` / `signals_flutter`（由 lint `layer_dependency_boundary` 守护）；跨页面共享的响应式配置/状态放全局状态 ViewModel（如 `AgentProviderStateViewModel`）。
  - **本地派生状态**直接从已有数据和输入条件计算。集合筛选、排序或需要缓存的统计用 `computed`，轻量判断用普通 getter。共享数据通过 `ReadonlySignal` 传入，避免复制列表、手动订阅和异步刷新。参考 [IntegrityCheckViewModel](packages/foxy/lib/feature/integrity/view_model/integrity_check_view_model.dart)。
  - **异步查询**访问数据库或外部服务时，维护加载和错误状态。请求可能重叠时，用请求版本号防止旧结果覆盖新结果。参考 [DashboardReadViewModel](packages/foxy/lib/feature/shell/view_model/dashboard_read_view_model.dart)。
  - **长任务**按执行阶段维护状态和进度，按需提供取消、重试和重置。参考 [DbcImportWorkflowViewModel](packages/foxy/lib/feature/data_sync/view_model/dbc_import_workflow_view_model.dart)。
- 组件使用 shadcn_ui，界面图标使用 hugeicons_stroke_font 的 `HugeIcons.strokeRounded…`，界面文案来自 `foxy_i18n` 中文基准目录并同步英文。
- UI 一致性约定（audit 2026-08 后确立）：
  - **错误提示一律阻塞模态，且严禁行内警告/提示横幅**：错误提示使用 `DialogUtil.instance.errorMessage(...)`，旧页面沿用 `DialogUtil.instance.error(...)`（标题"错误"，需手动确认）；**禁止**非阻塞错误 toast、对话框内联错误，以及页面/子表/表单中的任何行内警告、提示或告警横幅（`ShadAlert`、`MaterialBanner` 或自建 `*Banner` 条，如共享模板提醒条等；由 lint `no_inline_banner` 强制守护）。成功提示才用 `DialogUtil.instance.success(...)`（延迟消息使用 `DialogUtil.instance.successMessage(...)`，全库禁止裸 `ShadSonner.of`）。
  - 统一外壳与尺寸：`FoxyDialog`（全项目唯一业务对话框底壳，除 `DialogUtil.loading` 轻提示胶囊与 `QuickJumpDialog` 命令面板外禁止业务代码直接写裸 `ShadDialog`）、`FoxyFormDialog`（基于 `FoxyDialog` 的子表增删改薄封装）、`FoxyLoadingIndicator`（加载态）。`FoxyDialog` 锁死 Header 固定（`titlePinned` / `descriptionPinned`）、`description` 槽位（用于补充说明或上下文摘要的一句话一律放这里，不塞进 `child` 首行；列表搜索类弹窗不放 `description`）。仅当 `FoxyDialog.dismissible` 和当前路由的 `barrierDismissible` 同时为 `true` 时，右上角才显示 `×`。`PopScope` 只跟随 `dismissible`，因此单独禁用遮罩关闭时，底部操作仍可关闭对话框。对话框尺寸由 `DialogUtil` 统一管理：宽度分 3 档 `DialogSize`（`small` 240 最大宽用于轻提示 loading，`medium` 480 固定宽用于确认/错误/提示/提醒/单步进度流/单列设置/列表页筛选，`large` 720 固定宽用于表单/选择器/向导/详情/命令面板，极窄窗口自动收缩留 32px 边距）；外壳最大高度统一为屏高 80%（`DialogUtil.maxHeightRatio`）；内容区基准高度分 3 档 `DialogContentHeight`（`small` 120 加载/空态占位、`medium` 240 紧凑弹窗辅助滚动区、`large` 360 标准弹窗主列表与预览区）。静态搜索列表按未过滤总条目数通过 `DialogUtil.listHeight(...)` 在 `[120, 360]` 内定高并搜索锁高；异步分页列表固定 `360`（含内部滚动列表的弹窗统一 `scrollable: false` + `Flexible`，矮屏受 80% 上限保护且无双层滚动）。`FoxyTheme` 显式锁定 `padding: 24` 与 `gap: 8`，禁止在 `child` 顶层手写 `EdgeInsets.only(top: ...)` 补丁。
  - **对话框内容与搜索**：内容区遵循 8px 网格两档间距——组内紧凑 `8`（筛选行 ↔ 表格、小节标题 ↔ 内容、横排控件、`loadingPanel`/`progressPanel` 内部）、区块标准 `16`（正文顶层区块、表单行距、段落/步骤/分节之间）。文字层级对齐 `foxy_ui`：小节标题用 `FoxyDialog.sectionTitle`（14px w600 + `Semantics(header: true)`，对齐 `FoxyFormSection`）、正文用 `FoxyDialog.body`（行高 1.5）、局部辅助说明用 `FoxyDialog.hint`（muted 12px）、内嵌表头对齐 `FoxyDataTable`（muted 12px w600，`padding: 12×8`）；展示/结果/错误正文一律包 `SelectionArea` 可复制。内嵌圆角容器用 `FoxyDialog.panel`（圆角 8、1px `border`，交互表格用 `card` 底色、只读预览设 `readOnly: true` 用 `muted` 配合 `FoxyTheme.alphaMuted`（`0.40`） 底色）；加载占位与进度流统一用 `FoxyDialog.loadingPanel` / `FoxyDialog.progressPanel`。所有带列表搜索的弹窗（选择器、导出表选择）统一用 `FoxyDialog.filterBar` + `FoxyDialog.filterInput`：固定 3 列等宽网格（1～2 个输入框 + `[查询, 重置]` 按钮组，空列占位），无左侧放大镜、回车/点击查询触发、右侧清除 `×` 仅清当前框、`placeholder` 直接写简短字段名。单列设置弹窗文本输入框用 `FoxyFormItem`；子表表单不得再包冗余 `ConstrainedBox(maxWidth: ...)`。由 lint `no_bare_shad_dialog`、`no_redundant_dialog_width_constraint` 与 `dialog_filter_bar_use_filter_input` 强制守护。
  - **对话框 footer**：按钮一律放 `ShadDialog.actions`（含进度态的「取消 XX」），不要写在 `child` 内部；错误模态统一为单按钮「确定」，不提供「重试」按钮。对齐与排布统一为横向占满右对齐（`actionsAxis: Axis.horizontal`、`actionsMainAxisSize: MainAxisSize.max`、`expandActionsWhenTiny: false`）：常规 1～2 按钮全部右对齐（取消/次要在左、主操作在右）；含辅助/导航动作或紧凑分页条（`FoxyPagination(compact: true)`）时用 `Spacer()` 分为左右两组（左侧放辅助/导航/分页，右侧放 `[取消/关闭, 主操作]`）。按钮统一默认尺寸；主操作与单按钮提示框用 `FoxyButton`（单按钮文案「确定」），破坏性操作用 `FoxyButton.destructive`，取消/关闭/辅助用 `FoxyButton.outline`。提交中不得隐藏按钮；子表增删改用 `FoxyFormDialog.saveActions(...)`，文案新增态「保存 / 保存中」、编辑态「更新 / 更新中」，保存失败走阻塞错误模态、成功 toast 后关闭（由 lint `foxy_form_dialog_use_save_actions` 守护）。
  - **按钮体系**：
    - **入口边界**：文本/图文按钮统一用 `FoxyButton`，纯图标按钮统一用 `FoxyIconButton`（`xs` 20 / `sm` 28 / `md` 32，非空 `onPressed` + `enabled:` + 可选 `semanticLabel`），单选分段切换统一用 `FoxySegmentedControl`；禁止使用 Material/Cupertino 原生按钮及裸 `ShadButton` / `ShadIconButton`（由 lint `no_disallowed_button` 守护）。列表行与侧栏导航项不拿按钮硬改（禁止在按钮内嵌套可点击控件）。
    - **悬浮提示**：默认不加普通 Tooltip。启用态仅保留记录详情的询问与查看引用、模块卡片的固定与收藏、收起侧栏的模块名与展开按钮；上述 6 处及其转发和渲染代码逐行注明原因，不豁免整个组件或文件（`no_unapproved_tooltip`）。禁用态解释不可用原因统一通过 `FoxyButton.disabledTooltip` 或 `FoxyTab.disabledTooltip` / `disabledTooltips` 传入，仅在禁用时悬停展示。
    - **变体与主题**：`FoxyButton`（主 CTA，每组最多 1 个）、`FoxyButton.destructive`（高风险/不可逆）、`FoxyButton.outline`（标准次要/弹窗取消/行尾动作）、`FoxyButton.ghost`（低干扰重置/表单底栏取消/轻量图标）。`FoxyTheme` 显式收口 `outlineButtonTheme` / `ghostButtonTheme` 的中性前景色（`foreground`）与统一 hover 背景色（`accent`），业务代码禁止覆写 `hoverBackgroundColor` 或传入 `padding:`（由 lint `shad_button_no_style_override` 守护）。
    - **尺寸与禁用**：文本按钮仅使用默认 `FoxyButtonSize.regular`（36px，含所有与输入框并排的查询/重置/浏览按钮）与 `FoxyButtonSize.sm`（32px，非输入行紧凑按钮），禁止手动传 `height:` 或非 `double.infinity` 的 `width:`（由 lint `shad_button_no_style_override` 守护）；全项目所有按钮禁用一律使用 `enabled:`，禁止 `onPressed: condition ? null : ...`（由 lint `shad_button_use_enabled` 守护）。禁用态鼠标光标统一为 `SystemMouseCursors.forbidden`（由 `FoxyButton`、`FoxyIconButton`、`FoxySegmentedControl`、分页按钮、禁用 Tab 与主题预设卡片统一实现）。收起的侧栏图标配 `ShadTooltip`。
  - **视觉基础档位与原子组件**（全部视觉 Token 与主题色统一收口在 `foxy_ui` 的 `FoxyTheme` 中：颜色通过 `FoxyTheme.of(context).colors` / `FoxyTheme.colorsOf(context)`，静态档位通过 `FoxyTheme.alpha*` / `button*` / `fontSize*` / `fontWeight*` / `lineHeight*` / `motion*` / `spacing*` / `radius*` / `iconSize*` / `cardShadow` / `elevatedShadow` / `transparent`，由 lint `use_foxy_alpha` / `shad_button_no_style_override` / `use_foxy_color` / `use_foxy_font_size` / `use_foxy_font_weight` / `use_foxy_line_height` / `use_foxy_motion` / `no_letter_spacing` / `use_foxy_spacing` / `use_foxy_padding` / `use_foxy_radius` / `use_foxy_icon_size` / `no_sized_box_spacing` / `no_page_brightness_branch` / `no_bare_shad_badge` 强制守护）：
    - 透明度 3 档：`FoxyTheme.alphaSubtle`（`0.12`，浅底着色、徽章底、选中底）、`FoxyTheme.alphaMuted`（`0.40`，禁用态、柔和描边、只读面、遮罩渐变）、`FoxyTheme.alphaStrong`（`0.72`，表头底、次要文字/图标、弱分割线、行悬停、聚焦描边）；同色相动画/渐变透明端点 `0` 与 `Opacity` 端点 `0`/`1` 豁免。
    - 徽章与分割线：状态标签与徽章统一使用 `FoxyBadge`（`tinted`/`neutral`/`outline`，提供 `FoxyBadgeSize.regular` 与 `FoxyBadgeSize.compact` 两档）；标准分割线依托 `FoxyTheme` 的 `dividerTheme` 直接写 `const Divider(height: 1)` / `const VerticalDivider(width: 1)`；对话框内嵌表头统一使用 `FoxyDialog.tableHeader`；卡片与侧滑抽屉默认内边距由 `FoxyTheme.cardTheme`（`all(16)`）与 `FoxyTheme.sheetTheme`（`all(24), gap: 8`）统一提供。
    - 字号 3 档与行高 2 档：`FoxyTheme.fontSizeSmall`（`12`，辅助说明、表头、表单标签、徽章、快捷键、分页、时间戳）、`FoxyTheme.fontSizeBody`（`14`，正文与控件 `w400/w500`；小节与卡片标题 `w600` 靠字重区分）、`FoxyTheme.fontSizeTitle`（`20`，页面主标题 `FoxyHeader` 及独立页标题；仅 `FoxyMarkdown` 文档 h1~h3 就地豁免）；行高为 `FoxyTheme.lineHeightCompact`（`1.4`）与 `FoxyTheme.lineHeightBody`（`1.5`）。字重 3 档：`FoxyTheme.fontWeightRegular`（`w400`）、`fontWeightMedium`（`w500`）、`fontWeightSemibold`（`w600`）；不显式设置 `letterSpacing`，字距交给字体默认值。动效 3 档 + 1 曲线：`FoxyTheme.motionFast`（`120ms`，颜色/透明度/阴影等 Effects 反馈）、`FoxyTheme.motionNormal`（`200ms`，尺寸/位置/展开等 Spatial 变化）、`FoxyTheme.motionElastic`（`300ms`，指示器拉伸回弹等弹性过渡）、`FoxyTheme.motionCurve`（`Curves.easeOutCubic`）；循环动效（如 shimmer）作为所属组件的局部常量并注明，不走 `motion*` 令牌。
    - 间距 6 档：`FoxyTheme.spacingXs`（`4`，微元素紧贴）、`FoxyTheme.spacingSm`（`8`，组内紧凑与列表行纵向内边距）、`FoxyTheme.spacingMd`（`12`，控件/列表行水平内边距、紧凑卡片网格与导航项）、`FoxyTheme.spacingLg`（`16`，区块标准与页面/卡片外内边距）、`FoxyTheme.spacingXl`（`24`，对话框/抽屉内边距与宽阅读区留白）、`FoxyTheme.spacing2xl`（`32`，空态垂直留白）；统一用 Row/Column/Wrap 的 `spacing:` / `runSpacing:` 与 `EdgeInsets`（禁止 `EdgeInsetsDirectional`），`SizedBox` 只做固定尺寸，不做元素间距。
    - 圆角 3 档与阴影 2 档：`FoxyTheme.radiusSm`（`4`，复选框、进度条、徽章、快捷键、分页格、图标裁剪）、`FoxyTheme.radiusMd`（`8`，输入框、按钮、表格、内嵌面板、侧栏项、卡片 `ShadCardTheme`；仅 `FoxyTab` 2px 下划线指示条就地豁免）、`FoxyTheme.radiusLg`（`12`，浮动复合容器与 Hero 徽章）；阴影统一使用 `FoxyTheme.cardShadow` 与 `FoxyTheme.elevatedShadow`。
    - 图标使用 `FoxyTheme.iconSizeSm`（`14`，紧凑/内嵌图标）和 `FoxyTheme.iconSizeMd`（`16`，标准图标）两档，Hero 装饰图标按需就地豁免。省略 `Icon.weight`，沿用默认字重 400（线宽 1.5）。
    - 通过 `FoxyTheme.colorsOf(context)` 或 `FoxyTheme.of(context).colors` 获取配色，按语义取 `successAccent`、`infoAccent`、`warningAccent`、`neutralAccent`、`destructive` 或 `secondaryAccent`。DBC 卡片使用 `secondaryAccent`，页面不得手写亮暗色分支。
    - 快捷键芯片统一使用 `FoxyKbd`（`foxy_ui`）；应用键盘快捷键统一登记在 `lib/app/catalog/foxy_shortcut.dart` 的 `FoxyShortcut` 中（供实际绑定、工作台快捷键指南与博学者指引共享，由 lint `shortcut_use_registry` 守护）。
  - **空态文案**：列表/表格统一"暂无数据"（`FoxyDataTable` 内置）；其他场景按语境自定，不必强行统一。
  - **控件映射**：数字 → `FoxyNumberInput`；文本（`String` / `String?`）→ `FoxyStringInput`；枚举 → `FoxyEnumPicker`（title 必填，placeholder 传字符串）；位标志 → `FoxyFlagPicker`；引用 → `FoxyEntityPicker`；本地化 → `FoxyLocalePicker`。详情表单 `placeholder` 一律英文列名，列表页筛选框统一使用 `中文（column）` 格式（由 lint `standard_input_placeholder` 守护）；列表页文本筛选用 `FoxyStringInput`、整数筛选用 `FoxyIntFilterInput`。`FoxyStringInput` 只显示调用方显式传入的 `trailing`，设置 `onSubmitted` 不会自动添加清空按钮。
  - **枚举字段**：控制器用 `EnumFieldController<T>`，生成器注解用 `enums`；动态整数枚举用 `IntegerEnumFieldSpec<R>`、`IntegerFieldEditor.enumValue` 和 `IntFieldControllerGroup.enumController`。Enum 表示有限候选值，支持 `int` / `String`，不要求 Dart `enum` 类型。选择器只在确认或双击时写回，取消保留原值；控制器的空值与 fallback 规则见 [字段控制器说明](doc/codegen/usage.md#枚举字段与动态编辑器)。
  - **列表页与子表页外壳**（由 lint `list_page_use_standard_layout` / `subtable_use_standard_section` / `detail_page_use_standard_layout` / `table_use_record_actions_menu` / `table_standard_confirm_copy` 守护）：列表页统一使用应用层的 `FoxyListPageLayout`。它直接布局 `FoxyPageHeader` 和正文，标题下方可通过 `headerBottom` 展示整页摘要，如数据体检的最近扫描统计。正文通过 `FoxyListToolbarScope` 向固定工具栏 `FoxyListToolbar` 提供描边「筛选」按钮和已选条件。`FoxyTableSection` 在左侧加纯文字「新增」按钮，右侧放 `FoxyPagination`。「更多功能」的卡片网格直接使用同一工具栏，右侧放分类切换。已选条件用带浅色底的 `FoxyButton.ghost`，与相邻按钮同高、同内边距、同圆角，无边框。每个条件尾部放关闭图标作为提示，整枚条件只有一个点击区域。悬停显示手型光标和背景反馈，点击移除该条件并重新查询，无悬浮提示、编辑入口或批量重置按钮。列表页筛选使用 `FoxyDialog(size: DialogSize.medium)` 的 480px 单列布局，每行一个 `FoxyFormItem`，行距 `FoxyTheme.spacingLg`，底栏右侧只放「取消」和「查询」。按回车或点击「查询」才应用草稿，取消、Esc 和遮罩关闭均保留原条件。子表页统一使用 `FoxyTableSection(...)`（在 `FoxyTabStyle` 内自动带上下 `FoxyTheme.spacingLg` 内边距），表头由 `FoxyDataTable` 统一固定，详情页直接把子表视图传给 `FoxyTab`，不套外层 `SingleChildScrollView`，保证长子表的工具栏与表头常驻。
  - **表格展示与行操作**：`FoxyDataTable` 默认给数据单元格注入单行 `TextOverflow.ellipsis`；ID / 编号 / GUID / 索引列统一设 `FoxyTableColumn.fixed(...)` 固定列宽；空值统一 `'-'`，无限值统一 `'无限'`；掉落子表统一 `(R)` + `mutedForeground` `'关联掉落'` + 两位小数 `%`。列表/子表右键菜单一律调用 `FoxyContextMenu.showRecordActions(...)`（删除项自动 destructive 红色）。普通复制、删除用 `DialogUtil.instance.copyRecord(context, () => viewModel.copy(key))` 和 `deleteRecord(context, () => viewModel.destroy(key))`。点击时确定主键，确认后仍挂载才开始写入，写入完成时仍挂载才显示成功或失败。表情文本清空槽位涉及二次校验与回滚，单独使用 `confirmDelete()`。解散编队或移出成员需要说明不同的影响范围，保留该调用点的专用提示和单行豁免。
  - `FoxyFormItem` 标签：inline 布局固定 80px 标签列，stacked 布局占满可用宽度；标签最多显示两行，超出以省略号截断，溢出时不显示 Tooltip（带字段语义帮助的标签保留其虚线说明弹层）。
  - **详情页与表单视图**（由 lint `detail_page_use_standard_layout` / `detail_form_layout` 与 `foxy_detail_form_scope_test.dart` 守护）：详情页统一使用 `FoxyDetailPageLayout`，`persistedKey` 直接传入 ViewModel 当前已保存的完整主键（新建时为 `null`），`recordKey` 仅用于展示，一律使用 `#id` 或复合键 `#a:b` 格式；DBC 详情页 `recordName` 按 `zhCN` → 英文/内部名兜底；所有详情页首个 Tab 与主表单首个 `FoxyFormSection` 统一命名「基本信息」。详情表单由 `FoxyDetailFormScope` 统一托管初始加载态（`loading == true` 居中展示 `FoxyLoadingIndicator`）与底部动作栏（保存按钮 `FoxyButton`、取消按钮 `FoxyButton.ghost`，提交中一并禁用），直接传入 `onSave: viewModel.persist`。保存按钮和快捷键共用同一套反馈，成功时显示「保存成功」提示，失败时由 `FoxyExceptions.describe` 转换异常并显示错误弹窗。
  - **双入口模块（单独存在 vs 作为子 Tab）**：同一张表同时拥有独立模块入口（`RouterMenu` + `*_list_page.dart`）和父模块子 Tab 入口时（如 `npc_vendor`、`gossip_menu_option`、`creature_text`、4 张双入口掉落模板表、`fishing_loot_template`、`dbc_faction_template`、`smart_script`），两种形态的编辑交互**不一样**，禁止混用：
    - **单独存在时**：与所有普通独立模块保持一致——列表页的「新增」按钮、双击行、右键菜单「编辑」一律通过 `RouterFacade.navigateToDetail` 进入本模块专属详情页（`*_detail_page.dart` + `FoxyDetailPageLayout` + `FoxyTab` + `FoxyDetailFormScope`），**禁止**在独立列表页内使用 `FoxyFormDialog` 原地弹窗新增或编辑。
    - **作为子 Tab 存在时**：嵌入父详情页 `FoxyTab` 内（`FoxyTableSection`），常规子表使用 `FoxyFormDialog` 行内弹窗新增/编辑，保持在父页上下文内操作；仅当子表本身是复杂动态表单或直接复用独立详情页时，才通过 `RouterFacade.pushDetail` 跳入详情页并在返回时刷新子表。
    - 生物、偷窃、剥皮和游戏对象掉落模板各自使用强类型的 `GlobalListViewModel` 和 `DetailViewModel`。独立列表的编辑、复制和删除共用生成的 `row.key`，详情页通过 `@FoxyDetailViewModel` 生成保存逻辑，四张表共用 `LootTemplateForm` 和展示组件。子 Tab 仍用各自的 `LinkedListViewModel`。
  - **详情页响应式两模式并存，均正确**：大模块在详情页层 `SignalBuilder` 包 `FoxyTab` + 主视图 `ValueKey('main-$key')` + `disabledTabIndexes`；小模块在视图内 per-field `SignalBuilder`。新模块按规模选择，不必改造存量。
  - **子表关联键**由持有 ViewModel 的组件同步。子视图持有时，在 `didUpdateWidget` 里调 `viewModel.setLinkKey(...)`。父页持有时，由父页同步已保存的键并释放订阅。

## 7. 数据库层

- Repository 更新时按原主键定位，允许修改主键并校验取值和唯一性。删除时不因存在关联记录而拒绝操作，保留影响行数检查。用[数据库编辑契约测试](packages/foxy/test/contract/database_editing/)验证写入行为。
- `Database.instance` 单例（`packages/foxy_core/lib/src/database/database.dart`）：`connect(MysqlConfig)` → `Laconic(MysqlDriver)`。配置来自运行目录的 `config.yaml`，经 `ConfigUtil` 读取（原子重写，损坏文件自愈到 `.bak`）。
- **连接生命周期**由 [DatabaseSessionViewModel](packages/foxy/lib/feature/shell/view_model/database_session_view_model.dart) 协调。启动工作流确认结果仍有效后，应用多语言设置和功能列表。断开时取消检查、关闭数据库、清理检查和搜索缓存、重置连接状态，保留界面偏好。确认、错误提示和导航由页面处理。
- **后台任务判断**复用 [DataSyncStateViewModel](packages/foxy/lib/feature/data_sync/view_model/data_sync_state_view_model.dart)。导入导出按钮、一键导出快捷键和退出快捷键检查 DBC 与 MPQ 任务，断开连接还检查图标提取。组合判断前先读取所有相关信号，确保任务结束后按钮及时恢复。
- **两个命名空间**。AzerothCore 世界库表不带前缀（如 `creature_template`）。应用元库的逻辑表名统一使用 `foxy.*`（如 `foxy.features`、`foxy.migrations`、`foxy.activity_log` 和 `foxy.dbc_*`）。实际元库按渠道区分，稳定版为 `foxy`，Nightly 为 `foxy_nightly`。
- 功能模块的标题、说明、图标和业务分组统一在 `RouterMenu.module` 声明，显示时按当前语言解析。主表显示名、列表和详情标题从这里派生。`foxy.features` 只按 `router_menu` 保存固定、收藏和排序偏好，不保存名称或说明。新增模块或修改默认文案无需新增迁移。
- **迁移**：`packages/foxy_core/lib/src/database/migration/migration_YYYYMMDDNNNN.dart`（日期 + 4 位序号），按时间顺序追加到 `packages/foxy_core/lib/src/database/migration_runner.dart` 的列表。Runner 还会强制建 `foxy` 库为 utf8mb4，并幂等地把非 utf8mb4 表转为 utf8mb4。
- **依赖装配全部显式**：`lib/app/di/`（`di.dart` 汇总 `shared_di.dart`、`feature_di.dart`、`game_data_di.dart`，各游戏数据域再由 `feature/game_data/<domain>/<domain>_di.dart` 注册）用 get_it 显式注册（无服务定位器魔法），生命周期划分统一遵循：Repository 与 UseCase 一律 `registerLazySingleton`；跨页面共享状态与全部导入/导出/图标提取工作流 ViewModel 注册为 `registerSingleton`（页面 `dispose()` 不得销毁全局单例 VM）；页面级交互 ViewModel（列表/详情/子表/对话/仪表盘等）注册为 `registerFactory`。
- **活动日志**：编辑入口按一次用户操作收集记录变更。在事务中锁定更新前的记录，写入后读回并比较实际变化的列。提交后经 `EventBus` 发布 `EntityWrittenEvent`，由 `ActivityLogListener` 尽力落库。`foxy.activity_log.details` 保存 JSON 文本，包括记录的完整主键与字段旧值、新值。没有实际变化的更新跳过日志。
- **事务**：跨表用例用 `DatabaseTransaction.execute()`（`packages/foxy_core/lib/src/database/database_transaction.dart`）；嵌套调用经 zone marker **合并**为同一事务（laconic_mysql 每次 `transaction()` 都新开连接，嵌套会独立提交）。Repository 从不协调事务。
- **本地化**：`RepositoryMixin.localeEnabled` 控制 zhCN JOIN 开关；`@FoxyBriefField.text` 标记 locale 展示名列；DBC 宽表用 `DbcLocaleRepositoryMixin` + `DbcLocaleFields`（16 语言）。页面层 `FoxyLocalePicker` 的委托统一登记在各业务域 `picker/<domain>_locale_picker_delegates.dart`（由 lint `locale_picker_use_central_delegates` 守护）。
- **游戏语义知识**（flags、enums、动态参数定义）集中在 `foxy_game`（`definition.dart`）；应用的 DBC schema 与数据库表映射、locale 字段注册集中在 `foxy_core` 的 `packages/foxy_core/lib/src/dbc/`（`dbc_definitions.dart`、`dbc_locale_fields.dart`），表显示名（`FoxyMessage`）在 `lib/app/catalog/table_display_names.dart`，不得散落在页面里。

## 8. 测试

- **集合断言**优先核对实际内容。注册项与独立来源逐项比对，执行顺序有意义时保留顺序，检查重复时保留每次写入。分页上限、固定语言槽位等数量本身属于业务约束时，直接断言数量。
- 分类与位置：
  - 核心底座测试（`packages/foxy_core/test/`）：数据库事务、迁移、异常文案、配置读写、日志、解析与格式化，纯 Dart `dart test` 运行。
  - 主应用源码镜像单测（`packages/foxy/test/app/`、`test/shared/`、`test/feature/`）与 `lib/` 分区及各功能目录一一对应。
  - 跨层契约测试（`packages/foxy/test/contract/`）：`contract/game_data/`（游戏定义一致性）、`contract/database_editing/`（编辑与仓储语义）、`contract/identity/`（活动日志/本地化/路由身份保持）、`contract/codegen/`（生成产物行为）、`contract/editor/`（跨页面编辑行为），纯内存。
  - 助手核心测试（`packages/foxy_agent/test/`）：通过公开入口及协议单测验证 Responses 流式协议、只读工具、统计与引用展开，使用纯 Dart 的 `dart test` 运行。
  - Lint 规则测试（`packages/foxy_lint/test/`）：通过 `analyzer_testing` 框架验证全部自定义规则与 YAML 注释语言约束，使用 `dart test` 运行。
  - 组件测试（`packages/foxy_ui/test/`）：使用公开入口测试组件、图片缓存与显示；内部 BLP 解码器在同包测试中直接导入，BLP/PNG fixture 随包放置。
  - 游戏定义与资产测试（`packages/foxy_game/test/`）：`test/definition/` 验证枚举、标志位、参数定义和标签展开，`test/asset/` 测试 DBC 读写与文件校验、MPQ 打包读取和图标提取，使用纯 Dart 的 `dart test` 运行。
  - 集成测试（`packages/foxy/test/integration/`，标签 `integration`）：对真实 MySQL 跑应用启动链路与仓储读写。
- 集成测试默认跳过（见 `dart_test.yaml`），普通 `flutter test` 不需要数据库。请在一次性 MySQL 实例上隔离 `foxy` 和 `foxy_nightly`，从 `packages/foxy` 串行运行 `flutter test test/integration --tags integration --run-skipped -j 1`。`FOXY_TEST_MYSQL_ALLOW_DROP=1` 允许重建当前渠道的元库，`FOXY_TEST_MYSQL_ALLOW_DBC_WRITE=1` 允许替换其中的 `dbc_*` 表。切勿连接存有重要数据的实例，详见[测试说明](README.md#测试)。

### UI 视觉验收

新增界面或改变可见效果时，实际运行并检查受影响的页面。修改公共组件时，选有代表性的使用页面验证。

- 在相同窗口尺寸和主题下，对照主要参考页面或改动前的界面，核对间距、对齐、字号、按钮尺寸和表格行高。
- 检查正常状态和本次涉及的加载、空数据、错误、禁用状态。调整窗口大小并使用长文本，确认内容没有意外溢出或遮挡，关键操作仍可用。
- 交付时附实际渲染截图，说明有意保留的差异。未能实际检查的状态列为未验证项并注明原因。截图用于本次验收，默认不提交到仓库。
- 公共组件的布局和交互优先用 Widget 测试验证，参考[表单列宽、对齐和焦点顺序](packages/foxy_ui/test/form/foxy_form_row_test.dart)、[列表布局](packages/foxy/test/shared/ui/common/foxy_list_page_layout_test.dart)及[工具栏和分页](packages/foxy_ui/test/table/foxy_table_section_test.dart)。
