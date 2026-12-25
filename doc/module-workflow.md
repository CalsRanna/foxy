# 新增完整模块:机械执行清单

本文回答一个问题:**新增一个完整模块(不是一张表)时,要做完哪些事、按什么顺序做、每步怎么验证。**

面向执行者(人类或 AI 编码助手)。规则:

- **按顺序执行,每步完成并验证后再进入下一步**;某步失败,先修好这一步,不要往下跳。
- **不要自行发挥**。每一步都先打开"样板文件"照抄模式:简单模块看 `quest_sort`,复杂主模块看 `creature_template`,DBC+子表模块看 `skill_line`。多个先例冲突时,以**最近、规模最大、覆盖最全**的为准。
- 每步标注了 `✅ 验证`:没有通过验证,任务就没有完成。
- 假设:你已能运行 `cd packages/foxy && flutter pub get`,且 `packages/foxy` 下已安装依赖。**所有命令都在 `packages/foxy` 下执行**(monorepo 根是 workspace)。

---

## 步骤 0:判定形态与命名(动笔前,10 分钟)

### 0.1 判定模块形态

| 形态 | 特征 | 里程碑判定 | 样板 |
| --- | --- | --- | --- |
| **A. 主表 + 详情(无子表)** | 一张主表,列表 → 详情单表单 | 最常见的模块 | `quest_sort`(简单)、`currency_type`(带枚举) |
| **B. 主表 + 详情 + 子表 Tab** | 主表详情页含 1..N 个子表 tab(linkKey) | 大模块 | `creature_template`(12 tab)、`skill_line`(1 子表) |
| **C. 仅子表(无独立页面)** | 只作为其他模块的 tab 存在,无列表页 | 补全表 | `creature_loot_template` |
| **D. 一对一子表(Linked Detail)** | 父表详情内嵌一个单行表单 | 补全表 | `creature_template_addon` |
| **E. 复合主键模块** | 主键是两个及以上字段,无法用单 key 表达 | 手写形态,不生成 | `condition`、`player_create_info`(按 `(race, class)`) |
| **F. DBC 宽表模块** | 表是 `foxy.dbc_*`(16 语言 `*_lang_*` 字段) | DBC 表 | `quest_sort`(DBC 本体)、`skill_line`(DBC+子表) |

判定要点:

- 一张表能不能"独立列表展示"是形态 A/B 与 C/D 的分界线:能被用户按主键浏览就做 A/B,只能挂在父级下就做 C/D。
- **双入口模块(单独存在 vs 作为子 Tab)**:一张表若既需要独立列表入口、又作为父模块详情页的子 Tab 存在(如 `npc_vendor`、`gossip_menu_option`、`creature_text`、4 张共享掉落模板表、`fishing_loot_template`、`dbc_faction_template`、`smart_script`),两个入口的交互形态**不一样**:
  - **单独存在时**走完整独立模块规范:独立列表页的新增按钮、双击行、右键编辑一律通过 `RouterFacade.navigateToDetail` 进入专属详情页(`*_detail_page.dart` + `FoxyDetailFormScope`),**禁止**复用子 Tab 的 `FoxyFormDialog` 在列表页原地弹窗编辑。
  - **作为子 Tab 时**嵌入父页 `FoxyTab`(`FoxyTableSection(card: false)`),常规使用 `FoxyFormDialog` 行内弹窗增改;仅复杂动态表单等需要复用详情页的场景才通过 `RouterFacade.pushDetail` 跳转并在返回后刷新。
- 形态 F 不是独立维度,它叠加在 A/B 上(如 `skill_line` = B+F):决定 detail VM 要手写、要加 DBC 注册(见步骤 10)。
- 子表是"复合键"(如 `game_event_battleground` 的 `(eventEntry, bg_map_id)`)?优先考虑是否能用 linkKey 表达(linkKey 支持单键;多键需要手写 link 查询,参考 `player_create_info_*` 的写法,它们保持了"主表+多个子 View"的结构,子集合查询手写)。
- **拿不准时,选择"最近、最大、最全"的模块群做样板,并在任务描述里写明"以 X 为样板"。**

### 0.2 命名登记表(先填这张表,全程用它命名)

| 项 | 规则 | 例子(假想的 `game_event` 模块) |
| --- | --- | --- |
| 模块目录 | 小写蛇形,按业务域放置 | `feature/game_data/world/page/game_event/` |
| Entity 类名/文件 | `XxxEntity` / `xxx_entity.dart` | `GameEventEntity` / `game_event_entity.dart` |
| Repository 类名/文件 | `XxxRepository` / `xxx_repository.dart` | `GameEventRepository` / `game_event_repository.dart` |
| List VM 类名/文件 | `XxxListViewModel` / `xxx_list_view_model.dart` | `GameEventListViewModel` |
| Detail VM 类名/文件 | `XxxDetailViewModel` / `xxx_detail_view_model.dart` | `GameEventDetailViewModel` |
| Linked List VM 类名/文件 | `XxxLinkedListViewModel`(子表) | `GameEventCreatureLinkedListViewModel` |
| Linked Detail VM 类名/文件 | `XxxLinkedDetailViewModel`(1:1) | — |
| Route 类名 | `<Xxx>ListRoute` / `<Xxx>DetailRoute` | `GameEventListRoute` / `GameEventDetailRoute` |
| RouterMenu 枚举值 | 驼峰,label 中文"…列表" | `gameEvent(label: '世界事件列表', icon: LucideIcons.calendarDays)` |
| features 种子的 `name` | 中文模块名(2-4 字) | `'世界事件'` |
| features 种子的 `router_menu` | RouterMenu 枚举值字符串 | `'gameEvent'` |
| 表名(`@FoxyFullEntity(table:)`) | 物理表名;DBC 表加 `foxy.` 前缀 | `'game_event'` 或 `'foxy.dbc_xxx'` |

