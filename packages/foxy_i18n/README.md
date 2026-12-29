# foxy_i18n

Foxy 的纯 Dart 国际化包，不依赖 Flutter、桌面插件或业务表实体。

公开入口（禁止跨包导入 `src/`）：
- `package:foxy_i18n/message.dart`：零第三方依赖的消息入口。底层包用 `FoxyMsg` 引用编译期常量，用 `FoxyTerms.msg` 构造带参数的 `FoxyMessage` 和 `FoxyFieldLabel`。两者都无需加载译文或编译器。
- `package:foxy_i18n/foxy_i18n.dart`：完整运行时，导出 `message.dart`、`FoxyTexts` 以及译本加载 `LanguageEdition.community`、模板导出 `LanguageTemplate` 与校验报告 `LanguageReport`。

生成工具从 `package:foxy_i18n/language_source.dart` 导入 `LanguageSource`、`LanguageSchema` 和 `LanguageCompiler`。这个构建入口不依赖生成文件，可以在没有预编译词典时运行。

包含能力：
- 中英文文案目录 `locales/{zh-CN,en-US}/`，中文为基准并声明参数类型与复数，英文只写占位符名称
- 强类型访问器 `FoxyTerms<R>` 供即时翻译和延迟消息共用。`FoxyTexts.msg` 与 `FoxyTerms.msg` 是同一实例
- 独立预编译中英数据 library（`FoxyCatalogZh` / `FoxyCatalogEn`），避免下游分析消息标识时加载全量文案表
- 整包编译（`LanguageSchema` 与 `LanguageCompiler`），供生成器与社区语言包导入共用，支持可选 `locales/aliases.yaml` 兼容历史键名
- `FoxyCatalogRules` 集中约定静态命名空间、中文筛选标签格式和字段宽度。游戏选项由 `foxy_game` 定义并校验对应关系
- 生成器 `tool/generate_i18n.dart`，生成本包类型、编译期消息常量与预编译目录（`foxy_text_id.g.dart`、`foxy_msg.g.dart`、`foxy_texts_*.g.dart`、`foxy_catalog_*.g.dart`）

在本包目录运行 `dart run tool/generate_i18n.dart` 重新生成产物，`--check` 只校验是否同步；根目录的 `./check.sh` 会执行该校验。

社区语言包的 ZIP 封装与界面接入留在应用层，格式见 [国际化说明](../../doc/i18n.md)。
