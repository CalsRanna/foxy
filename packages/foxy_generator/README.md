# foxy_generator

Foxy 的 `build_runner` / `source_gen` 代码生成器包，读取 `foxy_annotation` 注解及应用源码结构，产出 Entity、Repository、ViewModel、Agent 字段语义、模块功能目录的 `*.g.dart` part 文件，以及 `RouteRegistry` 的 `*.routes.g.dart` 独立库文件。

## Builder 声明

本包在 `build.yaml` 中声明了 6 个 Builder（`auto_apply: dependents`），消费方在自身 `build.yaml` 的 `targets.$default.builders` 中配置扫描范围：

- `foxy_generator:foxy_entity`
- `foxy_generator:foxy_routes`
- `foxy_generator:foxy_feature_catalog`
- `foxy_generator:foxy_repository`
- `foxy_generator:foxy_view_model`
- `foxy_generator:foxy_semantics`

设计细节与扩展方式见 [doc/codegen/README.md](../../doc/codegen/README.md)。

## 验证

```sh
dart analyze
dart test -j 1
```
