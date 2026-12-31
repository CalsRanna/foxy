# 生成器实现详解

本文逐个生成器拆解 **reader / model / emitter / generator** 四层。按生成链路上游到下游排列:Entity → Repository(+Filter)→ Form → List → Linked List → Linked Detail，以及三个跨文件聚合生成器（Semantics、FeatureCatalog、RouteRegistry）。

约定:文件都位于 `packages/foxy_generator/lib/src/`，并按 `shared/`、`entity/`、`repository/`、`view_model/`、`catalog/`、`semantics/` 分组;`*_generator.dart` 是 source_gen 入口,`*_reader.dart` 读注解做校验产出模型,`*_model.dart` 是纯数据结构,`*_emitter.dart` 拼字符串产代码。校验失败时抛出 `InvalidGenerationSourceError`，部分诊断通过 `todo` 附带修复建议。

---

## 0. 共享基础设施

### `dart_literal.dart` — 常量 → Dart 字面量

Entity / Repository / Filter 三个 emitter 都要把常量值写回 Dart 源码,统一在这里转义:

- `dartLiteral(value, {asType})`:`asType == 'double'` 时整数补成 `1.0`(避免 `double` 字段默认值退化成 `int`);`double` 纯整数形式补小数点;其余原样。
- `dartStringLiteral(value)`:单引号字符串,转义 `\`、`'`、`$`(防字符串插值)、`\n\r\t`。

表名/列名一律经 `dartStringLiteral`,列名再包一层反引号(见 Repository)。

### `naming.dart` — 命名工具

- `toSnakeCase`:`AchievementEntity` → `achievement_entity`;连续大写按缩写切分(`NPCVendorRepository` → `npc_vendor_repository`)。
- 列表和选择器共用 `pluralize` 生成的 `getBrief*` 和 `count*` 方法名。辅音加 `y` 结尾改为 `ies`，如 `GemProperty` 生成 `getBriefGemProperties` 和 `countGemProperties`。`ItemRandomProperties` 已是复数，保持原名。`ItemRandomSuffix` 的复数为 `ItemRandomSuffixes`。下文用 `<复数名>` 表示 `pluralize` 的结果。

### `convention.dart` — 约定推导(Convention over Configuration)

所有「从类名推导」的规则集中于此,reader 只在注解省略参数时回退到推导值,显式参数永远优先:

- `tableNameOf`:`CreatureLootTemplateEntity` → `creature_loot_template`(类名恰为 `Entity` 返回空,调用方报错);
- `entityClassNameOfRepository` / `repositoryClassNameOfEntity`:一对一命名互推;
- `baseNameOfViewModel` / `entityClassNameOfViewModel` / `repositoryClassNameOfViewModel`:按最长后缀剥离(`LinkedDetailViewModel` > `LinkedListViewModel` > `DetailViewModel` > `ListViewModel`——`XxxLinkedDetailViewModel` 以 `DetailViewModel` 结尾,必须先剥长后缀)。

### `entity_resolver.dart` — 推导类名的解析

推导出的类名没有注解 `typeValue` 可用,需要按约定文件名(`<snake_case(类名)>.dart`)在 `lib/` 下找到唯一文件（约定位于所属业务域的 `feature/game_data/<domain>/<层>/`）并解析出真实 `ClassElement`:

- `resolveClass(buildStep, errorElement, className, directory, context)` 通过 `findUniqueAssetByFileName` 扫描 `lib/**/<文件名>`。整个 `lib/` 下必须恰好有一个匹配，旧目录中的同名文件也会导致冲突。`directory` 只用于定位提示。解析器用 `resolver.libraryFor` 加载唯一的库，再按类名取得 `ClassElement`，失败时抛出 `InvalidGenerationSourceError`。
- `resolveFullEntity(...)`:在 `resolveClass` 之上校验 `@FoxyFullEntity` 唯一,并读物理表名(`table:` 省略时回退 `tableNameOf` 推导)。

---

## 1. Entity 生成器(`FoxyEntityGenerator`)

入口 [entity_generator.dart],基类 `GeneratorForAnnotation<FoxyFullEntity>`,`typeChecker` 指向 `FoxyFullEntity`。一个 `@FoxyFullEntity` 类产出一个 part。

### Reader([entity_reader.dart])→ `EntityGenerationModel`

读取流程与校验:

1. **结构校验**。`_validateSourceShape` 通过 AST 检查以下声明。
   - 实体类按 `class XxxEntity with _XxxEntityMixin` 的形式混入约定的 mixin。
   - 源文件声明 `part 'xxx_entity.g.dart';`。
   - 工厂构造函数按约定签名委托给 mixin，例如 `factory XxxEntity.fromJson(Map<String, dynamic> json) => _XxxEntityMixin.fromJson(json);`。等价的单条 `return` 块体也可通过校验。
