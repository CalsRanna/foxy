# foxy_annotation

Foxy 的纯 Dart 注解定义包，为 `foxy_generator` 提供实体、仓储、ViewModel 与字段语义声明。

## 公开入口

统一通过 `package:foxy_annotation/foxy_annotation.dart` 导入，禁止跨包导入 `lib/src/`：

- 实体注解：`@FoxyFullEntity`、`@FoxyFullField`、`@FoxyBriefEntity`、`@FoxyBriefField`
- 仓储与筛选注解：`@FoxyRepository`、`@FoxyFilter`
- 视图模型注解：`@FoxyDetailViewModel`、`@FoxyLinkedDetailViewModel`、`@FoxyLinkedListViewModel`、`@FoxyListViewModel`
- 字段语义注解 `@FoxyFieldMeaning` 支持六种声明。`.enumValues` 表示枚举，`.enumList` 表示字符串中用逗号分隔的枚举编号，`.flags` 表示位标志，`.number` 解释整数特殊值，`.reference` 指明引用目标，`.conditional` 按其他字段的值选择语义分支。

本包依赖 `foxy_game`（仅导入 `definition.dart` 复用 `FlagItem`）、`foxy_i18n`（仅导入 `message.dart` 复用 `FoxyMessage`）与 `meta`，不依赖 Flutter 或数据库。详细用法见 [doc/codegen/usage.md](../../doc/codegen/usage.md)。

## 验证

```sh
dart analyze
```
