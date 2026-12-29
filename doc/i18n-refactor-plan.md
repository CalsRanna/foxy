# i18n 强类型化重构实施计划

本文记录 i18n 强类型化重构的既定取舍与已完成步骤，供回顾与验收使用。架构说明见 [国际化说明](i18n.md)，模块开发约定见 [模块开发清单](module-workflow.md)。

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

### 第三步：应用层常量迁移并删除 `FoxyDefaults` 过渡层（提交 `e3ecf7804`）

- `RouterMenu`、`FeatureDomain`、`FeatureEntity`、`DashboardFeature`、`SettingEntry`、`SettingSection`、`FoxyShortcut`、`TableDisplayNames` 等目录与注册表改为持有 `FoxyMessage` 常量，显示层在展示边界解析。
- 列表页 `_module.filters` 改用 `FoxyMsg.filters…` 常量并以 `context.t.resolve(...)` 解析占位文字；字段帮助等拼接位置先解析标签再拼接。
- 删除 `FoxyDefaults`、`FoxyTexts.metadata()`、默认值生成链路及相关导出；功能目录生成器改为读取 `RouterMenu` / `FoxyListModule` 的 `FoxyMessage`。
- `foxy_lint` 规则、生成器测试与跨包契约测试同步更新。

### 第四步：解除 `foxy_ui` 跨包生成（提交 `1e882df45`）

- `foxy_ui` 手写 `FoxyUiLabels` 与 `FoxyUiDefaults` 中文兜底，不再依赖 `foxy_i18n` 或接收跨包生成文件。
- `FoxyThemeMode` / `FoxyThemePreset` 去掉内嵌标签，应用侧设置页通过 `FoxyMsg.uiDefaultsThemeMode…` / `FoxyMsg.uiDefaultsThemePreset…` 解析当前语言选项。
- 清理相关生成文件、导出与测试，`ui_defaults.yaml` 中主题词条保留供应用解析。

### 第五步：清理历史机翻与自动提取的 key（提交 `4c116f28b`）

- 盘点并重命名 `activity.yaml`、`metadata.yaml`、`modules/*.yaml` 及页面文案中的流水线式、序号化与病句式 key，同步中英文 YAML、代码引用与生成产物。
- 未创建 `aliases.yaml`，保留生成器对可选别名文件的支持。

### 第六步：语言包与社区翻译体验收尾（提交 `fcb722f3f`）

- `LanguagePack.decode` 忽略 `__MACOSX/`、`.DS_Store`、`Thumbs.db`、`desktop.ini`、`._*` 等系统归档条目，保留 256 条目、4 MiB、路径白名单、重复路径与符号链接校验。
- `LanguageDialog` 对超长缺失列表和无效诊断做截断展示，超出时显示「另有 N 条未显示」；无效词条按 `path` / `kind` / `detail` 展示，并支持测试注入语言包加载器。
- 补充系统归档条目、symlink 拒绝、缺译回退、结构化诊断与长列表截断测试。

### 第七步：文档与约定同步（提交 `1027c286e`）

- 重写 `doc/i18n.md`「给开发者」与「固定定义与后台任务」，同步 `CONVENTIONS.md`、`README.md`、`doc/module-workflow.md`、`doc/codegen/usage.md`、`doc/codegen/generators.md` 与 `packages/foxy_i18n/README.md`，改为当前 `message.dart`、`FoxyMsg` / `FoxyMessage`、`FoxyTexts.resolve`、拆分目录与生成产物描述。
- 全仓旧 API 文档名称清零（历史计划本身除外），`./check.sh` 最终通过。

## 4. 每步通用验收

- `cd packages/foxy_i18n && dart run tool/generate_i18n.dart --check` 无差异。
- `dart run sort_members --check`、`dart format --output=none --set-exit-if-changed packages`、`dart analyze` 全部通过。
- `./check.sh` 退出码为 0。
- 不手改任何生成文件；修改生成输入后重新生成并核对差异。
- 本文件范围之外的改动（如新增配置项、额外抽象、未确认的社区包格式调整）不纳入实施。