2. **唯一性校验**(`_validateUniqueFullEntity`):每个库(文件)必须且只能一个 `@FoxyFullEntity` class。
3. **成员冲突校验**(`_validateNoGeneratedMemberConflicts`):手写类不允许存在 `copyWith` / `toJson` / `toString` / `==` / `hashCode`(生成成员);必须声明唯一的 `fromJson` factory。
4. **构造校验**:必须有无名 generative 构造;每个非静态字段必须对应同名 named initializing formal(`this.x = ...`);`required` 参数不支持;字段必须 `final`、不能有字段初始化器(默认值移到构造参数)。
4. **表名推导**:`@FoxyFullEntity(table:)` 省略时按 `convention.tableNameOf(className)` 推导(显式声明优先);推导为空(类名恰为 `Entity`)报错。
5. **字段读取**(`_readField`):从 `@FoxyFullField(name, key:)` 取物理列名与 key 标记;从构造参数 `computeConstantValue()` 取编译期常量默认值;类型仅支持 `int`/`double`/`String`/`bool` 及 nullable 形式;`nullable` 由类型 `?` 推断,默认值可为 null。
6. **Brief 读取**:字段级 `@FoxyBriefField()`(无参)标记物理字段进 Brief;类级 `@FoxyBriefField.text/integer/decimal/boolean('name')` 声明投影别名(非物理列,由 Repository 查询提供,如 locale 的 `localeName`)。

产出模型:

```
EntityGenerationModel
├── className / mixinName / inputFileName / table
├── generateBrief            # 是否声明 @FoxyBriefEntity
├── fields                   # Full 字段(含 includeInBrief / nullable / key / columnName)
├── briefProjectionFields    # 类级投影别名
├── baseName / briefClassName / keyClassName / keyFields
└── briefFields = 物理Brief字段 + 投影别名
```

### Validator([entity_validator.dart])

模型级校验(Reader 已做的除外):

- `table` 非空;类名以 `Entity` 结尾;
- 至少一个 `key: true` 字段;
- 物理列名在 Entity 内唯一(区分大小写);
- 投影别名必须是合法 lowerCamelCase,且不与 Full 字段/其他投影重名;
- **声明了 `@FoxyBriefEntity` 时,所有 key 字段必须标注 `@FoxyBriefField`**(否则 Brief 行无法还原完整物理身份);未声明时,任何 Brief 标注都报错(防止误标)。

### Emitter([entity_emitter.dart])→ `emitEntityPart`

按「Sort Members」顺序拼接三个区块:

1. **`BriefXxxEntity`**(`emitBrief`,若 `generateBrief`):final 类,字段保持原序 → 无名构造(带默认值)→ `fromJson` → `hashCode` → `key` getter(单 key 返回标量;复合 key 返回 `XxxKey`)→ `==` → `toString`。
2. **`XxxKey`**(`emitKey`,若 key 字段 > 1):复合主键值对象,`fromEntity` factory。
3. **`_XxxEntityMixin`**(`emitFullMixin`):mixin 成员顺序 = hashCode → `==` → `copyWith` → `toJson` → `toString` → 静态 `fromJson`。

`fromJson` 类型转换(`_fullFromJson`):`int`/`double` 经 `num?.toInt/toDouble` + 默认值兜底;`String` 经 `toString()`;`bool` 特殊——`json[x] == null ? 默认值 : (json[x] as num).toInt() == 1`(兼容 MySQL tinyint 的 0/1)。`toJson`(`_fullToJson`):`bool` 写 `1/0`(nullable 时 `null` 原样)。

`copyWith` 参数类型:非 nullable 字段 → `T?`,`field ?? self.field`;nullable 字段 → 原类型。

关键点:所有成员都 `final self = this as XxxEntity;`——mixin 被 `with` 混入,`this` 是手写类的运行时类型,`as` 保证类型安全。

---

## 2. Filter 生成器(`FoxyRepositoryFilterGenerator`)

入口 [repository_filter_generator.dart],基类 `Generator`(非注解级,全库扫描 `@FoxyFilter` 标注的 class)。

### Reader([repository_filter_reader.dart])→ `RepositoryFilterGenerationModel`

- 只能标注以 `Repository` 结尾的 class;文件名必须为 `<snake_case(类名)>.dart`（约定放在所属业务域的 `feature/game_data/<domain>/repository/`）;必须有 `part 'xxx.g.dart';`。
- 每个 `@FoxyFilter` 注解读 `name` / `type`(enum index→`FoxyFilterType`)/ `defaultValue`(类型强匹配)/ `column`(可省略,省略时由 Repository 生成器从 Entity 推断)。
- 字段名必须匹配 `^[a-z][A-Za-z0-9]*_?$`(lowerCamelCase;Dart 保留字允许追加单个 `_`,如 `class_`)。

`readFilterField` 是**独立函数**,Filter 生成器与 Repository 生成器共用,保证两边读到一致的字段定义。

### Emitter([repository_filter_emitter.dart])→ `XxxFilter` 类

final 类:字段(原序)→ 无名构造(带默认值)→ `copyWith` → `toJson`。字段类型由 `FoxyFilterType` 映射:`boolean→bool`、`decimal→double`、`integer→int`、`text→String`。