命名冲突检查:类名在整个 `lib/` 下唯一;`RouterMenu` 枚举值唯一;features 表 `name` 唯一。

---

## 步骤 1:实体层(每张表一个文件)

位置:`packages/foxy/lib/feature/game_data/<domain>/entity/`（`<domain>` 是 9 个业务域之一：`creature`/`dialogue`/`item`/`loot`/`quest`/`reference`/`rule`/`spell`/`world`）。样板:`feature/game_data/quest/entity/quest_sort_entity.dart`(DBC 宽表)、`feature/game_data/item/entity/currency_type_entity.dart`(普通表)、`feature/game_data/spell/entity/skill_line_ability_entity.dart`(子表 + linkKey)。

写一个 `XxxEntity`:

```dart
import 'package:foxy_annotation/foxy_annotation.dart';

part 'xxx_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity()                      // 表名推导自类名;例外显式 table:
class XxxEntity with _XxxEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)      // 物理列名只在这里出现一次
  final int id;

  @FoxyFullField('name1')
  final String name1;

  // ... 其余字段

  const XxxEntity({
    this.id = 0,
    this.name1 = '',
    // 每个字段一个默认值(与服务端表定义一致)
  });

  factory XxxEntity.fromJson(Map<String, dynamic> json) =>
      _XxxEntityMixin.fromJson(json);
}
```

规则与坑:

1. **`@FoxyBriefEntity()` 必须显式声明**(列表行 DTO、picker、子表 tab 都靠它;它不被推导)。
2. **`@FoxyBriefField()`(字段级,无参)标记进 Brief 的字段** —— 通常 1-3 个(编号 + 显示名)。若 Brief 需要 JOIN 别名字段(如 `displayName` 来自 locale JOIN),用**类级** `@FoxyBriefField.text('name')` 形式声明投影(见 `creature_template_entity.dart` 的类级注解),这时仓库必须手写 count/getBrief(见步骤 2.4)。
3. **`key: true` 至少一个**;复合主键用多个 `key: true`(生成 `XxxKey` 类),复合键模块走形态 E。
4. **DBC 宽表的 16 语言字段**:每个语言一个字段 `nameLangEnUS…nameLangUnk3` + `nameLangFlags`,物理列名 `Name_lang_enUS`……(`quest_sort_entity.dart` 是完整样板)。16 语言常量名顺序见 `packages/foxy_core/lib/src/dbc/dbc_locale_fields.dart` 的 `DbcLocaleFields`(经 `package:foxy_core/foxy_core.dart` 导出，语言名以它为准)。
5. **手写代码保留三件套**,生成时校验,删了会报构建期错误:
   - `with _XxxEntityMixin`
   - `part 'xxx_entity.g.dart';`
   - `factory XxxEntity.fromJson(...) => _XxxEntityMixin.fromJson(json);`
6. 字段类型只允许标量(`int`/`double`/`String`/`bool`/nullable);`bool` 的 DB 语义是 tinyint(生成代码处理 1/0,但**实体字段仍声明为 `bool`**)。
7. 子表实体照写,只是会被 linkKey 仓库消费(不含 special 注解,与主表同构)。

✅ **验证**:运行 `dart run build_runner build`(全部生成一次,慢,几分钟),检查 `xxx_entity.g.dart` 已生成且 `analyze` 无该文件错误。**不要手改 .g.dart**。

---

## 步骤 2:仓库层(每张表一个文件)

位置:`packages/foxy/lib/feature/game_data/<domain>/repository/`。样板:`feature/game_data/quest/repository/quest_sort_repository.dart`、`feature/game_data/loot/repository/creature_loot_template_repository.dart`(linkKey)。

```dart
import 'package:foxy/feature/game_data/<domain>/entity/xxx_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';

part 'xxx_repository.g.dart';

@FoxyRepository()                      // linkKey: ['parentId'] 时是子表形态
@FoxyFilter.text('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')  // 物理列默认推导;别名列显式
class XxxRepository
    with RepositoryMixin, _XxxRepositoryMixin {}
```

规则与坑:

1. **filter 字段**:`@FoxyFilter.text/integer/decimal/boolean(name, {column, defaultValue})`。`column` 默认推导 = 名 → 实体字段 → 其 `@FoxyFullField` 列。**别名列(JOIN 列,如 `it.name`)必须显式 `column:`**,此时生成器强制你手写 `countXxxs`/`getBriefXxxs`(带 JOIN,见 `currency_type_repository.dart`)。
2. **手写查询条件的场景**:filter 语义复杂(如 DBC 表的 `WHERE SortName_lang_zhCN LIKE`),覆写 `_applyFilter(builder, filter)`(`quest_sort_repository.dart` 样板;涉及 `ParseUtil.escapeLike` 转义)。
3. **DBC 宽表**:混入 `DbcLocaleRepositoryMixin` 并 `@override String get dbcLocaleTableName => _table;` —— 生成器检测到后产出 `getXxxLocales` / `updateXxxLocales` 委托(16 语言读写)。
4. **`_table` 由生成 part 提供**(`const _table`),不要手写(构建期拒绝)。
5. **copy/create 的默认行**:生成器产出 `createXxx`(默认值行)和 `copyXxx`。需要"下一个自增 ID"时覆写,用 `nextMaxPlusOne(_table, 'ID')` + **越界抛 `IdExhaustedException`**(`quest_sort_repository._getNextId` 样板;参考 `BriefXxx` ID 上限,如 quest sort ≤32768)。
6. **子表(linkKey)**:`@FoxyRepository(linkKey: ['entry'])`。生成的子集合方法带关联键位置参数;`@FoxyLinkedListViewModel` 按「同关联键下最大+1」分配自增。多关联键(复合)走手写(参考 `player_create_info_*` 仓库)。
7. **写入前钩子**:`_beforeStore` / `_beforeUpdate` / `_beforeDestroy` 空实现,需要时覆写。

