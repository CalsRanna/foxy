# i18n 强类型化重构实施计划

本文记录 i18n 强类型化重构的既定取舍、已完成进度与剩余步骤，供分步提交与验收使用。架构说明见 [国际化说明](i18n.md)，模块开发约定见 [模块开发清单](module-workflow.md)。

实施范围严格限定在本次已确认的方案内：单包双入口、`const FoxyMessage` 类型体系、YAML 拆分与清理、`foxy_ui` 跨包生成解除。每一步保持全仓可构建、测试全绿并可独立提交。

## 1. 已确认的取舍

| 决策点 | 结论 |
| --- | --- |
| 包结构 | 不新增第 10 个包。`foxy_i18n` 采用**单包双入口**：`package:foxy_i18n/message.dart`（零第三方依赖，仅供注解、枚举、后台任务与常量声明）与 `package:foxy_i18n/foxy_i18n.dart`（完整运行时：`FoxyTexts`、预编译数据表、`LanguageSource`） |
| 依赖方向 | 剪断 `foxy_i18n -> foxy_game` 的倒挂依赖，改为 `foxy_game -> foxy_i18n`。`foxy_game/lib/definition.dart` 继续满足零第三方运行时依赖约束 |
| 消息模型 | 运行时与编译期统一使用不可变、支持 `const`、带值相等的 `FoxyMessage`；表单标签使用其子类型 `FoxyFieldLabel`（在生成期与社区包导入期强制满足 12 宽度单位预算） |
| 显示时机 | 业务层、实体与注解只持有 `FoxyMessage`；切换语言只改变显示，不重新执行业务逻辑，禁止按译文判断业务逻辑 |
| YAML 目录 | 同步拆分重组 YAML：删除 `definitions.yaml`，游戏定义按领域拆为 `game/*.yaml`，清理早期自动提取/机翻的糟糕 key 名（趁未发布一次定型社区包契约） |
| 社区包兼容 | 社区包按新的 YAML 路径结构加载；生成器保留可选 `locales/aliases.yaml` 支持，未发布前不为旧 key 维护别名 |
| 跨包一致性测试 | 跨包契约（如 `ItemEnums.itemQualityOptions` 与词条覆盖）放在 `foxy_game/test/`，由编译器与测试共同保证 |
| `foxy_ui` 边界 | `foxy_ui` 不依赖 `foxy_i18n`，也不允许 `foxy_i18n` 反向生成 `foxy_ui` 源码。公共组件的本地化值由宿主通过 `FoxyUiLabels` 注入，组件内保留手写中文兜底 |

## 2. 目标结构

```text
packages/foxy_i18n/lib/
├── message.dart                 # 公开入口 1（零第三方依赖）：FoxyTextId / FoxyMessage / FoxyFieldLabel / FoxyMsg
├── foxy_i18n.dart               # 公开入口 2（完整运行时）
└── src/
    ├── l10n/
    │   ├── foxy_message.dart
    │   ├── foxy_text_id.dart / foxy_text_id.g.dart
    │   ├── foxy_msg.dart / foxy_msg.g.dart
    │   ├── foxy_texts.dart
    │   ├── foxy_catalog_zh.dart / foxy_catalog_zh.g.dart   # 独立 library
    │   ├── foxy_catalog_en.dart / foxy_catalog_en.g.dart   # 独立 library
    │   └── foxy_texts_terms.g.dart / foxy_texts_lookups.g.dart
    └── ...
packages/foxy_i18n/locales/{zh-CN,en-US}/
├── common.yaml                  # 唯一允许 @common.* 单跳引用的公共词库
├── metadata.yaml / filters.yaml / tabs.yaml / ...
├── game/*.yaml                  # 游戏定义按领域拆分
└── modules/*.yaml               # 模块字段、列、语义与页面文案
```

```mermaid
flowchart BT
    MSG["foxy_i18n/message.dart (零第三方依赖)"]
    RT["foxy_i18n/foxy_i18n.dart (运行时)"]
    ANNO["foxy_annotation"]
    GAME["foxy_game"]
    AGENT["foxy_agent"]
    CORE["foxy_core"]
    UI["foxy_ui (不依赖 foxy_i18n)"]
    APP["packages/foxy"]

    MSG --> RT & ANNO & GAME & AGENT
    GAME --> ANNO
    RT --> CORE & APP
    ANNO & GAME & AGENT & CORE & UI --> APP
```