---

## 3. Repository 生成器(`FoxyRepositoryGenerator`)

入口 [repository_generator.dart]，基类 `GeneratorForAnnotation<FoxyRepository>`。仓库注解独立决定是否生成列表查询。

- 主表声明 `@FoxyRepository(listQuery: true)` 和至少一个 `@FoxyFilter`。默认只生成单行 CRUD，单独声明筛选字段还会生成 Filter 类。
- 子表的实体有复合主键且仓库声明了 `linkKey` 时，生成按关联键限定范围的查询。`listQuery: true` 与非空 `linkKey` 互斥。

一对一子表以父键作为唯一主键，仅声明 `linkKey` 时只生成单行读写方法。

仅供选择器查询的仓库用 `@FoxyRepository.picker()`。生成器保留 `_table` 和筛选器，分页与计数由仓库实现。需要写入本地化字段的仓库继续用 `@FoxyRepository()`。

### Reader([repository_reader.dart])→ `RepositoryGenerationModel`

读取流程与校验:

1. **结构校验**(基于 `source_shape.dart` 语法级 AST,免符号解析、与 `.g.dart` 是否已生成无关):类名以 `Repository` 结尾;文件位置正确;`part` 声明;必须混入 `_XxxRepositoryMixin`;**手写 `_table` 直接报错**——表名单一来源在 Entity 注解,生成 mixin 提供实例 getter `_table`。
2. **绑定实体**:`@FoxyRepository(entity:)` 显式传入时校验命名一对一(安全网);省略时按 `convention.entityClassNameOfRepository` 推导,再经 `resolveFullEntity` 解析出 ClassElement 并读表名。
3. **Key 推断**:扫描实体 `@FoxyFullField(key: true)` 字段;**nullable 的 key 直接报错**(SQL `列 = NULL` 恒不成立,`_whereKey` 会静默匹配 0 行误报「原记录不存在」)。
4. **Brief 投影列**:字段级 `@FoxyBriefField()` 的物理列收集到 `briefProjectionColumns`(查询 select 用);类级 `@FoxyBriefField.text/integer/...` 是 JOIN 别名,不计入。
5. **linkKey 校验**:每个声明的 `linkKey:` 必须是实体 key 字段(dart 名);声明了查询层但没有 `@FoxyBriefEntity` / 没有投影列时报错——查询层生成的 `getBrief*`/`count*` 返回 `BriefXxxEntity`,Brief 是「表格行展示模型」声明,与 linkKey 正交但查询层必须依赖它在场。
6. **Filter 读取**(`_readFilterFields`):`column` 未声明时从 Entity 同名字段推断物理列;开启 `listQuery` 后推断失败会报错。其余仓库只生成筛选输入对象，允许省略物理列。
7. **强制覆写校验(查询层护栏)**:查询层保持完整基线生成,但生成器无法表达 JOIN——① 主表仓库的 filter 含别名列(`column: 'it.name'`)时,count/getBrief 必须由手写类自行声明;② 实体有类级 Brief 别名字段时,getBrief 必须手写。未声明则构建期报错(带 `Fix:`),而不是生成运行时才会炸的查询。
8. **locale helpers**:with 列表含 `DbcLocaleRepositoryMixin` 且类声明 `dbcLocaleTableName` 时启用(`localeHelpersEnabled`),生成 `get*Locales` / `update*Locales` 委托;`on` 子句相应扩宽到 `DbcLocaleRepositoryMixin`。

### Emitter([repository_emitter.dart])→ `_XxxRepositoryMixin on RepositoryMixin`

成员按「Sort Members」:公开方法按名(copy → count → create → destroy → getBrief → get → getXxxLocales → store → update → updateXxxLocales),私有方法按名(_applyFilter → _before* → _whereKey)。