✅ **验证**:`dart run build_runner build` 后 `xxx_repository.g.dart` 生成;`flutter analyze` 无错误。别名列场景检查生成器是否要求手写方法(构建期报错提示时按提示补)。

---

## 步骤 3:ViewModel 层

位置:`packages/foxy/lib/feature/game_data/<domain>/view_model/`。List/Detail/LinkedList 三个注解分别对应页面。

### 3.1 List ViewModel(形态 A/B 都需要)

样板:`feature/game_data/quest/view_model/quest_sort_list_view_model.dart`(20 行):

```dart
@FoxyListViewModel()
class XxxListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _XxxListViewModelMixin {}
```

`@FoxyListViewModel` 生成:filter 控制器(从 `@FoxyFilter` 读)、`items/page/total/loading/submitting/errorMessage` 信号、`copy/destroy/paginate/reset/search`。**实体没有名称字段时,覆写 `_logActivity`** 给活动日志一个可读名(默认名称链 `name` → `*NameLangZhCN` → `titleLangZhCN` → `title` → `logTitle` → `comment`,链上全无时只有 key)。

### 3.2 Detail ViewModel(形态 A/B 都需要)

**决策:生成 or 手写?**

| 条件 | 做法 |
| --- | --- |
| 普通表(无 16 语言字段) | **生成**:`@FoxyDetailViewModel(...)` + `with FieldControllerMixin, _XxxDetailViewModelMixin`(样板 `feature/game_data/item/view_model/currency_type_detail_view_model.dart`) |
| DBC 宽表(步骤 1.4 的 16 语言) | **同样生成**:`@FoxyDetailViewModel(exclude: {...})` 排除非 `zhCN` 的 15 个语言字段(它们保留在 entity 中，由 `FoxyLocalePicker` 单独编辑)，并按需手写 `applyXxxLocales` 把编辑结果写回 `entity`(样板 `feature/game_data/quest/view_model/quest_sort_detail_view_model.dart`、`feature/game_data/spell/view_model/skill_line_detail_view_model.dart`) |

生成形态的注解参数(全部可选,按需声明):

```dart
@FoxyDetailViewModel(
  enums: {'type'},               // int/String 字段 → EnumFieldController
  flags: {'flags'},              // int 位标志 → FlagFieldController
  groups: {'stat'},              // int 动态组 → IntFieldControllerGroup
  exclude: {'field'},            // 不进表单的字段
)
```

规则:实体字段类型 → 控制器类型(`int`→`Int`、`double`→`Double`、`String` / `String?`→`String`、`bool`→`EnumFieldController<int>`);`enums/flags/groups` 相互排斥、一个字段只能属于一个;fallback 类型必须匹配字段类型。controller 的注册由生成器完成；手写部分只覆写需要的生成钩子。

