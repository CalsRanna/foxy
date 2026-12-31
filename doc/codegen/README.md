# Foxy 代码生成系统

Foxy 用 **「注解声明 + 代码生成 + 显式覆写」** 支撑 160 余张数据库表的 CRUD、字段语义层、模块功能目录与表/主键路由注册表：手写层只声明「是什么」（注解），机械样板由生成器产出（Entity 值语义、Repository 查询层、ViewModel 表单控制器与行为骨架、游戏数据字段语义注册表、模块功能目录、RouteRegistry 路由注册表），生成默认覆盖不了的场景在业务类里显式 `@override`。

本文档面向**想理解、扩展或维护生成器本身**的开发者,而不是使用生成器的业务开发者。业务侧使用方式见 [使用指南](usage.md)。

## 文档目录

| 文档 | 内容 |
| --- | --- |
| [README.md](README.md) | 本文:整体架构、设计原则、数据流、流水线 |
| [usage.md](usage.md) | 业务侧使用指南:注解速查、5 种形态、覆写模式、常见问题 |
| [generators.md](generators.md) | 每个生成器的 reader/model/emitter 逐层详解、关键校验、生成产物 |
| [extending.md](extending.md) | 扩展指南:如何改现有生成器、如何新增生成器、调试技巧、测试 |

## 一句话总结

```
手写注解 → reader 读取 → 模型 → emitter 生成源码 → 通过 part 或 import 接入
```

## 目录布局

注解与生成器是独立 workspace 包（monorepo，app 在 `packages/foxy/`）：

```text
packages/foxy_annotation/lib/
├── foxy_annotation.dart             # 唯一公开入口（导出全部注解）
└── src/
    ├── entity_annotations.dart      # Entity 层注解（@FoxyBriefEntity / @FoxyFullEntity / ...）
    ├── repository_annotations.dart  # 仓库层注解（@FoxyRepository / @FoxyFilter）
    ├── semantic_annotations.dart    # 语义层注解（@FoxyFieldMeaning）
    └── view_model_annotations.dart  # ViewModel 层注解（@FoxyDetailViewModel / @FoxyLinkedDetailViewModel / @FoxyLinkedListViewModel / @FoxyListViewModel）

packages/foxy_generator/
├── build.yaml                         # 6 个 Builder 声明（auto_apply: dependents）
└── lib/
    ├── builder.dart                   # build_runner Builder 入口（4 个 SharedPartBuilder + 1 个 LibraryBuilder + 1 个自定义 Builder）
    └── src/
        ├── catalog/                   # 跨文件聚合目录（feature_catalog_generator / route_registry_generator）
        ├── entity/                    # Entity（reader / validator / model / emitter / generator）
        ├── repository/                # Repository & Filter（reader / model / emitter / generator）
        ├── semantics/                 # 字段语义聚合（generator、reader、model、emitter）
        ├── shared/                    # convention / dart_literal / entity_resolver / naming / source_shape / log_activity_hook
        └── view_model/                # Form / List / Detail / LinkedList / LinkedDetail 生成器
```

## 核心架构

### 六组 Builder，一条流水线

`builder.dart` 注册 6 组 Builder，由 `build.yaml` 限定输入范围。4 组 `SharedPartBuilder` 先在构建缓存中写入 `.g.part` 片段，再由 `combining_builder` 合并到源文件旁的 `.g.dart`。路由用 `LibraryBuilder` 直接生成独立的 `.routes.g.dart` 库；字段语义用自定义 `Builder` 按业务域直接写出 9 个 `.g.dart` part 文件。

| Builder | 生成器（按名排序） | 输入范围 | 输出 |
| --- | --- | --- | --- |
| `foxy_entity` | `FoxyEntityGenerator` | `lib/**_entity.dart` | `*.g.dart`（Brief 类、复合 Key 类和 Full mixin） |
| `foxy_feature_catalog` | `FoxyFeatureCatalogGenerator` | `lib/app/catalog/foxy_feature_catalog.dart` | `foxy_feature_catalog.g.dart`（模块主表、筛选框、详情子 Tab 与可编辑 locale 表目录） |
| `foxy_repository` | `FoxyRepositoryFilterGenerator`, `FoxyRepositoryGenerator` | `lib/**_repository.dart` | `*.g.dart`（Filter 类 + Repository mixin） |
| `foxy_routes` | `FoxyRouteRegistryGenerator` | `lib/app/router/route_resolver.dart` | `route_resolver.routes.g.dart`（独立库，`RouteRegistry` 表/主键 → 路由注册表） |
| `foxy_semantics` | `FoxySemanticsBuilder` | `lib/feature/game_data/semantics/game_data_field_semantics.dart` | `game_data_field_semantics.<domain>.g.dart` ×9（按业务域拆分的字段语义 part，由宿主 `GameDataFieldSemantics.values` 合并） |
| `foxy_view_model` | `FoxyDetailViewModelGenerator`, `FoxyLinkedDetailViewModelGenerator`, `FoxyLinkedListViewModelGenerator`, `FoxyListViewModelGenerator` | `lib/**_view_model.dart` | `*.g.dart`（ViewModel mixin） |