| 方法 | 形态 | 说明 |
| --- | --- | --- |
| `copyXxx(key)` | 主/子表 | 读取源记录，缺失时抛 `RecordNotFoundException`。用 `create` 分配新键（子表沿用关联键），以 `copyWith` 替换后保存。单整数主键和声明 `autoIncrementKey` 的复合主键返回 `store` 的实际写入键，其他键从候选实体构造 |
| `count<复数名>(...)` | 主表:`({filter})` | `_applyFilter(laconic.table(t), filter).count()` |
| | 子表:`(linkKey)` | `laconic.table(t).where('`entry`', entry).count()`(无 filter) |
| `createXxx()` | 主表 | 全 key 字段 `nextMaxPlusOne(table, '`ID`')` |
| | 子表:`(linkKey)` | 关联键直接填参,非关联 key 字段 `nextMaxPlusOne(..., where: {...})`(同关联键下最大+1) |
| `destroyXxx(key)` | 主/子表 | `_beforeDestroy` → `_whereKey(...).delete()` → 0 行抛 `RecordNotFoundException` |
| `getXxx(key)` | 主/子表 | `_whereKey(...).limit(1).get()` → null 或 `fromJson` |
| `getBrief<复数名>(...)` | 主表:`({page, filter})` | select 投影列 → `_applyFilter` → orderBy key → limit/offset |
| | 子表:`(linkKey, {page})` | select 投影列 → where 关联键 → orderBy → limit/offset |
| `get*Locales` / `update*Locales` | 仅 locale helpers | 委托 `loadDbcLocaleField` / `updateDbcLocaleField` |
| `storeXxx(entity)` | 主/子表 | 单整数主键先调用 `_validatePrimaryKey`。所有写入都经过 `_beforeStore` → `prepareWriteJson(toJson())` → insert。单整数主键和显式声明序号的复合主键返回实际写入的键，其他情况返回 `void` |
| `updateXxx(originalKey, entity)` | 主/子表 | 单 int key 调用 `_validatePrimaryKey` → `_beforeUpdate` → update,duplicate 翻译;**「未命中 0 行」判断在 try 之外**(否则会被 duplicate 分支重新检查)→ 抛 `RecordNotFoundException` |
| `_applyFilter` | 仅主表 | `bool`、`decimal`、`integer` 偏离默认值时按等值筛选。非空 `text` 先经 `ParseUtil.escapeLike` 转义，再用 `LIKE` 做子串匹配，模式为 `%${ParseUtil.escapeLike(value)}%` |
| `_beforeStore` / `_beforeUpdate` / `_beforeDestroy` | 恒生成 | 空实现覆写钩子 |
| `_whereKey` | 恒生成 | 单 key:`.where('`col`', key)`;复合 key:链式 `.where(...)` |

几个细节:

- **列名反引号**:`_column` 把物理列名包反引号再写 Dart 字符串(`'`rank`'`),laconic 不转义标识符,反引号统一规避 MySQL 保留字(`index`、`rank`),无需白名单;**含 `.` 的列名按段加反引号**(`` `it`.`name` ``,而不是把 `it.name` 当成单个标识符)。
- **`_table` getter**:表名单一来源在 Entity 注解,生成 mixin 提供 `String get _table => '...';`;生成代码与手写实例方法都引用这个 getter,无需重复声明表名。
- **单个整型主键**的新增和更新共用 `_validatePrimaryKey`，默认拒绝非正数并抛出 `InvalidPrimaryKeyException`。允许负数代表所有等级的 `spell_proc` 覆盖该方法，仅拒绝 0。更新仍由原主键定位。
- **重复键重分配**最多重试一次。仅独立整数主键默认允许重分配。复合主键必须显式声明 `autoIncrementKey` 才会重试，物品、法术、任务对象和固定槽位等由用户选定的键冲突时保留原值并抛出 `DuplicateKeyException`。有序号的复合键和单整数主键的 `store` 返回实际写入的完整键。例如复制路径点时，重试可能改变点号，后续跳转或编辑应使用 `copy` 返回的键。父键加一个序号的子表沿用 `create*` 的分配规则，其他序号按 `linkKey` 与 `autoIncrementScope` 限定范围。
- **子表 `copy` 关联键**:`copyXxx` 时 `create(linkKey)` 用 `source.linkKey`,保证复制仍落在同一关联键下。

---

## 4. Form 生成器(`FoxyDetailViewModelGenerator`)

入口 [detail_view_model_generator.dart],基类 `GeneratorForAnnotation<FoxyDetailViewModel>`。

### Reader([form_reader.dart])→ `FormGenerationModel`

- 只能标注 `XxxViewModel`;文件名必须为 `<snake_case(类名)>.dart`;`part`;必须混入 `_XxxViewModelMixin`,且 `FieldControllerMixin` 必须在 `with` 列表里**位于** `_XxxViewModelMixin` **之前**(mixin 解析顺序,否则生成的 `registerController` 调用无法解析)。
- **绑定实体**:`entity:` 显式传入时校验;省略时按 `convention.entityClassNameOfViewModel` 推导(最长后缀剥离,所以 `@FoxyDetailViewModel` 标在手写 `*LinkedListViewModel` 类上也能正确解析),再经 `resolveFullEntity` 解析。
- 实体必须有 unnamed generative 构造;从构造参数(仅 named initializing formal)读字段,顺序 = 构造参数顺序。
- **例外集合读取 + 互斥校验**:`enums`(Map 显式 fallback **或** Set 推导 fallback,见下)/ `flags` / `groups` / `exclude`(Set);`nullable` 已删除——`String?` 类型本身就是声明;一个字段只能属于一个集合;所有例外字段名必须真实存在于实体(拼错即报错)。
- **类型推断**(`_readField`):`groups` 只支持 `int`;`String?` 与 `String` 共用 `StringFieldController`;`enums` Set 形态的 fallback 从实体构造器同名参数常量默认值推导(`_deriveEnumFallback`,取不到报错提示改用 Map);`flags` 只支持 `int`;其余必须 ∈ {int, double, String, bool}。
- **枚举字段模型**:`enums` 声明读取为 `FormFieldKind.enumValue`,默认值保存在 `FormFieldModel.enumFallback`;Emitter 通过 `_enumExpression` 生成对应类型的 `EnumFieldController`。
- **Key 推断**(`_readEntityKeyField`):从 `@FoxyFullField(key: true)`;单 key 返回 (类型, 名),复合 key 返回 (`XxxKey`, null)——后者不能用于 Linked Detail。
- **仓库推导与行为骨架**。默认查找唯一同名的 `<base>_repository.dart`，普通 `@FoxyRepository` 启用行为骨架，`@FoxyRepository.picker()` 仅生成控制器。显式指定 `repository:` 时可使用手写仓库，绑定只读选择器仓库会报错。`skeleton: false` 关闭行为骨架，与 `repository:` 互斥。

