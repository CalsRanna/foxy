# Foxy i18n 架构分析与演进建议

本文记录对 Foxy 国际化（`packages/foxy_i18n` 及各层集成）的架构梳理、量化盘点、方案对比与后续演进建议，作为技术决策与迭代参考。现行开发规范以 [i18n.md](i18n.md) 与 [CONVENTIONS.md](../CONVENTIONS.md) 为准。

- [1. 架构总览与规模盘点](#1-架构总览与规模盘点)
- [2. 现有核心设计亮点](#2-现有核心设计亮点)
- [3. 架构路线对比](#3-架构路线对比)
- [4. 五大可演进方向与痛点分析](#4-五大可演进方向与痛点分析)
- [5. 分阶段演进优先级建议](#5-分阶段演进优先级建议)

---

## 1. 架构总览与规模盘点

Foxy 未采用 Flutter 官方 `gen-l10n` / `intl`（ARB）或 `slang`，而是实现了一套**纯 Dart、零运行时第三方依赖、构建期全量编译**的自研国际化方案。核心思想是将**消息身份（Message Identity）**与**译文渲染（Translation Rendering）**彻底解耦，并通过构建期编译器与 `foxy_lint` 将错误拦截在运行之前。

### 1.1 架构全景

```mermaid
flowchart TB
  subgraph Source["1. 文案源码 (Single Source of Truth)"]
    ZH["locales/zh-CN/*.yaml<br/>基准：定义键、参数类型、复数、@common 引用"]
    EN["locales/en-US/*.yaml<br/>译文：占位符名 + 可选 one/other 复数分支"]
  end

  subgraph Build["2. 构建期流水线 (packages/foxy_i18n/tool/)"]
    LS["LanguageSource<br/>路径转小驼峰 + 键格式校验"]
    LSC["LanguageSchema<br/>解析参数类型 / pluralSlot / 单跳引用"]
    LC["LanguageCompiler<br/>编译模板为字面量+槽位数组 + 缺键/占位符校验"]
    FCR["FoxyCatalogRules<br/>静态命名空间与筛选标签格式约束"]
    GEN["generate_i18n.dart<br/>产出 47 个生成文件（--check 与 check_unused_i18n 接入 check.sh）"]
  end

  subgraph Runtime["3. foxy_i18n 双公开入口"]
    MSG["package:foxy_i18n/message.dart (轻量入口)<br/>FoxyMessageId / FoxyMessage<br/>42 个 Foxy*Messages / FoxyMessageAccessors.msg"]
    FULL["package:foxy_i18n/foxy_i18n.dart (完整运行时)<br/>导出 message.dart + FoxyTexts<br/>FoxyTranslationsZh / FoxyTranslationsEn"]
  end

  subgraph Consumers["4. 各层消费方式"]
    PURE["纯 Dart 底层包<br/>foxy_annotation / foxy_game / foxy_core / foxy_agent<br/>及 Isolate Worker"]
    APP["主应用 foxy<br/>FoxyLanguageMode -> FoxyApp -> FoxyTextScope<br/>context.t / context.t.resolve(...)"]
    UI["foxy_ui (零 i18n 依赖)<br/>FoxyUiLabels / FoxyUiStrings<br/>内置中文 fallback"]
  end

  ZH --> LS
  EN --> LS
  LS --> LSC --> LC --> FCR --> GEN
  GEN --> MSG
  GEN --> FULL
  MSG -.->|仅持消息身份，不拉译文表| PURE
  FULL --> APP
  APP -->|FoxyTextScope 注入| UI
```

### 1.2 当前词库规模统计

| 指标 | 数值 | 说明 |
| --- | --- | --- |
| YAML 文件数 | 108 组（中/英各 108 个） | 分布在公共目录、`modules/`、`metadata/`（13 组）与 `game/`（含 `game/glossary.yaml`） |
| 总词条数（`FoxyMessageId`） | 8,534 | 静态文案 8,243（其中编译期常量 5,680）+ 参数化 291（含复数 10 条） |
| 命名空间类型数 | 310 | 全部以 Dart 3 `extension type` 生成 |
| `@common.*` 单跳引用数 | 61 | 中文基准中显式引用的次数 |
| 生成代码总规模 | 35,957 行 / ~2.10 MB | 47 个文件（4 个 `.g.dart` + `foxy_const_messages.dart` + 42 个 `const/*.dart`，后者合计 ~0.67 MB） |
| 纯文本去重统计 | 8,182 条中 6,496 条唯一 | 静态无参文案（不含 `@` 引用）约 1,686 处重复（如「备注」27 次、「地图」16 次） |

按顶级命名空间分布，**90%** 为游戏领域定义、表单字段与元数据：

- `game`：3,626 条（42.5%）
- `modules`：2,115 条（24.8%）
- `metadata`：1,908 条（22.4%）
- 应用壳与公共 UI（`shell`、`sync`、`integrity`、`tabs`、`filters`、`assistant`、`activity`、`shared`、`errors`、`common`、`feedback`、`assets` 等）：885 条（10.4%）

---

## 2. 现有核心设计亮点

### 2.1 双入口分层与编译期常量
- **轻量入口** [message.dart](../packages/foxy_i18n/lib/message.dart)：仅暴露 `FoxyMessageId`、`FoxyMessage`、分组编译期常量（42 个 `Foxy*Messages` 常量类，覆盖 `game/*` 24 组含 `glossary`、`metadata/*` 13 组及 `filters`、`tabs`、`uiDefaults`、`assets`、`language`，由 [foxy_const_messages.dart](../packages/foxy_i18n/lib/src/l10n/foxy_const_messages.dart) 导出）与 `FoxyMessageAccessors.msg`，不拉入中英文预编译译文表。
- **完整入口** [foxy_i18n.dart](../packages/foxy_i18n/lib/foxy_i18n.dart)：导出 `message.dart` 与 [FoxyTexts](../packages/foxy_i18n/lib/src/l10n/foxy_texts.dart) 渲染运行时。
- [FoxyMessage](../packages/foxy_i18n/lib/src/l10n/foxy_message.dart) 为不可变值对象，支持 `const` 构造（`FoxyMessage.of`）和值相等性（`==` / `hashCode`），并提供 `FoxyMessage.literal` 容纳不可翻译的内部技术码与测试夹具。
- 该设计使注解（`@FoxyFieldMeaning`）、游戏静态定义（`foxy_game`）、密封异常映射（[FoxyExceptions.describe](../packages/foxy_core/lib/src/exception/foxy_exceptions.dart)）与后台 Isolate Worker 都能跨层安全传递强类型消息，直至 UI 边界再由 `context.t.resolve(...)` 求值。

### 2.2 同构泛型访问器 + `extension type` 零开销 API
- [FoxyMessageAccessors\<R\>](../packages/foxy_i18n/lib/src/l10n/foxy_message_accessors.dart) 通过注入 `_Emit<R>` 让即时翻译与延迟构词共享完全相同的类型签名：
  - `FoxyTexts extends FoxyMessageAccessors<String>`：绑定 `_table.render`，直接产出 `String`。
  - `FoxyMessageAccessors.msg`（即 `FoxyTexts.msg`）：类型为 `FoxyMessageAccessors<FoxyMessage>`，绑定 `FoxyMessage.create`，产出 `FoxyMessage`。
- 310 个嵌套命名空间均以 Dart 3 `extension type` 生成，编译擦除后链式调用零中间对象分配。
- `game.*`、`metadata`、`filters`、`uiDefaults` 通过 [FoxyCatalogRules.constantsOnly](../packages/foxy_i18n/tool/src/foxy_catalog_rules.dart) 跳过访问器树生成，统一走分组生成的 `Foxy*Messages` 常量并兼容数字键。

### 2.3 构建期预编译与 O(1) 扁平查表引擎
构建期工具（[generate_i18n.dart](../packages/foxy_i18n/tool/generate_i18n.dart)、[language_compiler.dart](../packages/foxy_i18n/tool/src/language_compiler.dart)）将模板预编译为按 `FoxyMessageId.index` 对齐的 `const List<Object>`：

| 模板形态 | 预编译结构 | 运行时行为 |
| --- | --- | --- |
| 纯静态文本 | `String` | `entries[id.index]` 直接返回，零分配 |
| 参数化模板 | `List<Object>`（字面量与参数槽位交错） | 无正则解析，线性遍历写入 `StringBuffer` |
| 复数模板 | `Map<String, Object>`（`one` / `other`） | 按 `id.pluralSlot` 取整参 O(1) 分发 |

当参数类型为 `message` 时递归渲染嵌套 `FoxyMessage`；普通 `String` 参数直接写入，用户输入中的 `{...}` / `@...` 不会被二次解析。

### 2.4 中文基准 Schema 与 Fail-fast 校验
- 中文 YAML 作为唯一 Schema 源声明参数类型（默认 `String`，可选 `int`、`double`、`num`、`message`）、复数槽位及 `@common.*` 单跳引用；英文 YAML 只需写占位符名称与复数分支，公共引用自动继承。
- 缺译、多余键、类型冲突、占位符错误及中文筛选格式校验均在生成期报错；根目录 [check.sh](../check.sh) 执行 `--check` 保证生成产物与 YAML 同步。

### 2.5 Flutter 联动与 `foxy_ui` 依赖反转
- [FoxyLanguageMode](../packages/foxy/lib/shared/state/foxy_language_mode.dart)（`system` / `zh` / `en`）持久化于 `config.yaml` 与 `FoxyStateViewModel.interfaceLanguage`，由 [FoxyApp](../packages/foxy/lib/app/foxy_app.dart) 同步驱动 `ShadApp.router(locale: ...)` 与 [FoxyTextScope](../packages/foxy/lib/shared/ui/foxy_text_scope.dart)，实现单帧热切换。
- `foxy_ui` 零 `foxy_i18n` 依赖：由 `FoxyTextScope` 缓存并注入 [FoxyUiLabels](../packages/foxy_ui/lib/src/foxy_ui_labels.dart)（`FoxyUiStrings`），脱离主应用时 `FoxyUiLabels.of(context)` 自动退化为内置 `FoxyUiStrings.fallback`。
- 界面语言（`foxy_i18n`）与游戏数据库/DBC 多语言（`DbcLocale` / `FoxyLocalePicker`）完全正交隔离。

### 2.6 Lint 与测试立体防线
- [no_hardcoded_chinese_texts](../packages/foxy_lint/lib/src/rules/no_hardcoded_chinese_texts.dart)：禁止 `page`、`shared/ui`、`view_model`、`entity`、`picker`、`foxy_ui`（兜底表除外）与 `foxy_game` 直接引用 `FoxyTexts.chinese` 或硬编码中文/全角标点字符串字面量，同时保留非 UI 角色（LLM 工具、历史快照）使用规范中文的能力。
- [form_item_label_use_i18n](../packages/foxy_lint/lib/src/rules/form_item_label_use_i18n.dart)：跨局部变量、形参、返回值与条件/switch 分支追踪 `FoxyFormItem(label:)` 来源。
- `standard_input_placeholder`：约束列表筛选框按顺序使用 `FoxyFilterMessages.*`。
- 自动化测试：[game_localization_test.dart](../packages/foxy_game/test/definition/game_localization_test.dart) 检测英文动态标签残留汉字；[catalog_quality_test.dart](../packages/foxy_i18n/test/l10n/catalog_quality_test.dart) 全量校验所有词条与分支非空、`en-US` 全表无意外 CJK 字符/全角标点、大小写碰撞以及全部英文复数分支差异。

---

## 3. 架构路线对比

**核心结论**：不应推倒迁移到 `gen-l10n` / `intl` / `slang`（会丧失编译期常量注解、纯 Dart 领域层与轻量双入口等关键优势）；应在保留当前核心范式的基础上，按需做局部结构升级。

| 维度 | 演进版自研（推荐） | 域分片去中心化（各包自治词库） | 维持现状 | 迁移主流库（slang / gen-l10n） |
| --- | --- | --- | --- | --- |
| 编译期常量与纯 Dart 兼容 | 完整支持 | 完整支持 | 完整支持 | 弱（难无缝接入注解与纯 Dart） |
| IDE 补全与可读性 | 极佳（按域分层） | 极佳（按包隔离） | 良好（已收敛为 42 个 `Foxy*Messages` 分组） | 中等 |
| 增量编译影响面 | 中等 | 极小（改模块不伤底层包） | 大（改一字全库重编） | 中等 |
| 多语种 / 社区语言包扩展 | 易扩展 | 需汇总注册表 | 需改引擎 | 原生支持 CLDR |
| 改造成本 | 低（平滑演进） | 高（需改多包构建流） | 零 | 极高（需重写跨层消息体系） |

---

## 4. 五大可演进方向与痛点分析

### 4.1 拆分平铺的 `FoxyConstMessages`，消除超长常量与“跨表借词”（已落地分组拆分）
- **原痛点**：旧 `foxy_const_messages.g.dart` 单文件 1.0 MB / 8,439 行，全部常量平铺在同一类中且把仅在运行时访问的命名空间（`modules`、`common`、`shell` 等）也无差别生成了 2,500+ 个无用常量；早期游戏枚举中还存在跨表借词。
- **已落地改进**：
  - 按 `game/*` 24 个子域（含新增共享术语表 `game/glossary.yaml`）、`metadata/*` 13 个职责/业务域分组（并将 34 条纯运行时状态文案迁回 `sync`/`shell`/`assistant`/`integrity`/`feedback` YAML）及 `filters`/`tabs`/`uiDefaults`/`assets`/`language` 收敛生成 42 个 `Foxy*Messages` 常量类（位于 `packages/foxy_i18n/lib/src/l10n/const/`，由 `foxy_const_messages.dart` 统一导出），消除 212 KB 单体 `FoxyMetadataMessages` 与 2,500+ 个纯运行时冗余常量；
  - 将职业、种族、阵营、声望等级、法术派系、基础宝石色、角色属性与 `none`/`yes`/`no` 共 8 组 88 条无歧义游戏基础术语沉淀入 `game/glossary.yaml`（`FoxyGameGlossaryMessages`），清理 337 条跨域重复键；
  - 将剩余 151 条跨表借壳键名重命名为 161 条语义隔离的本域枚举/字段键，并同步更新 `foxy_game` 定义与 `game_data_field_semantics.g.dart`。

### 4.2 解耦中心化单仓库词典，按需演进为域分片（Domain-Sharded Catalog）
- **痛点**：`foxy_i18n` 位于依赖最底层却集中承载所有 95 组业务 YAML，[FoxyCatalogRules](../packages/foxy_i18n/tool/src/foxy_catalog_rules.dart) 反向耦合上层业务命名规范；全局单一 `FoxyMessageId` 枚举导致修改任意业务模块文案即触发几乎全 Workspace 重编。
- **改进设计**：将「i18n 引擎与编译器」和「各域词库」解耦，`FoxyMessage` 标识升级为 `(domain, slot)` 或接口化的 `FoxyMessageKey`，使 `foxy_game`、`foxy_core`、`foxy` 各自维护本包 YAML 与编译产物，由应用层统一组合注册。

### 4.3 补齐死词条（Dead Key）扫描与重复文案治理（死词条检查已落地）
- **现状与已落地改进**：
  - 已实现 [unused_i18n_scanner.dart](../packages/foxy_i18n/tool/src/unused_i18n_scanner.dart) 与 CLI 工具 [check_unused_i18n.dart](../packages/foxy_i18n/tool/check_unused_i18n.dart) 并接入根目录 [check.sh](../check.sh)（同时随 CI 自动运行），清理了首次扫描检出的 2 条历史僵尸词条（`assistant.agentComposer.loadingModelConfiguration`、`feedback.unknownVersion`）；随后抽离共享 [catalog_symbols.dart](../packages/foxy_i18n/tool/src/catalog_symbols.dart) 消除对生成文件的正则依赖，并升级为「严格 AST 极速扫描 + 按需语义兜底」两阶段引擎，全仓扫描核心耗时由 ~35 秒降至 ~1.3 秒。
- **后续可选深化**：
  - 8,182 条静态无参文案中仍存在 1,686 处重复文案，可按需将高频通用字段词（`id`、`name`、`comment`、`map`、`spell`、`quest` 等）逐步沉淀入 `common.yaml`，引导新模块优先单跳复用。

### 4.4 渲染引擎抽象为可插拔语言包 + Locale 级 CLDR 复数策略
- **痛点**：[FoxyTexts](../packages/foxy_i18n/lib/src/l10n/foxy_texts.dart) 构造私有且仅内置中/英两套常量表；`_selectPlural` 写死 `(count == 1) ? 'one' : 'other'`；缺少轻量的 locale-aware 格式化器（数字千分位、列表连接符）。
- **改进设计**：
  - 公开不可变的 `FoxyCatalogTable`，同时支持「内置预编译数组」和「外部社区语言包 Overlay（按 `FoxyMessageId.path` 加载并回退到 `en-US` 对应槽位）」，加载完成后仍保持 O(1) 查表；
  - 将复数判定抽象为 `typedef PluralCategoryResolver = String Function(int count)` 随 locale 注入，编译器按目标语言放行对应 CLDR 复数分支。

### 4.5 收敛 `foxy_ui` 注入样板并缓存语言单例（已落地）
- **原痛点**：`foxy_ui` 每新增一个公共组件文案需同步改动 4 个文件；调用侧存在 15 处 `maybeOf(context)?.xxx ?? FoxyUiDefaults.xxx` 样板（含 `FoxyPagination` 手写 `.replaceAll`）；更关键的是 `FoxyTextScope` 每次传入 `results: texts.common.results`（`extension type` 方法 tear-off 每次生成新闭包），导致 `FoxyUiLabels.updateShouldNotify` 在同语言重建时恒返回 `true` 误刷子树。
- **已落地改进**：
  - 将 15 个字段合并为不可变数据类 `FoxyUiStrings`（内置 `static const fallback` 直接替代 `FoxyUiDefaults`），`FoxyUiLabels` 仅持单一 `data` 字段并提供 `FoxyUiLabels.of(context)` 统一取值；
  - `FoxyTextScope` 通过 `Expando<FoxyUiStrings>` 按 `FoxyTexts` 实例弱缓存 `FoxyUiStrings`，彻底修复同语言重建时 `FoxyUiLabels.updateShouldNotify` 误触发问题并补齐回归测试。

---

## 5. 分阶段演进优先级建议

结合项目「存在更简单的做法时优先采用，不为假设的需求增加抽象」的原则，建议分两档推进：

1. **近期高性价比（随时可做，风险低、体感收益直接）**
   - **4.1 分层常量命名空间与游戏共享术语表**（已完成）：收敛 `FoxyConstMessages` 与 `FoxyMetadataMessages` 为 42 个 `Foxy*Messages` 常量类、将 34 条纯运行时文案迁回所属 Feature YAML、建立 `game/glossary.yaml`（`FoxyGameGlossaryMessages`）并清理全部跨表借壳键名，改善日常编码与阅读体验。
   - **4.5 收敛 `FoxyUiLabels` / `FoxyUiDefaults`**（已完成）：合并为 `FoxyUiStrings` + `FoxyUiLabels.of(context)`，并在 `FoxyTextScope` 中按 `FoxyTexts` 缓存实例修复误重建缺陷。
   - **4.3 死词条静态检查**（已完成）：已实现语义级 `tool/check_unused_i18n.dart` 并接入 `./check.sh`，同时清理了 2 条历史僵尸词条。
2. **远期按需触发（出现真实业务诉求时再开启）**
   - **4.4 可插拔社区语言包与 CLDR 复数**：待计划支持第三语种或社区翻译包时再实施（当前 `FoxyMessage.key` 已预留兼容锚点）。
   - **4.2 跨包域分片**：待词库规模继续翻倍、增量构建耗时显著上升，或 `foxy_game` 等底层包需要独立发布时再拆分；在此之前单包集中维护心智成本更低。