要点:

- 同一个 `SharedPartBuilder` 中的生成器按类名排序写入同一 part，遵守 Dart 顶层成员的排序约定（`FoxyDetail...` < `FoxyLinkedDetail...` < `FoxyLinkedList...` < `FoxyList...`）。
- **Repository 生成器拆两个**:`FoxyRepositoryFilterGenerator` 生成公开 `Filter` 类(顶层,在前),`FoxyRepositoryGenerator` 生成私有 mixin(在后)——同样是「Sort Members」约定。
- 4 组 `SharedPartBuilder` 均设置 `writeDescriptions: false`，省略各生成器的说明。路由库保留 `FoxyRouteRegistryGenerator` 说明，通过 `import` 引用；字段语义由 `FoxySemanticsBuilder` 直接写出并格式化。

### 注解 → 生成器 → part 的完整数据流

以 `CurrencyTypeRepository` 为例:

```
手写 feature/game_data/item/repository/currency_type_repository.dart:
  @FoxyRepository(listQuery: true)
  @FoxyFilter.integer('id')
  @FoxyFilter.text('name', column: 'it.name')
  class CurrencyTypeRepository with RepositoryMixin, _CurrencyTypeRepositoryMixin {...}
                │
                │  FoxyRepositoryGenerator.generateForAnnotatedElement()
                ▼
        RepositoryReader.read() ──▶ RepositoryGenerationModel
                │
                ▼
        RepositoryEmitter.emit() ──▶ "mixin _CurrencyTypeRepositoryMixin on RepositoryMixin {...}"
                │
                ▼
        feature/game_data/item/repository/currency_type_repository.g.dart (part of 父库)
                │
                ▼
        编译进手写类（with 列表里的 mixin）
```

生成产物见 [generators.md](generators.md)。

### 为什么用「mixin」而不是「extends」

参与生成的 Entity、Repository 和 ViewModel 通过 `with` 混入生成的 `_XxxMixin`。

- 手写类可 `@override` 生成方法(如 `CurrencyTypeRepository` 覆写 `countCurrencyTypes`),mixin 的覆写语义是天然的「显式覆盖」钩子;
- Repository part 包含 mixin 和按需生成的公开 Filter 类,表名由 mixin 的 `_table` getter 提供;`on` 子句(`on RepositoryMixin`)保证生成代码能调用基座成员;
- Entity 的 `Full mixin` 同理,手写 `class XxxEntity with _XxxEntityMixin` 通过 mixin 拿到 `fromJson`/`copyWith`/`==`/`hashCode`/`toString`。

## 设计原则

1. **单一事实来源(Single Source of Truth)**
   - 物理列名只在 `@FoxyFullField('列名')` 声明一次;Repository/Filter/List 的列名要么从 Entity 推断,要么显式声明,绝不重复手写;
   - 物理表名只在 Entity 的 `@FoxyFullEntity(table:)`(或类名推导)声明一次;Repository 生成 mixin 提供实例 getter `_table`,手写代码与生成代码都引用它,手写 `static const _table` 会被构建期拒绝;
   - 筛选字段只在 Repository 的 `@FoxyFilter` 声明;List ViewModel 的筛选控制器由生成器从 `@FoxyFilter` 读取(不在 List 注解里重复);
   - Entity 的 key 字段是唯一 key 来源,Repository/Form/List 都从它推断 key 类型与名字。