### Emitter([form_emitter.dart])→ `_XxxViewModelMixin on FieldControllerMixin`

字段区(skeleton 开启时):`_repository`(GetIt)→ `entity` / `persistedKey` / `loading` / `submitting` / `errorMessage` 信号 → 各字段 controller。

controller 声明(`_controllerDeclaration`):

| kind | 生成 |
| --- | --- |
| plain int | `late final xController = registerController(IntFieldController());` |
| plain double | `... DoubleFieldController());` |
| plain String / String? | `... StringFieldController());` |
| plain bool | `... EnumFieldController<int>(fallback: 0));`(多行) |
| enumValue | `... EnumFieldController<int/String>(fallback: ...));`(多行) |
| flag | `... FlagFieldController());` |
| group | `... IntFieldControllerGroup());` |

controller 名 = 字段名去尾部 `_`(`class_` → `class`,Dart 保留字转义)。

方法区(skeleton 开启时,按「Sort Members」):

- `dispose()` → `disposeControllers()`;
- `initSignals({key})`:无 key → `createXxx()` 预建空白行 + `_applyCandidate`;有 key → `getXxx(key)`,null 抛 `RecordNotFoundException`;错误写 `errorMessage` + `LoggerUtil.e` + rethrow;finally `loading=false`;
- `persist()`:`submitting` 防重入(`BusyException`)→ `_collectCandidate` → 按 `persistedKey` 区分 store/update → 写回 `persistedKey`(新建时优先使用 store 返回的实际键，其他情况使用 candidate 的键)→ 更新 `entity` → `_logActivity(action, candidate)` → 错误 `FoxyExceptions.describe` + rethrow;
- `_afterApplyCandidate(entity)` 空钩子;`_applyCandidate(entity)` 逐 controller `init`(bool 转 1/0)+ 末尾调 `_afterApplyCandidate`;`_collectCandidate()` 逐 controller `collect`(bool `== 1` 还原);`String?` 的 `NULL` 显示为空白，保存时保留原有空串，清空非空文本则写入 `NULL`;
- 单整数主键和复合主键中的序号在重试后可能变化。表单通过 `applyStoredKey` 更新已保存的主键快照。用户在请求期间修改过主键时，保留当前输入。表单销毁后不再更新控件。
- `_logActivity(action, entity)` 默认通过 EventBus 发布 `EntityWrittenEvent`,由 `ActivityLogListener` 持久化;可手写覆写。

---

## 5. List 生成器(`FoxyListViewModelGenerator`)

入口 [list_generator.dart],基类 `GeneratorForAnnotation<FoxyListViewModel>`。

### Reader([list_reader.dart])→ `ListGenerationModel`

- 只能标注 `XxxListViewModel`;文件位置;`part`;必须混入 `_XxxListViewModelMixin`,且 `FieldControllerMixin` 与 `QueryVersionMixin` 都必须位于它**之前**。
- **绑定实体/仓库**:`entity:` / `repository:` 省略时都从类名推导;仓库必须声明唯一的 `@FoxyRepository` 并开启 `listQuery`。显式传入时仍校验仓库和实体的命名是否对应。
- **筛选字段**:从仓库 `@FoxyFilter` 读取(不在 List 注解里重复,单一事实来源);只支持 `@FoxyFilter.text` 与 `@FoxyFilter.integer`(decimal/boolean 构建期报错)。
- Key 类型:单 key → 字段类型;复合 key → `XxxKey`。
- 列表查询调用 `getBrief<复数名>` 和 `count<复数名>`，复数名由 `pluralize` 生成。复制和删除用 `copy<Base>` / `destroy<Base>`。手写 `@override` 的签名由编译器检查。

### Emitter([list_emitter.dart])→ `_XxxListViewModelMixin on FieldControllerMixin, QueryVersionMixin`

字段:`_repository` → `items`(Brief 列表信号)→ `page`(`@override`,QueryVersionMixin 的抽象 `page` getter 由它满足)→ `total` → `loading` / `submitting` / `errorMessage` → 文本筛选字段一个 `StringFieldController`、整数筛选字段一个 `IntFilterFieldController(fallback: defaultValue)` → `_refreshToken`。

方法(copy → destroy → dispose → initSignals → paginate → reset → search → _collectFilter → _logActivity → _refresh):

