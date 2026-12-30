# 使用指南:如何用生成器开发一个模块

新增模块的流程见[模块开发清单](../module-workflow.md)。本文供业务开发者按需查阅注解和覆写方式。示例省略了导入、`part` 声明和部分业务字段与方法。

## 注解速查

**推导链**:标灰的参数都可以省略——省略时由生成器从类名/类型推导(见「推导规则」表);显式声明永远优先,且与推导不一致时构建期报错。

| 注解 | 标注位置 | 作用 |
| --- | --- | --- |
| `@FoxyBriefEntity()` | Entity class | 声明「表格行展示模型」(`BriefXxxEntity`),list page 表格 / picker 选择列表 / 子表 tab 表格共用。**必须显式声明,不推导**——消费方含生成器看不见的手写代码 |
| `@FoxyBriefField` | Entity class / 字段 | class 上:声明 Brief 投影字段(带类型与默认值);字段上:无参形式标记该物理字段进 Brief |
| `@FoxyFullEntity(~~table~~)` | Entity class | 声明全量实体;`table:` 省略时推导为 `snake_case(类名去 Entity)`(`CreatureLootTemplateEntity` → `creature_loot_template`)。DBC 表(`foxy.dbc_*`)、复数表名(`conditions`)、拼写差异表(`trainer_spell`)显式声明 |
| `@FoxyFullField(name, key)` | Entity 字段 | 声明物理列名;`key: true` 标记主键(列名推导为阶段 2) |
| `@FoxyFieldMeaning` | Entity 字段 | 声明枚举 `.enumValues`、逗号分隔的枚举编号列表 `.enumList`、位标志 `.flags`、整数特殊值 `.number`、引用 `.reference` 或条件分支 `.conditional`。标签、描述和选项值均为 `FoxyMessage`（如 `FoxyConstMessages.metadata…` 常量，文件从 `package:foxy_i18n/message.dart` 导入）。`FoxySemanticsGenerator` 将语义汇总给引用图、活动日志和博学者。表单枚举、位标志、实体引用与动态条件列均须声明 |
| `@FoxyRepository(~~entity~~, listQuery, linkKey)` | Repository class | `entity:` 省略时由类名推导。`listQuery: true` 开启主表列表查询，与子表的 `linkKey` 互斥 |
| `@FoxyRepository.picker()` | 只读选择器仓库 | 无参，按仓库名推导实体。只生成表名和筛选器，手写分页和计数 |
| `@FoxyFilter` | Repository class | 声明列表筛选字段(单事实来源) |
| `@FoxyListViewModel(~~entity, repository~~)` | List ViewModel | entity/repository 都从类名推导(`XxxListViewModel` → `XxxEntity` / `XxxRepository`) |
| `@FoxyDetailViewModel(~~entity, repository~~, enums/flags/groups/exclude, skeleton)` | Detail ViewModel | 默认推导实体和同名可写仓库。`skeleton: false` 关闭行为骨架。禁止显式绑定只读选择器仓库 |
| `@FoxyLinkedListViewModel(~~entity, repository~~, ...)` | 子表列表 ViewModel | entity/repository 推导;生成关联键子集列表 + 行编辑骨架 |
| `@FoxyLinkedDetailViewModel(~~entity, repository~~, ...)` | 一对一子表 ViewModel | entity/repository 推导;生成 get-or-create 单行编辑器骨架 |

### 推导规则

| 事实 | 约定(默认) | 配置(例外) |
| --- | --- | --- |
| 表名 | `snake_case(类名去 Entity)` | `@FoxyFullEntity(table: 'xxx')` |
| 仓库绑定的实体 | 类名去 `Repository` + `Entity` | `@FoxyRepository(entity: XxxEntity)` |
| VM 绑定的实体/仓库 | 类名去 VM 后缀 + `Entity`/`Repository` | `entity:` / `repository:` |
| 表单行为骨架 | 同名仓库声明普通 `@FoxyRepository` 才自动启用 | `skeleton: false` |
| 可空文本转换 | `String?` 类型即声明 | —(无需任何声明) |
| enum fallback | 实体构造器同名参数默认值 | `enums: {'type': 0}`(Map 显式) |