2. **约定优于配置(Convention over Configuration)**
   - 类名与文件名按 snake_case 对应，`XxxEntity` 对应 `XxxRepository`、`XxxFilter` 和 `BriefXxxEntity`。`copyXxx` 和 `destroyXxx` 使用原名，`getBrief` 和 `count` 使用 `pluralize` 生成的复数名，如 `getBriefGemProperties`、`countGemProperties`。
   - 位置约定:每个业务域的生成文件位于 `lib/feature/game_data/<domain>/<层>/<snake_case>.dart`(如 `entity/`、`repository/`、`view_model/`),生成器校验类名与文件名一致，并按文件名在 `lib/` 下唯一解析;
   - `part`、mixin 和 `fromJson` 委托遵循[命名与结构约定](../../CONVENTIONS.md#2-命名与结构)。
   - **推导链(annotation slimming)**:注解参数凡是能从类名/类型推导的都可以省略,推导规则集中在 `convention.dart`(表名 = `snake_case(类名去 Entity)`,仓库实体 = 类名互推,VM 实体/仓库 = 最长后缀剥离),由 `entity_resolver.dart` 把推导出的类名解析成真实 `ClassElement`;显式声明永远优先且与推导不一致时构建期报错。**不推导的边界**:表名偏离约定(DBC `foxy.` 前缀、复数表名)显式写 `table:`;`@FoxyBriefEntity` 是「表格行展示模型」声明,消费方含手写代码,必须显式;`listQuery`、`linkKey`、`autoIncrementKey` 和 `autoIncrementScope` 由仓库显式声明。

3. **失败要早、信息要准**
   - 校验分两层:`Reader` 里做「结构校验」(注解用法、命名、文件位置、`part` 声明、mixin 混入与顺序、`factory fromJson` 委托、`_table` 是否手写残留),`EntityValidator` 做「模型校验」(表名非空、列名唯一、Brief 覆盖 key 等);
   - 结构校验基于 analyzer **语法级 AST**(`source_shape.dart` 的 `parseString` 助手),不依赖源码文本格式,与 `.g.dart` 是否已生成无关;跨文件「注解存在性」探测也通过 AST 检查实际类注解,不会把注释或字符串中的注解名当成声明;
   - 生成器无法推导 JOIN 时，**强制覆写**受影响的仓库查询。筛选列和展示列各自需要覆写的方法见[覆写模式](usage.md#覆写模式)。
   - Reader/Validator 通过 `InvalidGenerationSourceError` 报告错误并附修复提示(英文),`build_runner` 会把错误钉到出错元素;运行期异常同理保持英文,用户文案统一经 `FoxyExceptions.describe` 映射;
   - 生成代码的「运行时不变式」也尽量前移:例如 store 前校验主键 > 0、update 未命中 0 行抛 `RecordNotFoundException`,把数据库静默失败变成显式业务异常。

4. **生成代码贴近手写风格**
   - 成员顺序遵循 Dart「Sort Members」规则(字段按序 → 构造 → hashCode → == → toString 等),生成文件与手写文件混排不违和;
   - 表名/列名统一写成 `'`反引号列名`'`,避免 MySQL 保留字(`index`、`rank`)逐个登记;
   - `dart_literal.dart` 统一处理常量 → 字面量(含 double 补 `.0`、字符串转义 `$`)。

5. **生成器之间无直接依赖,通过命名约定握手**
   - Repository 生成器不 import Entity 生成器:它只依赖 Entity 的**注解与模型**(`@FoxyFullField` 的列名、key 标记),以及手写 Repository 的 with 列表里 `DbcLocaleRepositoryMixin` 出现与否;
   - List/Form 生成器也不 import Repository 生成器:它们直接读 Repository 的 `@FoxyFilter` / Entity 的 `@FoxyFullField`,靠命名约定(方法名、Filter 类名)与 Repository 生成器握手;
   - 所以**新增一个生成器时,只要遵守同样的「读注解 + 命名约定」约定,就能独立加入**,见 [extending.md](extending.md)。

## 关键约定与基础设施

生成代码依赖的手写基础设施:

- `RepositoryMixin`(`foxy_core`, `src/database/repository_mixin.dart`):提供 `laconic` 访问、`localeEnabled`、`kPageSize`、`nextMaxPlusOne`、`prepareWriteJson` 等;
- `FieldControllerMixin`(`foxy`, `lib/shared/form/field_controller.dart`):提供 `registerController` / `disposeControllers`,生成代码在 `on FieldControllerMixin` 下可直接声明 controller;
- `QueryVersionMixin`(`foxy`, `lib/shared/form/query_version_mixin.dart`):List ViewModel 的分页浏览基线(`queryVersion` / `markQueryVersion` / `normalizePageAfterDelete`);
- `DbcLocaleRepositoryMixin`(`foxy_core`, `src/database/dbc_locale_repository_mixin.dart`):DBC 宽表本地化字段的加载/保存,Repository 生成器检测到它出现时生成 `get*Locales` / `update*Locales` 委托;
- `FoxyException` 家族(`foxy_core`, `src/exception/foxy_exceptions.dart`):生成代码抛的业务异常(`RecordNotFoundException` / `DuplicateKeyException` / `InvalidPrimaryKeyException` / `BusyException` / `LinkNotLoadedException` / `IdExhaustedException`);
- `MysqlErrorUtil.isDuplicateEntry`(`foxy_core`, `src/database/mysql_error_util.dart`):把 MySQL duplicate entry 翻译成 `DuplicateKeyException`。

## 生成与验证

业务模块按[模块开发清单](../module-workflow.md#6-一次生成统一验收)统一生成和验收。修改注解定义或生成器时，另按[扩展指南](extending.md)补充测试。