- `copy(key)` / `destroy(key)`:`submitting` 防重入 → 调仓库 → `_logActivity` → (destroy 额外 `normalizePageAfterDelete`)→ `_refresh`;错误写 `errorMessage` + rethrow。
- `initSignals()` → `_refresh()`;`paginate(page)` / `reset()` / `search()` 都会 `markQueryVersion()`(表格回顶)。
- `_collectFilter()` 逐 controller `collect` 构 `XxxFilter`;整数筛选的“空值→defaultValue”由 `IntFilterFieldController` 负责,生成代码不再出现 `int.tryParse`。
- `_refresh()`:竞态 token(`++_refreshToken`)→ `getBrief<复数名>` 与 `count<复数名>` **并行**(`.wait`)→ token 不匹配直接丢弃;`items` / `total` 写入;`loading` 由 token 守卫;错误 `FoxyExceptions.describe`(token 不匹配则静默)。

---

## 6. Linked List 生成器(`FoxyLinkedListViewModelGenerator`)

入口 [linked_list_generator.dart],基类 `GeneratorForAnnotation<FoxyLinkedListViewModel>`。

### Reader([linked_list_reader.dart])→ `LinkedListGenerationModel`

- **复用 `FormReader`**(controller 样板与 Detail 完全同构),再叠加链接语义;`repository:` 省略时从类名推导,经 `resolveClass` 解析并校验 `@FoxyRepository`;
- 仓库必须 `@FoxyRepository` 且**恰好一个 `linkKey`**(复合关联键如 player_create_info 系列保持手写,构建期明确报错);
- `linkKey` 字段必须在实体上且类型为 `int`。

### Emitter([linked_list_emitter.dart])→ `_XxxLinkedListViewModelMixin on FieldControllerMixin`

字段:`_repository` → `linkKey`(int? 信号)→ `items` → `editingKey` / `selectedKey` → `page` / `total` / `loading` / `submitting` / `errorMessage` / `refreshError` → 各字段 controller(复用 `FormEmitter` 的 controller 样板,`skeletonEnabled: false` 关掉行为骨架,通过 `emitBody` 直接复用成员源码)。

交互和列表刷新分别通过 `_interactionToken` 和 `_refreshToken` 丢弃过期结果。异步编辑操作还会核对开始时保存的 `linkKey`，避免切换父记录后写回旧数据。

- `create()` 初始化新记录，`edit(key)` 加载已有记录。两者只准备编辑数据，不刷新列表。
- `copy(key)`、`destroy(key)` 和 `persist()` 在写入成功且关联键和交互版本仍有效时调用 `_refresh()`。
- `initSignals({linkKey})` 调用 `setLinkKey(linkKey)`。切换关联键时重置到第 1 页，清空编辑和选中状态，预填关联键并刷新。
- `paginate(page)` 更新页码并刷新。`_refresh()` 先调用 `count<复数名>(link)`，将页码限制在最后一页以内，再调用 `getBrief<复数名>(link, page: nextPage)`。仅当前刷新可以写回页码、记录和总数，成功时清空编辑与选中状态。失败时设置 `errorMessage`、`refreshError` 并记录日志。

---

## 7. Linked Detail 生成器(`FoxyLinkedDetailViewModelGenerator`)

入口 [linked_detail_generator.dart],基类 `GeneratorForAnnotation<FoxyLinkedDetailViewModel>`。

### Reader([linked_detail_reader.dart])→ `LinkedDetailGenerationModel`

- 复用 `FormReader`;`repository:` 省略时从类名推导,经 `resolveClass` 解析并校验 `@FoxyRepository`,推导不到报错(Linked Detail 没有"仅 controller"形态);
- 实体必须**恰好一个物理 Key**(复合键报错,保持手写)。

### Emitter([linked_detail_emitter.dart])→ `_XxxLinkedDetailViewModelMixin on FieldControllerMixin`

字段包括 `_repository`、`linkKey`、`editingKey`、`entity`、`loading`、`submitting`、`errorMessage`、`refreshError` 及复用 `FormEmitter` 生成的控制器。

一对一表单只提供保存入口。生成 `dispose`、`initSignals`、`persist`、`setLinkKey` 和 `_refresh`，删除能力保留在仓库层。

- `initSignals({linkKey})` → `setLinkKey(linkKey)`;
- `persist()`:`linkKey` 非空校验;`_collectCandidate`;按 `editingKey` 区分 store/update;守卫后写 `entity` / `editingKey`(用 `candidate.singleKeyFieldName`)→ `_refresh`;
- `setLinkKey(linkKey)`:已加载同 key 直接 return;**get-or-create 语义**在 `_refresh`:`getXxx(link)` → null 时 `createXxx(link)` 预建默认行 → `_applyCandidate`(编辑键:已有记录为 link,新预建为 null);
- `_refresh()` 在关联键为空时清空实体，丢弃过期或已释放的请求结果。当前加载失败时清空 `entity`，把 `FoxyExceptions.describe(error)` 写入 `errorMessage` 和 `refreshError` 并记录日志，刷新分支不再抛出异常。调用方通过 `refreshError` 判断加载失败，`persist()` 的写入异常仍需单独捕获。