## 5 种模块形态

```
主表 List（列表页）
  └─ Detail（详情页，表单 + 多 Tab）
        ├─ Linked List Tab（子表行编辑，如生物的掉落）
        └─ Linked Detail Tab（一对一子表表单，如模板补充）
子表 Repository（linkKey 限定父记录范围，可另有全局列表入口）
```

### 形态 1:主表 List + Detail(生物、物品、任务……)

以 `CreatureTemplate` 为例，以下 4 个文件声明实体、仓库和 ViewModel。

**`entity/creature_template_entity.dart`**
```dart
@FoxyBriefEntity()
@FoxyFullEntity()              // table 推导为 'creature_template'
class CreatureTemplateEntity with _CreatureTemplateEntityMixin {
  @FoxyBriefField()                // 字段级：进 Brief 列表行
  @FoxyFullField('entry', key: true)  // 物理列名 + 主键
  final int entry;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFullField('minlevel')
  final int minLevel;

  // ... 其余字段
  const CreatureTemplateEntity({
    this.entry = 0,
    this.name = '',
    this.minLevel = 1,
    // ...
  });

  factory CreatureTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateEntityMixin.fromJson(json);
}
```

**`repository/creature_template_repository.dart`**
```dart
@FoxyRepository(listQuery: true)
@FoxyFilter.integer('entry')
@FoxyFilter.text('name')
class CreatureTemplateRepository
    with RepositoryMixin, _CreatureTemplateRepositoryMixin {}
```

> 表名不用手写:单一来源在 Entity 注解(或类名推导),生成 mixin 提供实例 getter `_table`,手写代码按裸名引用即可。

**`view_model/creature_template_list_view_model.dart`**
```dart
@FoxyListViewModel()          // entity/repository 都从类名推导
class CreatureTemplateListViewModel
    with FieldControllerMixin, QueryVersionMixin, _CreatureTemplateListViewModelMixin {}
```

**`view_model/creature_template_detail_view_model.dart`**
```dart
@FoxyDetailViewModel(
  enums: {'type', 'family'},              // Set：fallback 从构造器默认值推导
  flags: {'unitFlags', 'typeFlags'},        // 例外：FlagFieldController
  // repository 省略：同名仓库存在，行为骨架自动启用
)
class CreatureTemplateDetailViewModel
    with FieldControllerMixin, _CreatureTemplateDetailViewModelMixin {
  // 覆写点：加载实体后的语义钩子、提交后的活动日志
}
```

#### 列表页声明

在 [creature_template_list_page.dart](../../packages/foxy/lib/feature/game_data/creature/page/creature_template/creature_template_list_page.dart) 顶层声明一个常量。

```dart
const _module = FoxyListModule(
  menu: RouterMenu.creatureTemplate,
  entity: CreatureTemplateEntity,
  filters: (
    entry: FoxyConstMessages.filtersCreatureTemplateEntry,
    name: FoxyConstMessages.filtersCreatureTemplateName,
  ),
);
```

列表标题用 `_module.menu.listTitle(context.t)`，跳转时传 `parentMenu: _module.menu`。筛选框的 `placeholder` 按顺序使用 `context.t.resolve(_module.filters.entry)` 和 `context.t.resolve(_module.filters.name)`。功能目录按具名记录的声明顺序读取文案，各值应为 `FoxyConstMessages.filters…` 常量（定义在 `filters.yaml`）；`standard_input_placeholder` 检查声明与页面引用顺序。详情页按同名前缀配对，`CreatureTemplateListPage` 对应 `CreatureTemplateDetailPage`。

### 形态 2:子表 Repository(linkKey)

