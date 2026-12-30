# 扩展生成器:修改与新增

本文面向**维护生成器本身的开发者**。改生成器 = 改「生成代码的契约」,影响面是所有已生成/将生成的模块,所以每一步都有对应的验证手段。

## 1. 修改现有生成器的标准流程

以「给 List ViewModel 增加一个功能」为例:

1. **只改一处模型**:在 `list_model.dart` 的 `ListGenerationModel` 加字段(如 `bool enableXxx`),Reader 负责填,Emitter 负责用。模型是所有层共享的契约。
2. **Reader 读注解 / 源码**:在 `list_reader.dart` 里从注解或源码文本提取新信息,填进模型。
3. **Emitter 产出代码**:在 `list_emitter.dart` 用 `StringBuffer` 拼新方法/字段,保持「Sort Members」成员顺序。
4. **校验**:如果新能力有前提条件,在 Reader 里 `_fail`(带修复文案);模型级不变量放 `EntityValidator`(目前只有 Entity 层有独立 validator)。
5. **回归**:跑 `dart run build_runner build` 全量重生成,再 `flutter test`。

### 需要同步维护的地方

| 改了 | 必须同步 |
| --- | --- |
| 注解类(字段/签名) | 所有使用该注解的手写文件(生成器会以校验/报错方式提示) |
| 生成代码形状(方法名/签名) | 手写端 `@override` 生成方法的类(如覆写 `countCurrencyTypes`)——签名不匹配由编译器报错 |
| 生成代码引用的基础设施 | `FieldControllerMixin` / `QueryVersionMixin` / `RepositoryMixin` 等基座 |
| 生成代码抛的异常 | `FoxyException` 家族 + `FoxyExceptions.describe` 映射 |
| 生成代码用的常量 | `kPageSize` 等 |

## 2. 新增一个生成器

以「新增 `@FoxyCalendarViewModel`」为例,四步:

### a. 注解类(如 `view_model_annotations.dart` 或新建文件)

```dart
@Target({TargetKind.classType})
class FoxyCalendarViewModel {
  final Type entity;
  final Type repository;
  const FoxyCalendarViewModel({required this.entity, required this.repository});
}
```

### b. 四层文件(`src/calendar_*.dart`)

```dart
// calendar_model.dart
final class CalendarGenerationModel {
  final String className;   // ...
  const CalendarGenerationModel({...});
}

// calendar_reader.dart
final class CalendarReader {
  const CalendarReader();
  Future<CalendarGenerationModel> read(
    Element element, ConstantReader annotation, BuildStep buildStep) async {
    // 1. 结构校验(类名/文件位置/part/mixin 顺序)  —— 可复制 ListReader 的模式
    // 2. 读注解(entity/repository)               —— 用 TypeChecker + ConstantReader
    // 3. 复用 FormReader 拿 controller 样板       —— 若字段类型推断同构
    // 4. 填模型
  }
}

// calendar_emitter.dart
final class CalendarEmitter {
  const CalendarEmitter();
  String emit(CalendarGenerationModel model) {
    // StringBuffer 拼 mixin;成员按「Sort Members」
  }
}

// calendar_generator.dart
final class FoxyCalendarViewModelGenerator
    extends GeneratorForAnnotation<FoxyCalendarViewModel> {
  final CalendarReader reader;
  final CalendarEmitter emitter;
  const FoxyCalendarViewModelGenerator({
    this.reader = const CalendarReader(),
    this.emitter = const CalendarEmitter(),
  }) : super(inPackage: 'foxy_annotation');
  @override
  TypeChecker get typeChecker => const TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#'
    'FoxyCalendarViewModel',
  );
  @override
  Future<String> generateForAnnotatedElement(
    Element element, ConstantReader annotation, BuildStep buildStep) async {
    final model = await reader.read(element, annotation, buildStep);
    return emitter.emit(model);
  }
}
```

### c. 注册进 Builder(`builder.dart` + `build.yaml`)