---

## 8. 聚合生成器（Semantics、FeatureCatalog & RouteRegistry）

除按源文件生成类和 mixin 的生成器外，还有三个跨文件聚合生成器，各自针对一个固定入口文件输出全局元数据注册表。

### `FoxySemanticsBuilder`（[semantics_builder.dart](../../packages/foxy_generator/lib/src/semantics/semantics_builder.dart)）

- [游戏数据语义入口](../../packages/foxy/lib/feature/game_data/semantics/game_data_field_semantics.dart) 生成同目录的 9 个 part：`game_data_field_semantics.<domain>.g.dart`（`creature`、`dialogue`、`item`、`loot`、`quest`、`reference`、`rule`、`spell`、`world`），每个 part 定义本域的私有常量映射，由宿主 `GameDataFieldSemantics.values` 按域展开合并。
- 语义按实体所在 `feature/game_data/<domain>/entity/` 目录归属业务域；实体不在该路径、域不在 `semanticsDomains` 列表，或同一物理表在多个域声明 `@FoxyFieldMeaning` 时会生成失败。
- `SemanticsReader` 只从 `@FoxyFullEntity` 的字段读取 `@FoxyFieldMeaning`，按 `@FoxyFullField` 的物理列名登记。同一物理表列重复声明会导致生成失败。页面标题、控件和控制器命名不参与生成。
- 表单的枚举与位标志选择器和实体注解共用 `foxy_game` 中的选项定义。`picker_field_requires_meaning` 检查可直接解析的 `FoxyEnumPicker`、`FoxyFlagPicker`、`FoxyEntityPicker` 和 `FoxySignedEntityPicker` 绑定，涵盖枚举、位标志、引用目标和条件语义。间接绑定须按[模块开发清单](../module-workflow.md)补测试。
- `.conditional(dependsOn:, branches:)` 的依赖从实体字段名转换为物理列名。分支方法放在所属业务域的 `semantics/` 中，注册表入口要导入该方法所在的库。运行时按需展开分支。
- `semantics_model.dart` 用 `EnumMeaning.isList` 区分单个枚举和逗号分隔的枚举编号列表（`.enumList`），用 `NumberMeaning.specialValues` 记录整数特殊值（`.number`），另有位标志、引用和条件分支；`semanticsDomains` 列出分域 part 覆盖的 9 个业务域并与 builder 的 `build_extensions` 保持一致。`SemanticsEmitter` 按表名、列名排序后写出每个域的私有常量映射，供引用图、活动日志和博学者通过 `GameDataFieldSemantics.values` 使用。

### 功能目录和路由共用的 `CatalogReader`

两个 Builder 在各自的 `BuildStep` 中调用 [catalog_reader.dart](../../packages/foxy_generator/lib/src/catalog/catalog_reader.dart)，用 `parseString` 解析实体、ViewModel、列表页模块声明、详情页和子 Tab。解析结果由 [catalog_model.dart](../../packages/foxy_generator/lib/src/catalog/catalog_model.dart) 定义。读取源码时无需解析 Flutter SDK 或 `router.gr.dart`，避免首次构建时出现循环依赖。