一对多子表的复合主键包含父级关联键。通过 `linkKey` 声明后，生成器会按关联键查询子集合。

```dart
@FoxyRepository(linkKey: ['entry'], retryOnDuplicate: false)
@FoxyFilter.integer('entry')
@FoxyFilter.text('name')
class CreatureLootTemplateRepository
    with RepositoryMixin, _CreatureLootTemplateRepositoryMixin {}
```

生成方法形态(单关联键):

```dart
Future<List<BriefCreatureLootTemplateEntity>> getBriefCreatureLootTemplates(
  int entry, {int page = 1})            // 关联键是第一个位置参数
Future<int> countCreatureLootTemplates(int entry)
Future<CreatureLootTemplateEntity> createCreatureLootTemplate(int entry)
```

生成的 `create*` 预填关联键，其他主键列默认按同一关联范围内的最大值加一。编号规则不适用时覆写该方法，参见 [CreatureLootTemplateRepository](../../packages/foxy/lib/feature/game_data/loot/repository/creature_loot_template_repository.dart)。

### 形态 3:Linked List Tab(子表行编辑)

```dart
@FoxyLinkedListViewModel(flags: {'lootMode'})
class CreatureLootTemplateLinkedListViewModel
    with FieldControllerMixin, _CreatureLootTemplateLinkedListViewModelMixin {}
```

生成全套:关联键信号、分页、竞态 token、`copy/create/destroy/edit/persist/setLinkKey/_refresh`。

### 形态 4:Linked Detail Tab(一对一子表表单)

```dart
@FoxyLinkedDetailViewModel(enums: {'visibilityDistanceType'})
class CreatureTemplateAddonLinkedDetailViewModel
    with FieldControllerMixin, _CreatureTemplateAddonLinkedDetailViewModelMixin {}
```

实体的唯一主键由父记录预填，表单须保留可编辑的主键输入框。修改它会改变子记录的归属，不会修改父记录的主键。保存后仍按当前父记录刷新。仓储必须显式标记关联键，例如 `@FoxyRepository(linkKey: ['entry'])`。生成器保留单行读写方法，重复新增时抛出 `DuplicateKeyException`。关联键不能同时声明为 `autoIncrementKey`。没有记录时，`_refresh` 调用手写的 `create*` 预建默认行。

### 形态 5 多字段关联的子表

选择列表实现时看 `linkKey`。只有一个整数关联字段时，即使子表主键有多列，也可以使用形态 3。出生物品按种族和职业关联，[仓库](../../packages/foxy/lib/feature/game_data/world/repository/player_create_info_item_repository.dart)用 `linkKey: ['race', 'class_']` 生成多参数查询。[ViewModel](../../packages/foxy/lib/feature/game_data/world/view_model/player_create_info_item_linked_list_view_model.dart) 用 `@FoxyDetailViewModel(skeleton: false)` 生成表单控制器，手写关联、分页和行编辑逻辑。

## 字段类型 → 控制器 推断规则

| Entity 字段类型 | 生成控制器 | 备注 |
| --- | --- | --- |
| `int` | `IntFieldController` | |
| `double` | `DoubleFieldController` | |
| `String` | `StringFieldController` | |
| `bool` | `EnumFieldController<int>(fallback: 0)` | `collect() == 1` 转换;toJson 时 `1/0` |
| `String?` | `StringFieldController` | 未改动时保留原有 `NULL` 或空串，清空已有文本后写入 `NULL` |
| 例外:int | `EnumFieldController<int>(fallback: ...)` | `enums: {'字段'}`(Set,fallback 取构造器默认值)或 `enums: {'字段': fallback}`(Map 显式覆盖) |
| 例外:String | `EnumFieldController<String>(fallback: ...)` | 同上 |
| 例外:int(位标志) | `FlagFieldController` | 加 `flags: {...}` |
| 例外:int(动态组) | `IntFieldControllerGroup` | 加 `groups: {...}` |
| 不进表单 | — | 加 `exclude: {...}` |

