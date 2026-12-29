# foxy_i18n

Foxy 的纯 Dart 国际化包，不依赖 Flutter、桌面插件或业务表实体。

统一入口：`package:foxy_i18n/foxy_i18n.dart`（禁止跨包导入 `src/`）。

包含能力：
- 中英文文案目录 `locales/{zh-CN,en-US}/`，中文为基准并声明参数类型，英文只写占位符名称
- 类型化词条访问器（`FoxyTexts` / `FoxyMessage`），消息在展示时解析，业务层不持有词典或 Flutter 上下文
- 编译期常量 `FoxyDefaults`，供注解、菜单与筛选项引用
- 词条编译与校验（`LanguageSource`），供生成器与社区语言包导入共用
- 生成器 `tool/generate_i18n.dart`，同时产出 `foxy_game` 与 `foxy_ui` 的常量文件

在本包目录运行 `dart run tool/generate_i18n.dart` 重新生成产物，`--check` 只校验是否同步；根目录的 `./check.sh` 会执行该校验。

社区语言包的 ZIP 封装与界面接入留在应用层，格式见 [国际化说明](../../doc/i18n.md)。