动态整数列的枚举分支声明为 `IntegerEnumFieldSpec`,对应 `IntegerFieldEditor.enumValue`;页面把分组的 `enumController` 交给 `FoxyEnumPicker`。空值、fallback 和确认写回规则见[枚举字段与动态编辑器](codegen/usage.md#枚举字段与动态编辑器)。

生成骨架已提供 `entity/persistedKey/loading/submitting/errorMessage` 信号、`dispose()`、`initSignals({key})`、`persist()`、`_applyCandidate` / `_collectCandidate` 与 `_logActivity`(规则见 `doc/codegen/generators.md` §4)。手写只需覆写需要定制的钩子(如 `_collectCandidate`、`_logActivity`),DBC 宽表再加 locale 应用方法(如 `applySortNameLocales`)。

### 3.3 Linked List / Linked Detail VM(形态 B/D)

- 子表列表:样板 `feature/game_data/spell/view_model/skill_line_ability_linked_list_view_model.dart`:

```dart
@FoxyLinkedListViewModel(enums: {'acquireMethod'})
class XxxLinkedListViewModel
    with FieldControllerMixin, _XxxLinkedListViewModelMixin {}
```

- 一对一:样板 `feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart`(生成,要求实体恰好一个物理 key)。

✅ **验证**:build_runner 生成 `.g.dart`;`flutter analyze` 无错误。手写覆写的钩子靠 analyze + 页面联调验证。

---

## 步骤 4:页面层

位置:`packages/foxy/lib/feature/game_data/<domain>/page/<module>/`。**一个模块 = 一个目录**:

| 文件 | 作用 | 样板 |
| --- | --- | --- |
| `xxx_list_page.dart` | 路由页:标题 + 筛选 + 表格 + 分页 | `quest_sort_list_page.dart`(207 行内) |
| `xxx_detail_page.dart` | 路由页:标题 + `FoxyTab`(主表单 + 各子表 tab) | `skill_line_detail_page.dart` |
| `xxx_view.dart` | 主表单视图(详情页第一个 tab 的内容) | `skill_line_view.dart` |
| `xxx_<sub>_view.dart` | 每个子表 tab 一个视图(形态 B) | `skill_line_ability_view.dart`(linked list)、`creature_loot_template_view.dart` |

### 4.1 List page 要点(照抄样板)

- `@RoutePage() class XxxListPage extends StatefulWidget`;`initState` 调 `viewModel.initSignals()`;`dispose` 调 `viewModel.dispose()`。
- 结构:`FoxyListPageLayout(title: 'X列表', filters: _buildFilters(), onSearch: viewModel.search, onReset: viewModel.reset, child: SignalBuilder(builder: (_) => _buildTable()))`；`_buildTable()` 返回 `FoxyTableSection` 包 `FoxyDataTable<BriefXxxEntity>`。
- 表格列:`FoxyTableColumn.fixed(label, width, cell)` / `.flex`;长内容列注意 `min_table_column_width` lint 规则(列宽给足)。
- 交互三件套(参照 `skill_line_list_page.dart` 的 `_buildTable`、`_copy` 和 `_destroy`):
  - 点击「新增」按钮、双击行、右键「编辑」一律 → `_navigateToDetail(...)` 进入本模块详情页(**双入口模块作为独立列表页存在时同样如此,禁止弹 `FoxyFormDialog`**);
  - 右键 `FoxyContextMenu.showRecordActions(...)` → 编辑/复制/删除（删除项自动红色样式）；
  - 列表和子表复制前调用 `await DialogUtil.instance.confirmCopy()`，删除前调用 `await DialogUtil.instance.confirmDelete()`。返回 `false` 时立即退出，保留页面的 `mounted` 检查。成功后 `DialogUtil.instance.success(...)`,失败 `DialogUtil.instance.error('失败类型：${FoxyExceptions.message(error)}')` —— **错误一律阻塞模态,禁止 toast**(UI 一致性约定)。
- 导航:`GetIt.instance.get<RouterFacade>().navigateToDetail(route: XxxDetailRoute(key: key), parentMenu: RouterMenu.xxx)`。

### 4.2 Detail page 要点

```dart
@RoutePage()
class XxxDetailPage extends StatefulWidget {
  final int? xxxKey;   // 参数名 <模块>Key
  ...
}
```

- `initState` → `viewModel.initSignals(key: widget.xxxKey)`,异常包 `DialogUtil.instance.error('加载失败：…')`。
- 结构:`SignalBuilder` 包 `FoxyDetailPageLayout(title: 'X详情', recordKey: ..., recordName: ..., isNew: key == null, child: FoxyTab(...))`。`recordKey` 统一 `#id` 或复合键 `#a:b`；DBC 详情页 `recordName` 按 `zhCN` 非空优先、否则回退 `enUS` / 内部名。
- Tab 命名:所有详情页(含单 Tab 页)首个 Tab 统一 `Text('基本信息')`;带子表时 `contents: [XxxView(viewModel:), XxxSubView(key: ValueKey('sub-$id'), parentId: id)]`,`disabledIndexes: key == null ? {1,...} : {}`(未保存时禁用子表 tab,先存主表)。不要在详情页外层套 `SingleChildScrollView`。
- **新代码统一用 `didUpdateWidget` 里 `viewModel.setLinkKey(...)`**(比依赖 ValueKey 重建精确),同时保留 ValueKey 作为兜底。

### 4.3 表单视图要点

- 外层统一包 `FoxyDetailFormScope(viewModel:, loading:, submitting:, errorMessage:, onSave: _persist, child: ...)`，自动托管初始加载态（`FoxyLoadingIndicator`）、`Cmd/Ctrl+S` 快捷键、未保存离开拦截与底部保存/取消栏。
- 每个字段一个 `FoxyFormItem(label:, child:)`;按 4 列栅格 `Row(spacing: 8, children: [Expanded(...) x4])`,禁止跨列,不足 4 列用 `const Expanded(child: SizedBox())` 补齐（lint: `detail_form_layout`）;分组用 `FoxyFormSection`（首个主信息区块统一 `title: '基本信息'`）。
- 控件映射(不要用裸 Material 控件,注意 `no_readonly_in_view` 等 lint):

| 实体类型 | 控件 |
| --- | --- |
| int / double | `FoxyNumberInput<T>` |
| String / String? | `FoxyStringInput` |
| bool / 枚举 int | `FoxyEnumPicker<T>`(title 必填，placeholder 传字符串) |
| 位标志 int | `FoxyFlagPicker` |
| 外键引用 | `FoxyEntityPicker(delegate:)` |
| 16 语言 locale | `FoxyLocalePicker`(见 4.4) |

- placeholder **一律英文列名**;`Row/Column` 间距用 `spacing:` 参数,`SizedBox` 只做固定尺寸(CONVENTIONS.md UI 约定)。
- `_persist` 成功统一 `DialogUtil.instance.success('保存成功')`、失败 `DialogUtil.instance.error('保存失败：…')`。

### 4.4 FoxyLocalePicker(DBC 宽表)

样板 `feature/game_data/quest/page/quest_sort/quest_sort_view.dart`:`SignalBuilder(builder: (_) { FoxyLocalePicker(entry: persistedKey, controller: zhCN 字段, title: 'X本地化', placeholder: 'Name_lang_zhCN', delegate: XxxLocalePickerDelegates.xxx, onSaved: viewModel.applyNameLocales) })`。`entry` 来自 `persistedKey`,未保存时(entry == null)locale 编辑不可用。注意 `delegate` 必须集中声明在所属业务域的 `feature/game_data/<domain>/picker/<domain>_locale_picker_delegates.dart`（如 `QuestLocalePickerDelegates`）中,禁止在页面内直接实例化(由 lint `locale_picker_use_central_delegates` 守护,供功能目录生成器发现可编辑 locale 表)。

### 4.5 子表视图(linked list tab)

样板 `skill_line_ability_view.dart`:
`initSignals(linkKey: parentId)`;`didUpdateWidget` 里 `setLinkKey`;列表 `FoxyDataTable<BriefXxxEntity>` + 新增按钮;编辑用 `FoxyFormDialog`(不要裸 ShadDialog);行编辑表单照抄样板(字段与 4.3 控件映射一致);成功 `DialogUtil.instance.success` / 失败 `DialogUtil.instance.error`。注意:双入口模块**仅作为父详情页子 Tab 时**使用 `FoxyFormDialog`(或 `RouterFacade.pushDetail`),作为独立模块存在时必须进入专属详情页(见 4.1–4.3)。

✅ **验证**:`flutter analyze` 通过;运行 `flutter run -d <device>` 手动冒烟(见步骤 15)。

---

## 步骤 5:生成器构建(一次性)

```bash
cd packages/foxy
dart run build_runner build
```

这一次生成:全部新增 `.g.dart`(entity/repository/view_model)、`feature/agent/semantics/agent_field_semantics.g.dart`、`app/catalog/foxy_feature_catalog.g.dart` + **`app/router/router.gr.dart`**(auto_route 重生成)。不需要改 `build.yaml`(`generate_for` 通配已覆盖上述入口)。

改动注解后必须重跑;`flutter analyze` 会把 `InvalidGenerationSourceError` 钉到出错元素(修复文案见 `doc/codegen/usage.md` 常见错误表)。

✅ **验证**:命令退出码 0;`git status` 中 `.g.dart` 均已生成;`flutter analyze` 无错误。

---

## 步骤 6:DI 注册

文件:`packages/foxy/lib/feature/game_data/<domain>/<domain>_di.dart`（9 个业务域各一个，如 `quest/quest_di.dart`；`app/di/game_data_di.dart` 已汇总注册这 9 个域，新增模块不需要改它；其余装配在 `app/di/di.dart` 汇总的 `shared_di.dart`、`feature_di.dart`）。

修改点(全部显式注册,无自动扫描;照 `quest_di.dart` 中 quest_sort 的段落):

1. **import 区**(按字母序):新增 `package:foxy/feature/game_data/<domain>/repository/xxx_repository.dart`、`package:foxy/feature/game_data/<domain>/view_model/xxx_*_view_model.dart` 的 import。
2. **`register(GetIt getIt)` 里的 registerFactory**:每个模块 VM 一行(全局状态 VM 的 `registerSingleton` 在 `app/di/feature_di.dart` / `shared_di.dart`,新模块用不到):
   `getIt.registerFactory(() => XxxListViewModel());`
   `getIt.registerFactory(() => XxxDetailViewModel());`
   `getIt.registerFactory(() => XxxLinkedListViewModel());`(子表有才加)
3. **registerLazySingleton**:每个仓库一行:
   `getIt.registerLazySingleton(() => XxxRepository());`
4. **UseCase(仅跨表事务才需要,见步骤 12)**:同文件里 `getIt.registerLazySingleton(() => XxxUseCase(...))`。

✅ **验证**:`flutter analyze` 通过(GetIt 编译期不校验,靠冒烟)。漏注册会在运行时 `GetIt` 抛 `TypeNotRegisteredError`。

---

## 步骤 7:路由与菜单

### 7.1 router.dart

文件:`lib/app/router/router.dart`,按模块注释分组添加两个 AutoRoute:

```dart
/// Game Event
AutoRoute(page: GameEventListRoute.page),
AutoRoute(page: GameEventDetailRoute.page),
```

### 7.2 router_menu.dart

文件:`lib/app/router/router_menu.dart`,两处修改:

1. **enum 值**:`gameEvent(label: '世界事件列表', icon: LucideIcons.calendarDays)` —— **enum 顺序 = 侧边栏顺序**,插到语义相近的位置(参照现有排序)。label 格式 "X列表"(它同时是侧边栏与面包屑文本)。
2. **`route` getter 的 switch**:补一行 `RouterMenu.gameEvent => const GameEventListRoute(),`。

注意 `RouterMenu` 是**非叶子模块(有独立列表页)**才需要;纯子表模块(C/D 形态)不注册菜单,只注册路由(供 detail page 跳转/子表导航用 —— 子表通常没有独立 route,不用加)。

### 7.3 重新生成路由与功能目录

`dart run build_runner build`（同时更新 `app/router/router.gr.dart` 与 `app/catalog/foxy_feature_catalog.g.dart`；若 7.1/7.2 是在步骤 5 之后改的,必须重跑一次，否则 `router_menu_in_feature_catalog` lint 会报错）。

✅ **验证**:`app/router/router.gr.dart` 包含 `GameEventListRoute`；`app/catalog/foxy_feature_catalog.g.dart` 包含 `gameEvent`；`RouterMenu.gameEvent.route` 可用；`flutter analyze` 无错误。

---

## 步骤 8:特性迁移(features 种子)

### 8.1 新建迁移文件

`packages/foxy_core/lib/src/database/migration/migration_YYYYMMDDNNNN.dart`（日期 + 4 位序号），序号**严格大于**现有最大。确认方式：`ls packages/foxy_core/lib/src/database/migration/ | sort | tail -1`（取下一个序号，不要写死）；也用它确认迁移总数。样板 `migration_202608090000.dart`（features 种子，即下面的示例）：

```dart
import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202609030000 implements Migration {
  @override
  String get name => 'migration_202609030000';

  @override
  Future<void> migrate(Laconic laconic) async {
    await laconic.table('foxy.features').insert([
      {
        'name': '世界事件',
        'description': '管理节日与限时世界事件，配置事件时间、关联刷怪、物体与任务。',
        'icon': 'calendarDays',
        'router_menu': 'gameEvent',
        'category': 'database',        // 'database' 或 'dbc'(DBC 相关表用 'dbc')
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 55,              // 取现有最大 sort_order +1(当前 54,一批内递增)
      },
    ]);
  }
}
```

要点:

- `router_menu` 的值必须与 RouterMenu 枚举名**完全一致**(字符串),feature card 点击它导航。
- `icon` 是 icon map 的 key(见 8.3),**不能凭空造**。
- `sort_order`:取当前最大 +1;一批多个模块依次递增。
- 迁移是应用级功能**,必须插入**,否则模块进不了 dashboard/更多页/侧边栏(侧边栏主菜单由 RouterMenu 驱动,但 dashboard 卡片、更多页、搜索由 features 驱动)。

### 8.2 注册迁移

- `packages/foxy_core/lib/src/database/migration_runner.dart`:import + `migrations` 列表末尾追加实例(按时间序)。
- `packages/foxy_core/test/database/migration_runner_test.dart`：**迁移总数断言必须更新**（`hasLength(<总数>)`，多处；数量以文件实际为准），`containsAll` 列表加新迁移名。

### 8.3 图标注册（仅当使用新 icon）

`lib/feature/shell/page/component/foxy_feature_card.dart` 的 `_featureIconMap` 加一行 `'calendarDays': LucideIcons.calendarDays`。**优先复用 map 中已有 icon**（list/bookOpen/mapPin/…），用新 icon 才加 map。map 缺失时降级为 `circleAlert`，不崩但显示错误图标 —— 所以 8.1 与 8.3 必须一起做。

✅ **验证**:在 `packages/foxy_core` 跑 `dart test test/database/migration_runner_test.dart` 通过;在 `packages/foxy` 跑 `flutter analyze` 通过。

---

## 步骤 9:游戏数据常量与 game_data 测试(仅当模块引入游戏语义)

`packages/foxy_game/` 的 `definition.dart` 入口（实现位于 `lib/src/definition/`）存放游戏语义常量、标志位、枚举值与动态参数定义。应用的 DBC 表映射和多语言字段注册位于 `packages/foxy_core/lib/src/dbc/`（`dbc_definitions.dart`、`dbc_locale_fields.dart`）。**新增有游戏语义的常量时**:

1. 新建 `packages/foxy_game/lib/src/definition/xxx_constants.dart` 并加入 `packages/foxy_game/lib/definition.dart` 公开入口(样板 `skill_line_constants.dart` — 3.3.5a 的 AcquireMethod 枚举)。
2. 新建 `packages/foxy_game/test/definition/xxx_test.dart`,通过 `package:foxy_game/definition.dart` 验证**常量取值与 AzerothCore 3.3.5 服务端一致**(样板 `talent_test.dart`、`game_object_test.dart`)。实体、仓储或 DBC 注册表相关断言留在 `packages/foxy/test/contract/game_data/`。

判定:模块的 flag/enum 在页面或仓库中被解释(如 `SkillLineConstants.skillAcquireMethodOptions` 用于 `FoxyEnumPicker`)就必须进入 `foxy_game` 并添加测试;若字段只是**原样透传**(`int` 显示/编辑,不做语义解释),不需要。若页面中的 `FoxyEnumPicker` / `FoxyFlagPicker` 未使用 `*_view.dart` 中的编译期常量 `options`/`flags`（或为动态条件列），须在对应 Entity 字段声明 `@FoxyFieldMeaning` 并重跑 `build_runner`（由 `picker_field_requires_meaning` lint 守护）。此外，新物理表应在 `lib/app/catalog/table_display_names.dart` 登记中文显示名（供工作台活动日志与博学者目录共用）。

✅ **验证**:在 `packages/foxy_game` 跑 `dart test`;在 `packages/foxy` 跑 `flutter test test/contract/game_data/`。

---

## 步骤 10:DBC 表额外步骤(仅形态 F)

模块表是 `foxy.dbc_*` 时,除以上全部外还需:

1. `packages/foxy_core/lib/src/dbc/dbc_definitions.dart`:`DbcDefinitions` 注册表(文件名 `Xxx.dbc`、schema 格式串、字段清单)。**schema 必须与 warcrafty 的 DBC 结构一致**,否则导入导出报错。样板:同文件 `quest_sort` 条目(`format: 'nssss…'` 与字段数一一对应)。
2. `packages/foxy_core/lib/src/dbc/dbc_locale_fields.dart`:16 语言字段注册(`DbcLocaleFields.xxxName.tableName` / `.columnPrefix` / `.flagsColumn`)。样板:同文件 `questSortSortName`。
3. `packages/foxy/lib/feature/data_sync/repository/dbc_export_registry.dart`:导出注册(表名 → 导出任务,样板见 skill-line 提交 +35 行)。
4. 相关测试同步更新:
   - `packages/foxy/test/contract/codegen/dbc_entity_export_fields_test.dart`(新增表的导出字段断言)
   - `packages/foxy/test/feature/data_sync/worker/dbc_locale_field_codec_test.dart`(locale 编解码握手)
   - `packages/foxy/test/feature/data_sync/repository/dbc_definitions_test.dart`(DBC 注册表定义)
5. 实体/repository 形态:实体 `@FoxyFullEntity(table: 'foxy.dbc_xxx')`;repository 混入 `DbcLocaleRepositoryMixin`(步骤 2.3);detail VM 在 `@FoxyDetailViewModel` 中排除非 `zhCN` 语言字段并补 locale 应用方法(步骤 3.2);页面用 `FoxyLocalePicker`(步骤 4.4)。
6. `foxy.features` 种子的 `category: 'dbc'`。

✅ **验证**:三个 DBC 测试文件全绿;`flutter analyze` 通过。

---

## 步骤 11:picker 委托(仅当本模块被其他模块引用)

### 11.1 实体 picker 委托

若其他模块的表单要**选本模块的记录**,在所属业务域的 `feature/game_data/<domain>/picker/<domain>_entity_picker_delegates.dart`（如 `spell/picker/spell_entity_picker_delegates.dart`）的 `<Domain>EntityPickerDelegates` 加 static getter(样板:`SpellEntityPickerDelegates.skillLineCategory`,含 title/errorLabel/filters/columns/idOf/fetch/count)。然后**更新引用它的表单视图**(在对应 `page/<module>/` 的 `*_view.dart` 里把硬编码文本改为 picker)。

### 11.2 locale picker 委托

本模块有 16 语言字段且要在其他页面编辑时,在所属业务域的 `feature/game_data/<domain>/picker/<domain>_locale_picker_delegates.dart`（如 `spell/picker/spell_locale_picker_delegates.dart`）的 `<Domain>LocalePickerDelegates` 加 `_dbc(...)` 委托(样板:`SpellLocalePickerDelegates.dbcSkillLineDisplayName`,每个语言字段一个 delegate,引用仓库的 `getXxxLocales`/`updateXxxLocales`)。

✅ **验证**:`flutter analyze`;引用的页面冒烟选择成功。

---

## 步骤 12:跨表 UseCase(仅当需要)

单表 CRUD 不需要。跨表事务(如"创建 gossip 同时建 option"、"保存物品同步 Item.dbc")才建 UseCase:

1. `feature/game_data/<domain>/use_case/xxx_use_case.dart`（归入所属业务域的 `use_case/`，样板 `feature/game_data/item/use_case/save_item_template_use_case.dart`；注入 `DatabaseTransaction`，`CONVENTIONS.md` 说 UseCase 手写、事务合并 zone marker）。
2. 该业务域的 `<domain>_di.dart` 里 `registerLazySingleton` 注册。
3. 页面/VM 里经 GetIt 取用。

✅ **验证**:`flutter analyze`;行为测试(use case 有 `packages/foxy/test/feature/game_data/<domain>/use_case/*_test.dart` 先例时照抄)。

---

## 步骤 13:测试

### 必须更新的既有测试

| 文件 | 改什么 |
| --- | --- |
| `packages/foxy_core/test/database/migration_runner_test.dart` | 迁移总数(`hasLength` 多处断言)+ `containsAll` |
| (DBC 表)`packages/foxy/test/contract/codegen/dbc_entity_export_fields_test.dart` | 导出字段断言 |
| (DBC 表)`packages/foxy/test/feature/data_sync/worker/dbc_locale_field_codec_test.dart` | locale 字段断言 |

### 新增测试的判定

| 场景 | 新增 |
| --- | --- |
| 有游戏语义常量(步骤 9) | `packages/foxy_game/test/definition/xxx_test.dart`;应用使用行为在 `packages/foxy/test/contract/game_data/` |
| 复合键/特殊编辑语义(键值语义、编辑流程、查询构建) | `packages/foxy/test/contract/database_editing/xxx_database_editing_test.dart`(纯内存,不连库) |
| DBC 表 | 步骤 10 的三个测试 |
| 无以上特殊点 | **不强制**;但改动生成器/注解时必须加生成器套件测试(`packages/foxy_generator/test/`,见 `doc/codegen/extending.md`) |

✅ **验证**:

```bash
cd packages/foxy && flutter analyze && flutter test
cd packages/foxy_generator && dart test -j 1    # 只动了注解/生成器时才需要
```

---

## 步骤 14：文档与目录说明核对（最容易遗漏）

**模块结构变化后，同步核对文档与目录说明**：

### README.md

| 位置 | 内容 |
| --- | --- |
| 仓库结构与测试说明 | 新增或移动测试目录、子包或代码生成器时，同步被测职责与目录分类 |
| 文档索引 | `doc/` 列表加本清单链接（如有） |

### 统计命令

在 `packages/foxy` 下执行。文档只保留命令、不写死数字，需要时现跑现看：

```bash
# 生成物与手写文件规模
find lib/feature/game_data -name '*_entity.g.dart' | wc -l
find lib/feature/game_data -name '*_repository.g.dart' | wc -l
find lib/feature/game_data -name '*_view_model.g.dart' | wc -l
find lib/feature/game_data -name '*_entity.dart' | wc -l
# 路由与菜单
grep -c "AutoRoute(" lib/app/router/router.dart
grep -cE "^  [a-zA-Z]+\\(" lib/app/router/router_menu.dart  # enum 成员
# 依赖装配（app/di 汇总 + 9 个业务域的 <domain>_di）
grep -h "registerFactory(" lib/app/di/*.dart lib/feature/game_data/*/*_di.dart | wc -l
grep -h "registerLazySingleton(" lib/app/di/*.dart lib/feature/game_data/*/*_di.dart | wc -l
grep -h "registerSingleton(" lib/app/di/*.dart lib/feature/game_data/*/*_di.dart | wc -l
# 底座与游戏定义
ls ../foxy_core/lib/src/database/migration/*.dart | wc -l
ls ../foxy_core/lib/src/dbc/*.dart | wc -l
ls ../foxy_game/lib/src/definition/*.dart | wc -l
# 共用 UI 组件
rg --files lib/shared/ui -g '*.dart' | wc -l
```

以上命令用于核对本清单与 `doc/architecture.md` 的模块地图；`README.md`、`CONVENTIONS.md` 与本清单都**不写死易过期的模块计数** —— 只有生成器、子包、测试分类、`foxy_lint` 规则增删或约定本身变化时才需要同步更新它们。

### CHANGELOG.md + 版本

- CHANGELOG 没有独立的"未发布"段:发布准备时为本版本补 `## vX.Y.Z` 段,把本模块的变更写进去(发布流水线读最新一条版本段做 release notes);版本 bump 同在发布流程做,平时不动 `pubspec.yaml` 的 version。

✅ **验证**:路径已按现行目录核对（`grep` 无旧路径残留）;README 无过期计数(CONVENTIONS.md 不含数字)。

---

## 步骤 15:最终验收

```bash
cd packages/foxy
dart run build_runner build   # 幂等,应无新输出
flutter analyze
flutter test
flutter run -d windows   # 或 macos
```

手动冒烟清单(每项都要过):

- [ ] 侧边栏/dashboard/更多页出现新模块入口,图标正确,点击进入列表
- [ ] 列表:加载、筛选(每个 filter)、分页、双击开详情、右键菜单复制/删除(复制成功后 DB 出现新行;删除有确认)
- [ ] 详情(新建):主表单字段默认值正确;保存后 `persistedKey` 生效、子表 tab 解锁
- [ ] 详情(编辑):值回填、修改保存生效;取消不落库
- [ ] 子表(若有):新增/编辑/删除/复制;关联键自动填充
- [ ] locale 字段(若有):地球按钮编辑 16 语言,保存后 zhCN 列表列更新
- [ ] 活动日志表可见本模块操作(名称可读,不是裸 key)
- [ ] 老库升级(已有 foxy 元数据):迁移跑通且不丢数据;新库(bootstrap 向导):迁移全量跑通
- [ ] 刷新/退出重开:配置与状态不丢

提交(与仓库规范一致,comment 英文):

```bash
git add -A
git commit -m "feat(game-event): add game event management module"
```

---

## 附录 A:本清单与现有文档的分工

- `CONVENTIONS.md`:项目硬性约定(命名与结构、代码生成铁律、lint 规则、错误处理、UI 一致性、数据库层、测试、提交规范) —— **本文是它的展开执行版**。
- `doc/codegen/usage.md`:5 种模块形态的注解用法、推导规则、覆写点、常见构建期错误表 —— 写代码时逐条对照。
- `doc/codegen/README.md` / `generators.md` / `extending.md`:生成器内部实现与扩展 —— 改生成器时读;加普通模块不读。

## 附录 B:易漏点速查(排查"还以为做完了")

1. `migration_runner_test.dart` 的数量断言(步骤 8.2)—— 改迁移必改测试,否则 CI 红。
2. `router.gr.dart` / `foxy_feature_catalog.g.dart` 没重生成 —— 路由导航崩或触发 `router_menu_in_feature_catalog` lint。
3. `foxy_feature_card.dart` 图标 map 漏加 —— dashboard 卡片显示 `circleAlert` 占位图标。
4. `FoxyLocalePicker` 委托写在页面内而非所属业务域的 `<domain>_locale_picker_delegates.dart` —— 触发 `locale_picker_use_central_delegates` lint，且功能目录无法发现该 locale 表。
5. 实体 fromJson 委托 / with mixin / part 三件套 —— 缺一个,构建期报错提示到元素(修复表见 usage.md)。
6. 新实体忘记 `@FoxyBriefEntity()` —— 生成器报 `must declare @FoxyBriefEntity`。
7. `_logActivity` 名称链无命中 —— 复制/删除日志只有裸 key;给实体加名称字段或覆写 `_logActivity`。
8. DBC 模块忘了 `dbc_export_registry.dart` —— 导出列表漏表,用户导出的补丁不更新。
9. 子表没有 `didUpdateWidget` 的 `setLinkKey` —— 父页 key 变化后子表查询旧 key,数据错乱。
10. 新模块页面右上角按钮/字段 placeholder 用了中文而非英文列名 —— 违反 UI 约定(lint 只拦得住一部分)。
11. 复合键模块硬套生成 —— 工程量大;优先改造成 linkKey 子表,实在无法改造才走形态 E(手写,参考 `condition`)。
