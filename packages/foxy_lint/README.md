# foxy_lint

Foxy 的自定义 Dart analyzer plugin，静态守护跨层依赖边界、代码生成命名约定、UI 组件规范与注释/异常语言约束。

## 结构

- `lib/main.dart`：插件入口，注册全部 38 条自定义 warning 规则。
- `lib/src/rules/`：各条规则实现（私有实现目录，不对外导出）。
- `test/`：基于 `analyzer_testing` 的规则单测与仓库 YAML 注释语言检查测试。

规则清单与启用配置见 [CONVENTIONS.md](../../CONVENTIONS.md#4-foxy_lint-规则) 与工作区根 [analysis_options.yaml](../../analysis_options.yaml)。

## 验证

```sh
dart analyze
dart test -j 1
```