## 3. 已完成

### 第一步：底座与依赖反转（提交 `e3a566ae4`）

- `foxy_i18n` 成为零业务依赖的纯 Dart 包；新增零第三方依赖入口 `message.dart` 与强类型 `const FoxyMessage` / `FoxyFieldLabel`。
- 预编译中英数据表拆为独立 library；移除 `AssetMessage` 桥接层。
- 生成器与 `LanguageSource` 升级：通用复数（唯一 `:int` 自动启用或显式 `{n:int,plural}`）、结构化校验诊断 `PackIssue` / `PackIssueKind`、可选 `locales/aliases.yaml`。
- `FoxyTexts` 缓存 `missing` / `unreachablePluralForms`，新增 `resolveField` / `byPath`。
- 过渡层 `FoxyDefaults` / `GameDefaults` / `FoxyUiDefaults` 暂留，保证主干全绿。

### 第二步：拆分 `game/*.yaml` 并迁移定义与实体（提交 `254b3d330`）

- 删除 `definitions.yaml`，拆分为 22 个 `game/*.yaml`；`foxy_i18n` 中删除 `GameDefaults`。
- `foxy_game` 全部枚举/标志/字段规格改为持有 `const FoxyMessage`（`FoxyMsg` 常量）；`foxy_annotation` 的注解参数改为 `FoxyMessage`；`foxy_generator` 直接读取消息标识生成代码。
- `foxy_agent` 的 `ColumnSemantics` / `ColumnFlag` / `ColumnSemanticBranch` 改为持有 `FoxyMessage`，语义输出在展示边界解析。
- 应用层实体、picker、页面、字段语义与 `foxy_lint` 规则迁移；新增 `foxy_game` 跨包契约测试（`game_localization_test.dart` 等）。
- 旧 `FoxyDefaults`（约 2,077 个常量）与应用侧 `metadata()`、`foxy_ui` 跨包生成暂留，交由后续步骤清理。

## 4. 剩余步骤

### 第三步：应用层常量迁移并删除 `FoxyDefaults` 过渡层

**目标**：应用层目录、路由、设置、筛选与页面不再引用字符串默认值常量；彻底删除 `FoxyDefaults` 与 `FoxyTexts.metadata()`。

**现状**：约 113 个文件（lib 110、test 3）引用 `FoxyDefaults`，涉及 metadata 1,947、tabs 68、filters 62 共 2,077 个常量；`FoxyTexts.metadata()` / `context.t.metadata()` 约 257 处（应用 lib 239、应用 test 6、`foxy_i18n` 测试 6、`foxy_lint` 规则与测试 6）。

**改动点**：

1. **目录与注册表改为持有 `FoxyMessage`**
   - `RouterMenu`：`title`、`description` 由 `String` 改为 `FoxyMessage`（`FoxyMsg.metadataMenu…`）；`legacyTitle` 等非显示用途字符串按需保留或改为明确的中文兜底。
   - `FeatureDomain`、`FeatureEntity`、`DashboardFeature`、`SettingEntry`、`SettingSection`、`FoxyShortcut`、`TableDisplayNames` 中的标签、描述与 `filters` 记录全部改为 `const FoxyMessage`。
   - 显示层（`router_node.dart`、`router_menu.dart`、`feature_entity.dart`、`setting_page.dart`、`quick_jump_dialog.dart` 等）统一改为 `texts.resolve(message)`，删除 `texts.metadata(...)` 调用。
2. **列表筛选与字段帮助**
   - 各列表页 `_module.filters` 改用 `FoxyMsg.filters…` 常量；`context.t.metadata(_module.filters.xxx)` 改为 `context.t.resolve(_module.filters.xxx)`。
   - `foxy_field_help_resolver.dart` 等拼接字段标签的位置改为先解析 `ColumnSemantics.label` 再拼接。
3. **删除过渡生成链路**
   - 删除 `packages/foxy_i18n/lib/foxy_defaults.dart`、`foxy_defaults.g.dart` 与 `packages/foxy_i18n/tool/generate_defaults.dart`。
   - `generate_i18n.dart` 不再生成 `FoxyDefaults`；`lib/foxy_i18n.dart` 移除其导出。
   - 移除 `FoxyTexts.metadata()` 及 `foxy_texts_lookups.g.dart` 中 `_metadata` 映射（保留必要查找逻辑或改用 `FoxyTextId`）。
   - `foxy_generator/lib/src/catalog/catalog_reader.dart` 不再解析 `foxy_defaults.g.dart`，改为从 `RouterMenu` / `FoxyListModule` 的 `FoxyMessage` 常量读取或直接校验消息标识；同步更新 `foxy_generator/test/feature_catalog_generator_test.dart`。