```dart
Builder foxyViewModelBuilder(BuilderOptions options) {
  return SharedPartBuilder(
    [
      const FoxyCalendarViewModelGenerator(),  // 按类名排序插入
      const FoxyDetailViewModelGenerator(),
      const FoxyLinkedDetailViewModelGenerator(),
      // ...
    ],
    'foxy_view_model',
    writeDescriptions: false,
  );
}
```

`build.yaml` 不用改(复用 `foxy_view_model` 的 `generate_for` 范围);若新生成器输出不同后缀或不同输入范围,才需新增 Builder 条目。

### d. 测试与契约测试

- 生成器单测验证注解到输出的映射、类型契约和非法声明诊断；断言应能指出具体会漏掉的回归，避免罗列固定 signal、token 或通用方法声明。
- 保存、主键状态、异步竞态等行为使用真实生成产物测试(见 `packages/foxy/test/contract/codegen/`)，同一行为不再另写一套复述实现的字符串断言。
- 合并重复的场景准备，保留能区分不同故障的断言。测试数量和覆盖率用于辅助检查，不作为增加用例的目标。

## 3. 复用模式(重要)

现有代码里最值得复用的两处:

- **`FormReader` 是 controller 样板的事实来源**:Linked List / Linked Detail 都 `const FormReader().read(...)` 再叠加自己的语义。新增「字段表单类」生成器时,应复用 FormReader 而不是复制粘贴。
- **`readFilterField` 是 Filter 字段的事实来源**:Filter 生成器与 Repository 生成器共用同一个函数,保证字段定义一致。新增消费 Filter 的生成器(List 已经这么做了)时,应从 `@FoxyFilter` 注解读,而不是自己解析。

新增生成器的三条纪律:

1. 扩展同一源文件的 part 时，将生成器加入对应的 `SharedPartBuilder` 并遵守「Sort Members」排序。需要独立库时，参考路由的 `LibraryBuilder` 和 `import` 用法。
2. 生成代码依赖的手写基座(mixin/异常/工具)必须已存在或同步补齐;
3. 生成器之间**不直接 import 对方**,只通过注解 + 命名约定握手(见 README 设计原则 5)。

## 4. 调试技巧

### 生成代码在哪、怎么看

- `SharedPartBuilder` 的中间片段 `*.g.part` 写入构建缓存（`build_to: cache`）。`combining_builder` 合并后，将 `*.g.dart` 写到手写源文件旁。检查最终输出可直接读 `repository/currency_type_repository.g.dart` 等文件。
- 路由使用 `LibraryBuilder`（`build_to: source`），直接查看 `lib/app/router/route_resolver.routes.g.dart`。文件包含生成器说明和独立的 `import`。
- `build` 现在默认删除冲突产物(build_runner 2.16 起 `--delete-conflicting-outputs` 已移除,传入会被忽略);排查「改了注解但生成没变」时先 `dart run build_runner clean` 清缓存再 build。

### 常见「生成没生效」排查

| 现象 | 原因与对策 |
| --- | --- |
| 改了注解,`flutter analyze` 不报 | 没重跑 `dart run build_runner build` |
| 改了生成器代码,产物不变 | `build_runner` 缓存;`dart run build_runner clean` 后重新 build |
| 生成文件报「找不到符号」 | 手写端缺少对应 `part` / 没混入 mixin / 基座没 import(见 `field_controller.dart` 顶部注释的 import 作用域说明) |
| 生成文件与手写文件互相冲突 | `build` 默认删除冲突产物(build_runner 2.16 起该参数已移除) |

### 调试错误信息

所有 `_fail` 都抛 `InvalidGenerationSourceError(message, element, todo)`,`build_runner` 输出会把错误钉到出错元素并附修复文案。若想定位具体生成器的报错路径,在 reader 里临时加 `print` 或断点(生成器运行在 `build_runner` 进程里)。

## 5. 测试与回归