每个 `*_list_page.dart` 在顶层声明一个 [FoxyListModule 常量](usage.md#列表页声明)。两个生成器直接读取 `menu` 和 `entity`，按 `XxxListPage` 对应 `XxxDetailPage`。页面获取 ViewModel 或调用导航的方式不影响主表和菜单。

详情页的 `FoxyTab` 用等长的列表字面量或指向这些列表的局部变量传入 `tabs` 和 `contents`。首项之后的标题统一写成 `Text(context.t.tabs.xxx)`（生成器从 `tabs.yaml` 映射为对应 `FoxyTabMessages.*`，亦兼容字面量文本），内容直接调用持有业务 ViewModel 的子视图构造器。生成器不递归查找包装组件内的子视图。无法识别 ViewModel 时，错误会指出详情页文件、下标和视图名。没有单一实体的多表视图需直接使用 `FoxyTableSection`，参考「关联任务」。

子视图优先关联通过 GetIt 获取的 ViewModel，再查找父页面传入的字段。功能目录根据匹配到实体的首个 ViewModel 和 `FoxyTableSection` 判断子 Tab 类型。路由推断父表回退时会检查该视图的全部 ViewModel。筛选框校验仅在功能目录生成时执行。

### `FoxyFeatureCatalogGenerator`（[feature_catalog_generator.dart]）

- 入口文件：`lib/app/catalog/foxy_feature_catalog.dart` → `foxy_feature_catalog.g.dart`。
- 从 `FoxyListModule.filters` 按声明顺序读取具名记录中的 `FoxyFilterMessages.*` 常量（兼容非空字符串字面量并转为 `FoxyMessage.literal`）。页面与功能目录共用这些消息引用。`standard_input_placeholder` 检查声明为 `FoxyFilterMessages.*` 以及页面按顺序解析。
- 跨 `lib/feature/game_data/` 与各业务域的 `lib/feature/game_data/<domain>/picker/<domain>_locale_picker_delegates.dart`（`lib/**/*_locale_picker_delegates.dart`）聚合每个 `RouterMenu` 数据模块的主物理表、列表筛选框 placeholder、详情子 Tab（表/表单形态）及可编辑 locale 表，供博学者 `find_foxy_feature` 与 `list_foxy_table_coverage` 工具消费。[菜单契约测试](../../packages/foxy/test/app/catalog/feature_domain_test.dart)核对模块菜单与生成目录，`locale_picker_use_central_delegates` 检查本地化委托。

### `FoxyRouteRegistryGenerator`（[route_registry_generator.dart]）

- 入口文件：`lib/app/router/route_resolver.dart` → `route_resolver.routes.g.dart`（独立 `LibraryBuilder` 输出，不走 `combining_builder`）。
- 聚合 `@FoxyFullEntity` / `@FoxyFullField(..., key: true)`、`@FoxyRepository(linkKey: ...)`、`FoxyListModule`、详情页构造参数和子 Tab 关系，生成 `RouteRegistry`（单主键/复合主键路由映射、父表回退映射与路由名反查表），供 `RouteResolver` 统一服务 Where Used 跳转、博学者 `foxy://` 深链解析与详情页顶栏动作注入。顶栏使用 `GeneratedRouteTarget.keyValues` 将已保存的单键或复合键映射为完整的物理列名和值，路由参数只用于初始化记录。

---

## 9. Builder 与 `build.yaml` 的接线

- `build.yaml`：`generate_for` 限定六个 Builder 的输入范围（`lib/**_entity.dart`、`lib/app/router/route_resolver.dart`、`lib/app/catalog/foxy_feature_catalog.dart`、`lib/**_repository.dart`、`lib/**_view_model.dart`、`lib/feature/game_data/semantics/game_data_field_semantics.dart`）；其中 4 组 `SharedPartBuilder` 经 `source_gen:combining_builder` 汇总为 `.g.dart`，`foxy_routes` 通过 `LibraryBuilder` 直接写出 `route_resolver.routes.g.dart`，`foxy_semantics` 通过自定义 `Builder`（`build_to: source`）直接写出 9 个分域 `.g.dart` part。
- `builder.dart`：4 组 `SharedPartBuilder` 的 part 名为 `foxy_entity` / `foxy_feature_catalog` / `foxy_repository` / `foxy_view_model`，`foxy_routes` 为 `LibraryBuilder(..., generatedExtension: '.routes.g.dart')`，`foxy_semantics` 为 `FoxySemanticsBuilder`（`buildExtensions` 为 9 个分域 `.g.dart`，与 `foxy_generator/build.yaml` 一致）；同一 part 内的生成器按名排序（见 `doc/codegen/README.md` 顶部表）。
- **为什么 Filter 生成器排在 Repository 前**:part 顶层遵循「Sort Members」,公开 class(Filter)在前、私有 mixin(Repository)在后。

## 10. 各生成器产物速查(以 `CurrencyType` 与全局注册表为例)

| 源文件 | 生成产物 |
| --- | --- |
| `feature/game_data/item/entity/currency_type_entity.dart` | `BriefCurrencyTypeEntity` + `_CurrencyTypeEntityMixin`(copyWith/toJson/fromJson/==/hashCode/toString) |
| `feature/game_data/item/repository/currency_type_repository.dart` | `CurrencyTypeFilter`(公开)+ `_CurrencyTypeRepositoryMixin`(copy/count/create/destroy/get/getBrief/store/update/_applyFilter/_whereKey/_before*) |
| `feature/game_data/item/view_model/currency_type_list_view_model.dart` | `_CurrencyTypeListViewModelMixin`(copy/destroy/initSignals/paginate/reset/search/_collectFilter/_refresh) |
| `feature/game_data/item/view_model/currency_type_detail_view_model.dart` | `_CurrencyTypeDetailViewModelMixin`(controller 样板 + initSignals/persist/dispose/_logActivity/_applyCandidate/_collectCandidate) |
| `feature/game_data/semantics/game_data_field_semantics.dart` | `game_data_field_semantics.<domain>.g.dart` ×9（按业务域拆分的字段语义 part，由宿主 `GameDataFieldSemantics.values` 合并；含枚举、枚举编号列表、位标志、整数特殊值、引用与条件分支） |
| `app/catalog/foxy_feature_catalog.dart` | `foxy_feature_catalog.g.dart`（`RouterMenu` 到主表、筛选框、详情子 Tab 与 locale 表的静态目录） |
| `app/router/route_resolver.dart` | `route_resolver.routes.g.dart`（`RouteRegistry`：物理表/主键/路由名到 `PageRouteInfo` 与 `RouterMenu` 的静态注册表） |

> 全量读取按需写在仓库中，如 `QuestFactionRewardRepository.getQuestFactionRewards`。`get*Locales`/`update*Locales` 只在仓库混入 `DbcLocaleRepositoryMixin` 时生成。