约束(构建期校验,拼错即报错):

- `bool` 没有专用 controller,一律走 `EnumFieldController<int>`(见 `pickpocketing_loot_template_linked_list_view_model.dart` 的既有做法);
- `enums` fallback 类型必须与字段类型一致(int/String);Set 形态推导失败(构造器默认值不是 int/String 常量)时改用 Map 显式;
- `groups` 只支持 `int`;`flags` 只支持 `int`;
- 一个字段只能属于一个例外集合(enums/flags/groups/exclude 互斥)。

### 枚举字段与动态编辑器

`EnumFieldController<T>` 配合 `FoxyEnumPicker<T>` 使用。这里的 Enum 表示有限候选值,支持 `int` / `String`,不要求 Dart `enum` 类型。控制器通过 `ValueNotifier<T?>` 保存单个值:`null` 表示未选择,仅在 `collect()` 时返回 fallback,不会把 fallback 写入选择状态。`init(value)` 设置实际值;相同值不重复通知,`0` 和空字符串仍是有效值。

`FoxyEnumPicker` 的 `options` 为值到显示名称的映射,`title` 必填,`placeholder` 为字符串。对话框内单击只修改草稿,确认或双击才写回控制器;取消、Esc 和点击遮罩保留原值。未选择时显示占位文字;不在 `options` 中的已有值显示原值,不会自动替换为 fallback。

动态整数列由 `IntFieldControllerGroup` 管理,枚举模式的对应关系如下:

| 层次 | 命名与用法 |
| --- | --- |
| 字段定义 | `IntegerEnumFieldSpec<R>(label, options: options)` |
| 编辑模式 | `IntegerFieldEditor.enumValue` |
| 分组内控制器 | `group.enumController` |
| 页面控件 | `FoxyEnumPicker<int>(controller: group.enumController, options: spec.options, title: spec.label)` |

按字段定义调用 `group.configure(spec.editor)` 切换编辑模式,由分组同步数字、枚举和位标志控制器。具体页面可参考 `condition_view.dart`、`game_object_template_view.dart` 和 `smart_script_view.dart`。

## 覆写模式

生成代码是 mixin,手写类可以:

- **`@override` 生成方法**:如 `CurrencyTypeRepository` 覆写 `countCurrencyTypes`(加物品 join),`getBriefCurrencyTypes`(选中文名);生成器不阻止,编译器保证签名一致;
- **覆写钩子和行为**:
  - `Repository._beforeStore` / `_beforeUpdate` / `_beforeDestroy`(写前校验或补充字段);
  - `Form._afterApplyCandidate`(加载实体后的联动,如编辑规格刷新);
  - `Form._logActivity` / `List._logActivity`(已有默认 EventBus 活动日志实现,可定制 entityName);
  - `List._refresh` 内部整体可覆写(不常见);
- 涉及 **JOIN 查询**时，若主表列表使用带表别名的筛选列（如 `@FoxyFilter.text('name', column: 'it.name')`），手写 `count<复数名>` 和 `getBrief<复数名>`。按 `linkKey` 计数的子表无需为此覆写 `count<复数名>`。仅用类级 `@FoxyBriefField.*` 添加展示别名时，查询层只要求覆写 `getBrief<复数名>`。表名仍引用生成的 `_table`。
- **给 Repository 混入 `DbcLocaleRepositoryMixin` 并声明 `dbcLocaleTableName`**:生成器检测到后生成 `get*Locales` / `update*Locales` 委托;
- **保持手写方法不进生成范围**:Repository 里没被 `@FoxyRepository` 覆盖的私有方法照常可用(如 `CurrencyTypeRepository._applyLocaleFilter` / `_getNextId`)。

### 主键写入结果