- 在 `packages/foxy` 跑 `flutter test`(含游戏数据对照与生成代码行为,`integration` 标签默认跳过);在 `packages/foxy_generator` 跑 `dart test -j 1`。
- 关键回归点如下。以 `test/` 开头的路径均相对于 `packages/foxy/`。
  - `packages/foxy_game/test/definition/`(游戏定义与 AzerothCore 3.3.5 的一致性,在该包运行 `dart test`);
  - `test/contract/game_data/`（实体、仓储和 DBC 表映射对游戏定义的使用）
  - `test/contract/database_editing/`（模拟驱动或内存仓库上的编辑行为，覆盖身份保持与异常翻译）
  - `test/contract/codegen/`（真实生成代码的实体值语义、主键冲突后状态同步和复制返回值）
  - `test/integration/`（真实 MySQL 集成测试，需专用实例，见[仓库测试说明](../../README.md#测试)）
  - `packages/foxy_generator/test/`(生成器单测,注解声明 ↔ 生成代码一致性);
  - 直接调用生成方法的手写覆写(`@override`)是否仍编译。
- `build_test` 验证注解到产物的映射;smoke 测试只检查语法,不代替类型检查。改动后还需全量重生成、分析应用并运行对应行为测试。

## 6. 已知边界与历史取舍

以下取舍是刻意的,扩展前先确认你是否要打破:

1. **共享 part 使用父库的 import**:part 文件是 `part of 父库`,生成代码里的 `FoxyException` / `FoxyExceptions.describe` / `RecordNotFoundException` 靠父文件(混入 `FieldControllerMixin` 的类)的 import 作用域解析(见 `field_controller.dart` 顶部注释)。新增生成代码引用的符号时,确保它在父文件 import 链上,或在基座里 `export`。
2. **`enums` / `flags` / `groups` / `exclude` 互斥**:一个字段只能属于一个例外集合(FormReader 校验)。这是刻意约束,防止同一个字段被两种控制器语义解释;可空文本由实体 `String?` 类型自动推断,没有 `nullable:` 参数。
3. **`@FoxyLinkedListViewModel` 只支持单关联键**:复合关联键(如 `player_create_info` 按 `(race, class)`)保持手写。扩展成支持复合键需要动 Reader(linkKey 读取)+ Emitter(`_linkParams` / `_linkWheres`)+ 命名约定,收益是消掉一批手写文件,代价是生成复杂度上升——按需取舍。
4. **`@FoxyListViewModel` 依赖仓库显式开启 `listQuery`**。列表控制器支持 `@FoxyFilter.text` 和 `@FoxyFilter.integer`。增加筛选类型时需同步检查 `ListReader._readFilterFields`、`ListEmitter` 和仓库的 `_applyFilter`。
5. **Repository 不得手写 `_table`**:表名单一来源在 Entity 注解,生成 mixin 提供实例 getter `_table`;手写类再声明同名成员会被构建期拒绝(`Remove the _table member`)。表名只从 `@FoxyFullEntity.table`(或类名推导)来。
6. **Entity 的 `fromJson` factory 必须是指定委托形式**:由 AST 校验,`=> _XxxEntityMixin.fromJson(json)` 或等价块体 `{ return _XxxEntityMixin.fromJson(json); }` 之外的形式(如加中间转换)会报错。
7. **结构校验基于语法级 AST**(`source_shape.dart` 的 `parseString` 助手):mixin 混入与顺序、part 声明、成员声明、factory 委托都是 AST 检查,对格式不敏感(跨行、引号、块体均可),与 `.g.dart` 是否已生成无关。跨文件「注解存在性」探测也通过 AST 检查实际类注解,不会把注释或字符串中的注解名当成声明。

## 7. 扩展路线图(按收益排序)

| 扩展 | 收益 | 成本 |
| --- | --- | --- |
| 支持 decimal / boolean 列表筛选 | 更多列表页筛选项 | 改 ListReader + ListEmitter + 命名约定 |
| 支持复合 linkKey 的 Linked List | 消掉 player_create_info 系列手写 | Reader/Emitter/命名约定 三处联动 |
| 生成代码文档化输出(如 JSON schema) | 非 Dart 消费方 | 低(新 emitter) |