4. **`foxy_lint` 规则与测试**
   - 更新 `foxy_lint/lib/src/rules/standard_input_placeholder.dart` 中的推荐写法与自动修复文本：`context.t.metadata(_module.filters.xxx)` 改为 `context.t.resolve(_module.filters.xxx)`；同步更新该规则与 `form_item_label_use_fields_rule_test.dart` 等测试。
   - 删除 `foxy_i18n/test/l10n/foxy_texts_test.dart` 中针对 `texts.metadata(FoxyDefaults.…)` 的用例，改为 `FoxyTexts.resolve(FoxyMsg.…)`。
5. **测试与校验**
   - 更新 `catalog_usage_test.dart`、`app_localizations_test.dart`、`foxy_locale_picker_test.dart`、`dbc_sync_util_test.dart` 等测试为 `FoxyTexts.resolve` / `FoxyMsg` 断言。
   - 确认旧符号引用为零：`FoxyDefaults`、`.metadata(`（仅允许 `RawInput` 等业务同名方法，i18n 相关为零）；`generate_i18n --check` 无差异。

**验收**：`./check.sh` 全绿；仓库中不存在 `foxy_defaults.dart(.g.dart)`、`generate_defaults.dart` 及任何 `FoxyDefaults` / `FoxyTexts.metadata` 引用。

### 第四步：解除 `foxy_ui` 跨包生成

**目标**：`foxy_ui` 独立维护自己的中文兜底与 `FoxyUiLabels`；`foxy_i18n` 不再向其他包写源码。

**现状**：`generate_defaults.dart` 同时生成 `foxy_ui/lib/src/foxy_ui_defaults.g.dart` 与 `foxy_ui/lib/src/foxy_ui_labels.g.dart`；`foxy_ui` 内 8 个文件使用 `FoxyUiDefaults`；`FoxyTextScope` 通过 `FoxyUiLabels` 注入 15 个公共控件文案。

**改动点**：

1. **手写 `FoxyUiLabels` 与中文兜底**
   - 将 `FoxyUiLabels`（`InheritedWidget`、字段、`maybeOf`、`updateShouldNotify`）改写在 `packages/foxy_ui/lib/src/foxy_ui_labels.dart`，不再作为生成文件的 `part`。
   - 将 `FoxyUiDefaults` 的中文兜底直接手写为 `foxy_ui` 内常量（或合并进 `foxy_ui_labels.dart`），覆盖列表、详情、表格、分页、右键菜单等控件共约 15 条文案。
   - 删除 `foxy_ui_defaults.dart`、`foxy_ui_defaults.g.dart`、`foxy_ui_labels.g.dart`；`foxy_ui.dart` 导出调整。
2. **主题枚举标签去默认值依赖**
   - `FoxyThemeMode` / `FoxyThemePreset` 不再持有 `FoxyUiDefaults.*` 字符串。方案保持 `foxy_ui` 不依赖 `foxy_i18n`：枚举只保留 `configValue`（和可选中文兜底），设置页通过 `context.t.resolve(FoxyMsg.uiDefaultsThemeModeSystem)` / `FoxyMsg.uiDefaultsThemePreset…` 显示当前语言标签。
   - 检查 `FoxyTextScope` 注入的 15 个字段与 `FoxyUiLabels` 字段一一对应，切换语言仍立即生效。
3. **生成器与校验**
   - 删除 `generate_defaults.dart`（若第三步尚未删除则在此步骤一并清理）；`generate_i18n.dart` 不再输出 `foxy_ui` 文件。
   - 检查 `foxy_lint` / `foxy_generator` 中涉及 `FoxyUiDefaults`、`FoxyUiLabels` 的规则与测试。
   - `ui_defaults.yaml`：主题模式与主题预设词条仍保留在 `foxy_i18n/locales` 供应用通过 `FoxyMsg` 解析；其余仅服务于 `FoxyUiDefaults` 的字段按实际引用清理或保留为 `common.*` 公共词条。