对于复合主键，只有可以重新分配的序号才声明 `autoIncrementKey`。例如路径点的 `point` 可以在同一路径内重分配。物品 ID、任务 ID、固定槽位等由用户指定的值，冲突时应抛出 `DuplicateKeyException`。

单整数主键和声明了序号的复合主键，`storeXxx` 返回实际写入的主键，重复键重试后可能与原值不同。生成的 `copyXxx` 直接返回这个结果。手写保存逻辑也要用它更新 `persistedKey` 和实体。主键变化时调用 `applyStoredKey` 同步表单。

`FoxyDetailFormScope` 调用 `saveWithSnapshot` 记录提交时的字段值。保存成功后，以实际写入的值作为基准。请求期间继续输入的内容仍算未保存，保存失败时沿用原基准。

## 常见错误与修复

下表列出典型诊断或其中的关键片段，`Xxx` 代表具体类名中的业务名称。生成器也会通过 `InvalidGenerationSourceError.todo` 提供修复建议，排查时可按诊断正文搜索。

| 错误 | 原因 | 修复 |
| --- | --- | --- |
| `XxxEntity must apply the conventional Mixin _XxxEntityMixin.` | 手写类没混入生成的 mixin | `with _XxxEntityMixin` |
| `XxxEntity is missing the correct part 'xxx_entity.g.dart'.` | 没声明生成 part | 加 `part 'xxx_entity.g.dart';` |
| `XxxEntity must keep the fromJson factory delegating with the conventional signature.` | factory 签名或委托不符 | 委托到 `_XxxEntityMixin.fromJson(json)` |
| `XxxEntity has no physical primary key field` | 没有 `@FoxyFullField(key: true)` | 至少一个 key 字段 |
| `XxxRepository must mix in _XxxRepositoryMixin` | 没混入 | `with RepositoryMixin, _XxxRepositoryMixin` |
| `XxxRepository hand-writes _table ...` | 手写了 `static const _table` | 删除——表名由 Entity 注解推导,生成 mixin 提供实例 getter `_table` |
| `must be hand-written in the Repository class` | 筛选或展示字段需要 JOIN | 按[覆写模式](#覆写模式)实现报错指明的查询 |
| `Xxx is missing part 'xxx.g.dart'` | 缺 part | 补上 |
| `Xxx must mix in FieldControllerMixin` / `...Mixin` | List VM 缺基座 | 加 `FieldControllerMixin, QueryVersionMixin` |
| `... hand-writes copyWith ... conflicting with the generated member` | 手写了生成成员 | 删手写,保留 Entity 特有业务方法 |
| `XxxRepository must declare listQuery: true` | `@FoxyListViewModel` 需要主表查询方法 | 在主表仓库开启 `listQuery` 并声明至少一个 `@FoxyFilter` |
| `XxxEntity must declare @FoxyBriefEntity` | 查询层生成 `getBrief*` 返回 `BriefXxxEntity` | 给 Entity 加 `@FoxyBriefEntity()`(表格行展示模型声明) |
| `... derives file xxx.dart, but it does not exist` / `cannot find class` | 推导的仓库/实体未迁移或类名不符 | 创建并迁移同名类,或在注解显式声明 |
| `... cannot derive an entity class name` | VM 类名无约定后缀 | 用 `XxxListViewModel` 等规范命名 |
| `... constructor default type is not int/String` | `enums` Set 形态推导 fallback 失败 | 改用 Map 显式:`enums: {'字段': fallback}` |
| `... cannot declare both repository and skeleton: false` | 两个互斥参数同时传 | 只保留一个 |
| `... cannot infer the physical column` | `@FoxyFilter` 名与实体字段不一致 | 显式 `column:` 或改名 |
| `... must use the parameterless @FoxyBriefField()` | 字段级误用带参形式 | 类级具名构造函数是投影别名,字段级只能无参 |
| `... must declare exactly one @FoxyFullEntity` | 同文件多个 Full Entity | 拆到独立文件 |
