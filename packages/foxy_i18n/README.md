# foxy_i18n

Foxy 的纯 Dart 国际化包，零运行时第三方依赖，不依赖 Flutter、桌面插件或业务表实体。

公开入口（禁止跨包导入 `src/`）：
- `package:foxy_i18n/message.dart`：轻量消息入口。底层包用分组生成的 `Foxy*Messages`（如 `FoxyMetadataMenuMessages`、`FoxyMetadataTableMessages`、`FoxyMetadataItemMessages`、`FoxyFilterMessages`、`FoxyTabMessages`、`FoxyGameItemMessages`）引用编译期常量，用 `FoxyMessageAccessors.msg` 构造带参数的 `FoxyMessage`，无需拉入预编译中英文数据表。
- `package:foxy_i18n/foxy_i18n.dart`：完整运行时，导出 `message.dart` 与 `FoxyTexts`（内置 `FoxyTexts.chinese` / `FoxyTexts.english`）。

包含能力：
- 中英文文案目录 `locales/{zh-CN,en-US}/`，中文为基准并声明参数类型与复数，英文只写占位符名称与复数分支
- 强类型访问器 `FoxyMessageAccessors<R>` 供即时翻译和延迟消息共用。`FoxyTexts.msg` 与 `FoxyMessageAccessors.msg` 是同一实例
- 独立预编译中英数据 library（`FoxyTranslationsZh` / `FoxyTranslationsEn`），运行时查表渲染，无回退链与 YAML 解析开销
- 构建期编译器与校验器（`tool/src/` 下的 `LanguageSource`、`LanguageSchema`、`LanguageCompiler`、`FoxyCatalogRules`），集中检查参数占位符、复数分支、静态命名空间、中文筛选标签格式
- 生成器 `tool/generate_i18n.dart`，生成本包类型、分组编译期消息常量与预编译目录（`foxy_message_ids.g.dart`、`const/foxy_*_messages.dart` + `foxy_const_messages.dart`、`foxy_message_accessors.g.dart`、`foxy_translations_zh.g.dart`、`foxy_translations_en.g.dart`）

在本包目录运行 `dart run tool/generate_i18n.dart` 重新生成产物，`--check` 只校验是否同步；运行 `dart run tool/check_unused_i18n.dart` 扫描工作区 `lib/` 中的未引用死词条；根目录的 `./check.sh` 会自动执行这两项校验。

详见 [国际化说明](../../doc/i18n.md)。