**验收**：`foxy_ui` 不依赖 `foxy_i18n`；全仓无 `FoxyUiDefaults` 生成文件与跨包写入；`./check.sh` 全绿；独立使用 `foxy_ui` 时控件仍显示中文兜底。

### 第五步：清理历史机翻与自动提取的 key

**目标**：未发布前定型社区包契约，清理早期自动提取/机翻产生的流水线式 key 名。

**现状示例**：

- `activity.yaml`：`activitySqlExportDialog.buildPreviewPanelChild2`、`copyedSqlToClipboard`、`limitedNumberOfCopies`
- `metadata.yaml`：部分由界面控件自动提取的键名
- `modules/*.yaml` 与页面文案中的序号化、病句式键名

**改动点**：

1. 盘点并重命名 `activity.yaml`、`metadata.yaml`、`modules/*.yaml` 及页面文案中的非语义化 key，改为描述用途的语义名（例如 `previewPanel`、`copiedSqlToClipboard`、`instanceLimit` 等）；同步重命名 `zh-CN` 与 `en-US` 两侧文件。
2. 同步更新代码引用：`FoxyMsg.activity…` / `context.t.activity…` / `FoxyTexts.msg.activity…` 等；确保 `.fields.` 命名空间与 12 宽度单位预算规则不被破坏。
3. 重新生成并核对 `foxy_text_id.g.dart` / `foxy_msg.g.dart` / `foxy_texts_terms.g.dart` 差异；不手改生成文件。
4. 不创建 `aliases.yaml`（尚未发布，无需保留旧 key 别名）；保留生成器对可选别名文件的支持。

**验收**：生成词条中无流水线式命名；全仓生成一致、`./check.sh` 全绿；社区语言包模板按新 key 导出。

### 第六步：语言包与社区翻译体验收尾

**目标**：修复设计评审中列出的社区包导入与语言管理体验缺陷。

**改动点**：

1. **`LanguagePack.decode` 忽略系统打包垃圾文件**：跳过 `__MACOSX/`、`.DS_Store` 等条目而不是整包报错；继续保持 256 条目上限、4 MiB 上限、路径白名单、重复路径与符号链接校验。`foxy/test` 增加包含 `__MACOSX` 的合法 ZIP 用例。
2. **`LanguageDialog` 长列表与诊断展示**：`missing` / `unreachablePluralForms` 已在 `FoxyTexts` 缓存；对话框对超长缺失列表做截断展示或虚拟滚动，避免 8,000 行文本卡顿；结构化 `PackIssue` 按 `path` / `kind` / `detail` 展示无效词条原因。
3. 补充语言包导入/导出、缺译回退、无效词条诊断相关测试。

**验收**：含 `__MACOSX` 的社区包可正常加载；超大缺失列表界面可流畅打开；`./check.sh` 全绿。

### 第七步：文档与约定同步

**目标**：清除文档中旧架构描述，使开发者约定与新实现一致。

**改动点**：

1. 重写 [`doc/i18n.md`](i18n.md)「给开发者」与「固定定义与后台任务」章节：删除 `FoxyDefaults` / `GameDefaults` / `AssetMessages` / `metadata()` / `definition()` / `foxy_texts_*.g.dart` 描述，改为 `message.dart` / `FoxyMsg` / `FoxyMessage` / `FoxyTexts.resolve` / 拆分后的 `game/*.yaml` 与 `modules/*.yaml` 路径。
2. 更新 `CONVENTIONS.md` 第 19、37、116 行关于生成常量与 `FoxyDefaults.filters…` 的约定。
3. 更新 `README.md` 第 103 行与 `doc/module-workflow.md` 第 44 行（筛选占位文字改用 `FoxyMsg.filters…` + `context.t.resolve`）。
4. 检查 `AGENTS.md` / `doc/codegen` 中涉及旧生成文件和注解参数类型的引用。

**验收**：全仓无过时旧 API 文档描述；`./check.sh` 最终通过。

## 5. 每步通用验收

- `cd packages/foxy_i18n && dart run tool/generate_i18n.dart --check` 无差异。
- `dart run sort_members --check`、`dart format --output=none --set-exit-if-changed packages`、`dart analyze` 全部通过。
- `./check.sh` 退出码为 0。
- 不手改任何生成文件；修改生成输入后重新生成并核对差异。
- 本文件范围之外的改动（如新增配置项、额外抽象、未确认的社区包格式调整）不纳入实施。
