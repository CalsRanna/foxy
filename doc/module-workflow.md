# 游戏数据模块开发清单

先选入口。普通单表按 **实体 → 仓库 → ViewModel → 页面 → 注册 → 生成 → 验收** 走一遍。第 4 节只看与本次改动有关的扩展。硬性规则见 [CONVENTIONS.md](../CONVENTIONS.md)。

命令均从**仓库根目录**执行。首次检出或依赖变动后，先执行 `(cd packages/foxy && flutter pub get)`。下文的实体、仓库、ViewModel 和页面路径均相对于 [packages/foxy/lib/feature/game_data/](../packages/foxy/lib/feature/game_data/) 下的业务域目录。

## 1. 按入口选择路径

每个入口按下表选主要参考。只给父页加子表时，跳过独立路由、菜单和功能卡片迁移。复合主键和只读选择器仓库按第 2 节补充对照。测试列说明已有用例的覆盖范围，新模块仍需验证自己的业务差异。

| 入口 | 主要参考实现 | 对照测试 |
| --- | --- | --- |
| 独立模块 | [页面文本](../packages/foxy/lib/feature/game_data/dialogue/page/page_text/)的列表、详情和主表单，按第 5 节注册 | [行主键](../packages/foxy/test/contract/game_data/page_text_game_data_test.dart) · [通用表单保存与离开拦截](../packages/foxy/test/shared/ui/form/foxy_detail_form_scope_test.dart) |
| 父页一对一子表 | [生物模板附加属性](../packages/foxy/lib/feature/game_data/creature/page/creature_template/creature_template_addon_view.dart)由父页传入 ViewModel，内嵌表单 | [按父键加载或创建的生成逻辑](../packages/foxy_generator/test/linked_detail_generator_test.dart) |
| 父页一对多子表 | [生物模板法术](../packages/foxy/lib/feature/game_data/creature/page/creature_template/creature_template_spell_view.dart)在父页内用弹窗编辑行 | [右键操作与取消删除](../packages/foxy/test/feature/game_data/creature/page/creature_template_spell_view_test.dart) · [旧键更新与切换父记录](../packages/foxy/test/contract/database_editing/creature_template_spell_database_editing_test.dart) |
| 同一张表有两个入口 | [商人独立页面](../packages/foxy/lib/feature/game_data/creature/page/npc_vendor/)与[生物模板中的商人](../packages/foxy/lib/feature/game_data/creature/page/creature_template/npc_vendor_view.dart)共用实体和仓库，保留已有注册 | [全局筛选与子表编辑](../packages/foxy/test/contract/database_editing/npc_vendor_database_editing_test.dart) · [子表菜单](../packages/foxy/test/feature/game_data/creature/page/npc_vendor_view_test.dart) |

先核对物理表名、完整主键、父子关联字段、所属域和已有代码。**主键标识一行，关联键决定父页查哪些行**。例如 `creature_template_spell` 用 `(CreatureID, Index)` 标识一行，父页只按 `creatureID` 查询。DBC 和复合主键都可叠加在上表的任一路径上。

例如商人表的 `npc_vendor.entry` 标识一组商品。生物默认使用同编号的商品列表，对话选项也可以指定独立的列表编号。保留按生物模板查询名称和关联子表的行为，避免将 `entry` 声明为指向 `creature_template.entry` 的固定引用。参见[对话选项引用测试](../packages/foxy/test/app/catalog/reference_graph_test.dart)。

## 2. 每张表实现一次数据层

- [ ] 在 `entity/xxx_entity.dart` 为**实体**声明 `@FoxyFullEntity()`，表名与推导结果不同时显式传 `table`。标记所有主键列 `@FoxyFullField(..., key: true)`，核对字段默认值。需要生成列表查询，或选择器使用 Brief 时，显式声明 `@FoxyBriefEntity()`，用 `@FoxyBriefField()` 覆盖全部主键和展示列。
- [ ] 在 `repository/xxx_repository.dart` 为**仓库**声明 `@FoxyRepository`，复用生成的 `_table`。只补充调用方需要的手写方法。筛选类型与实体列一致，例如整数 ID 用 `@FoxyFilter.integer('id')`。有 JOIN、别名列或特殊的编号分配规则时，按[覆写模式](codegen/usage.md#覆写模式)补充查询或写入方法。
- [ ] **只读选择器仓库**参考 [ZoneMusicRepository](../packages/foxy/lib/feature/game_data/reference/repository/zone_music_repository.dart)，用 `@FoxyRepository.picker()` 生成表名和筛选器，手写分页和计数。对照[仓库生成测试](../packages/foxy_generator/test/repository_generator_test.dart)中的 picker 用例。需要写入或编辑本地化字段时保留普通仓库。
- [ ] 在 `view_model/` 按下表实现 **ViewModel**。各层按[命名与结构约定](../CONVENTIONS.md#2-命名与结构)核对文件名、类名、`part`、mixin 和实体的 `fromJson` 委托。注解参数、控制器和覆写点查[生成器使用指南](codegen/usage.md)。

| 情况 | 做法 |
| --- | --- |
| 独立列表和详情 | 主表仓库用 `@FoxyRepository(listQuery: true)` 并声明至少一个 `@FoxyFilter`，配合 `@FoxyListViewModel` 和 `@FoxyDetailViewModel`。双入口表若需跨父记录查询，参考 [NpcVendorGlobalListViewModel](../packages/foxy/lib/feature/game_data/creature/view_model/npc_vendor_global_list_view_model.dart) |
| 复合主键 | 参考 [DisableEntity](../packages/foxy/lib/feature/game_data/rule/entity/disable_entity.dart) 和 [DisableDetailViewModel](../packages/foxy/lib/feature/game_data/rule/view_model/disable_detail_view_model.dart)。生成器从多个主键字段生成 `XxxKey`，列表、详情、路由和写入都传完整键。对照 [DisableKey 契约](../packages/foxy/test/contract/database_editing/step3_modules_database_editing_test.dart)和[复合键路由](../packages/foxy/test/app/router/route_resolver_test.dart) |
| 一对多，单个整数关联键 | 仓库的 `linkKey` 填实体主键字段的 **Dart 名**，如 `['creatureID']`。用 `@FoxyLinkedListViewModel` 生成分页和行编辑 |
| 一对一，父键就是子表唯一主键 | 仓库显式声明该 `linkKey`，手写 `createXxx(link)` 预填父键。用 `@FoxyLinkedDetailViewModel`。参考 [CreatureTemplateAddonRepository](../packages/foxy/lib/feature/game_data/creature/repository/creature_template_addon_repository.dart) |
| 一对多，多个关联字段 | 仓库可以生成多字段查询。手写关联列表行为，可用 `@FoxyDetailViewModel(skeleton: false)` 生成表单部分。参考 [出生物品仓库](../packages/foxy/lib/feature/game_data/world/repository/player_create_info_item_repository.dart) 与[对应 ViewModel](../packages/foxy/lib/feature/game_data/world/view_model/player_create_info_item_linked_list_view_model.dart) |

## 3. 按入口接入页面

### 独立模块

在业务域的 `page/<module>/` 下实现以下文件。

- [ ] 在 `xxx_list_page.dart` 顶层声明一个 [FoxyListModule 常量](codegen/usage.md#列表页声明)。指定 `RouterMenu.xxx`、主实体类型和按显示顺序排列的筛选消息引用（`FoxyFilterMessages.*`）。列表页与详情页使用相同的类名前缀。
- [ ] 在列表页用 `@RoutePage`、`FoxyListPageLayout`、`FoxyTableSection` 和 `FoxyDataTable`。筛选控件列表（`List<FoxyStringInput>`）直接写在 `filters`，或由同类方法用 `=> [...]`、`{ return [...]; }` 返回。文本用 `FoxyStringInput`，整数用 `FoxyIntFilterInput`，绑定 `onSubmitted`，`placeholder` 按顺序使用 `context.t.resolve(_module.filters.字段名)`，对应文案在 `filters.yaml` 以 `中文（column）` 格式维护。公共列表布局负责拆分标签和列名、编辑草稿以及展示已选条件。整数筛选默认将控制器的回退值视为空条件，若查询明确区分空值与回退值（如对话菜单 ID 为零），用 `includeFallback: true` 保留该条件。
- [ ] 新增、双击和右键编辑统一调用 `RouterFacade` 实例的 `navigateToDetail`，传 `parentMenu: _module.menu` 和 `route: XxxDetailRoute(xxxKey: key)`。独立列表不弹行编辑框。
- [ ] 在 `xxx_detail_page.dart` 用 `@RoutePage` 标记详情页，默认构造器接收一个可空的记录键参数 `int? xxxKey` 或 `XxxKey? xxxKey`。用它初始化详情 ViewModel。将 `viewModel.persistedKey.value` 直接传入 `FoxyDetailPageLayout.persistedKey`，新建时为 `null`。仅用 `recordKey` 显示格式化标识。布局内放 `FoxyTab`，首项为 `context.t.common.basicInfo`（基本信息）。
- [ ] 在 `xxx_view.dart` 用 `FoxyDetailFormScope` 托管加载、保存、取消和离开拦截。直接传入 `onSave: viewModel.persist`，由组件统一显示保存结果。表单占位文字用英文列名。控件与布局见 [UI 约定](../CONVENTIONS.md#6-状态管理与-ui)。

### 父页子表

- [ ] 在父模块的 `page/<parent>/` 下增加 `xxx_view.dart`，同步更新 `FoxyTab.tabs` 和 `contents`。主记录未保存时禁用子表。保存后用实际的 `persistedKey` 关联，避免使用尚未落库的输入值。
- [ ] 子表标题统一使用 `Text(context.t.tabs.xxx)`（词条维护在 `tabs.yaml`），内容直接传入持有业务 ViewModel 的子视图，不在外层套转发组件。核对生成的表名及父页回退，参考[生物模板法术路由测试](../packages/foxy/test/app/router/route_resolver_test.dart)。
- [ ] 子视图持有 ViewModel 时，初始化传 `linkKey`，父键变化时在 `didUpdateWidget` 调 `setLinkKey`。父页持有时由父页同步键并释放订阅，参考 [CreatureTemplateDetailPage](../packages/foxy/lib/feature/game_data/creature/page/creature_template/creature_template_detail_page.dart)。
- [ ] 一对一用内嵌表单。一对多用 `FoxyTableSection`，行编辑用 `FoxyFormDialog` 和它的 `saveActions`。复用复杂详情页时调用 `RouterFacade` 实例的 `pushDetail`，在 `onPopped` 中刷新。

### 两种入口共用

- [ ] 表格右键使用 `FoxyContextMenu.showRecordActions` 并传入忙碌状态。点击时确定主键，普通复制、删除在 `DialogUtil.instance.copyRecord` 或 `deleteRecord` 的回调内调用 ViewModel，参考[页面文本列表](../packages/foxy/lib/feature/game_data/dialogue/page/page_text/page_text_list_page.dart)。验证取消或确认时页面已卸载都不会写入，失败时显示阻塞弹窗。
- [ ] 由持有 ViewModel 的页面或视图负责初始化和释放。

## 4. 只处理命中的扩展

### DBC 映射与导出

- [ ] 显式声明 `@FoxyFullEntity(table: 'foxy.dbc_xxx')`。在 [DbcDefinitions](../packages/foxy_core/lib/src/dbc/dbc_definitions.dart) 核对 `dbc_xxx` 与 warcrafty schema 的映射，导出选择列表按该定义自动计数。核对[定义](../packages/foxy/test/feature/data_sync/repository/dbc_definitions_test.dart)和[导出字段](../packages/foxy/test/contract/codegen/dbc_entity_export_fields_test.dart)测试。
- [ ] **含多语言列时**，在 [DbcLocaleFields](../packages/foxy_core/lib/src/dbc/dbc_locale_fields.dart) 注册字段组。实体保留全部语言和 flags，仓库混入 `DbcLocaleRepositoryMixin` 并提供 `dbcLocaleTableName`。按 [QuestSortDetailViewModel](../packages/foxy/lib/feature/game_data/quest/view_model/quest_sort_detail_view_model.dart) 排除非 zhCN 控制器并回填弹窗结果。验证[语言字段编解码](../packages/foxy/test/feature/data_sync/worker/dbc_locale_field_codec_test.dart)。

### 其他扩展

- [ ] 使用**本地化选择器**时，将 `FoxyLocalePicker` 的委托放在所属域 `picker/<domain>_locale_picker_delegates.dart`，用已保存的键打开编辑。其他页面需要选择本表记录时，在 `picker/<domain>_entity_picker_delegates.dart` 提供委托并接入引用方。
- [ ] 将**枚举、标志或动态参数**的定义放在 [foxy_game](../packages/foxy_game/lib/src/definition/)，从 [definition.dart](../packages/foxy_game/lib/definition.dart) 导出并补[定义测试](../packages/foxy_game/test/definition/)。枚举和位标志选择器绑定的实体字段须声明 `@FoxyFieldMeaning`。合并常量前核对 AzerothCore 定义和实际调用方，确认用途、取值、筛选条件、显示名称和顺序一致。相同字段的固定选项与选择器复用同一份常量，参考 [CreatureTemplateMovementEntity](../packages/foxy/lib/feature/game_data/creature/entity/creature_template_movement_entity.dart)。语义随其他字段变化时用 `.conditional`。应用侧映射见 [game_data 契约测试](../packages/foxy/test/contract/game_data/)。
- [ ] **跨表写入**需要原子提交时，在业务域 `use_case/` 用 `DatabaseTransaction.execute()` 组织事务，验证失败回滚。参考 [CreateGossipMenuUseCase](../packages/foxy/lib/feature/game_data/dialogue/use_case/create_gossip_menu_use_case.dart) 和[对应测试](../packages/foxy/test/feature/game_data/dialogue/use_case/create_gossip_menu_use_case_test.dart)。

## 5. 完成注册

- [ ] 独立模块的主表直接使用菜单标题。仅对没有独立入口的新表，在 [TableDisplayNames](../packages/foxy/lib/app/catalog/table_display_names.dart) 用不含 schema 的表名登记 `FoxyMetadataTableMessages.…` 显示名（词条写入 `metadata/tables.yaml` 并重新生成）。
- [ ] 在所属业务域 `<domain>_di.dart` 中，页面和子表 ViewModel 用 `registerFactory`，仓库和 UseCase 用 `registerLazySingleton`。已有域由 [game_data_di.dart](../packages/foxy/lib/app/di/game_data_di.dart) 汇总。参考 [dialogue_di.dart](../packages/foxy/lib/feature/game_data/dialogue/dialogue_di.dart)。

**仅新增独立入口时**，再核对以下三项。纯子表直接进入第 6 节。

- [ ] 在 [router.dart](../packages/foxy/lib/app/router/router.dart) 为列表和详情分别注册 `AutoRoute`。在 [RouterMenu](../packages/foxy/lib/app/router/router_menu.dart) 添加 `xxx.module(...)` 和 `route` 分支，填写主表标题和说明（`FoxyMetadataMenuMessages.…` 常量，词条写入 `metadata/menu.yaml`）、未占用的图标 `icon` 和「更多」分组 `domain`。
- [ ] 列表页和详情页标题分别使用 `_module.menu.listTitle(context.t)`、`RouterMenu.xxx.detailTitle(context.t)`。生成的主表名决定分类，`foxy.dbc_*` 归为 `dbc`，其余归为 `database`。
- [ ] 验证模块在没有偏好记录时也能显示。新增入口无需向 `foxy.features` 插入记录。修改旧模块的默认文案只改 `RouterMenu.module` 和 i18n 词条，无需新增迁移。

## 6. 一次生成，统一验收

- [ ] 改动复合主键、特殊关联查询或行编辑行为时，补充[数据库编辑契约测试](../packages/foxy/test/contract/database_editing/)。改动注解定义或生成器时按[扩展指南](codegen/extending.md)补生成器测试。

手写输入和注册完成后，从仓库根目录依次执行。[`check.sh`](../check.sh) 统一检查排序、格式、静态分析和各包测试。[CI](../.github/workflows/ci.yml) 还会清理生成物后重新生成并比对差异。

```bash
(cd packages/foxy && dart run build_runner build)
git status --short
git diff --check
./check.sh
```

生成失败时先处理首条错误，按[常见错误与修复](codegen/usage.md#常见错误与修复)检查命名、注解和依赖，修正后再生成。仅在需要定位生成依赖问题时逐层排查。

- [ ] 核对实体选择器实际写回的表和列。固定引用用 `.reference`，随符号、类型或特殊值变化的引用用 `.conditional`，并测试各分支。分组查询、自定义委托和间接绑定需用契约或组件测试验证。若选择器只提供填写建议，先核对独立编号是否有效，例如 `npc_vendor.entry` 可以是独立商品列表编号。`item_enchantment_template.ench` 的目标取决于引用它的物品所用的列，不能仅凭当前行决定。
- [ ] 核对实体的 `@FoxyFieldMeaning` 与物理列名、标签和选项是否对应。新增条件分支类时，在 [游戏数据语义入口](../packages/foxy/lib/feature/game_data/semantics/game_data_field_semantics.dart) 导入所属域的分支定义。
- [ ] 检查**生成结果**中新增、修改和删除的文件。除各层 `.g.dart` 外，按改动核对 `router.gr.dart`、`route_resolver.routes.g.dart`、`foxy_feature_catalog.g.dart` 和 `game_data_field_semantics.<domain>.g.dart`。核对主表、筛选顺序、完整键及父页子 Tab 映射。相关产物随源码提交，禁止手改。
- [ ] 新增或调整界面时，按第 1 节选定的参考实现完成 [UI 视觉验收](../CONVENTIONS.md#ui-视觉验收)。
- [ ] 从「更多」打开**独立模块**，核对标题、分组和图标。固定并收藏后重新连接，检查侧边栏和工作台。验证筛选、分页、新建、编辑和取消。
- [ ] 确认**子表**在父记录首次保存后解锁，关联键正确回填，切换父记录后只显示对应的子记录。
- [ ] 保存后重读记录，检查活动日志中的记录名称。支持**复制或删除**时，分别验证确认和取消。涉及多语言时检查 zhCN 展示和其他语言的保留情况。
- [ ] 本地默认跳过**真实数据库集成测试**。涉及迁移、事务或 DBC 往返时，按 [README 测试说明](../README.md#测试)在一次性 MySQL 实例上验证。若需变更库表，在 [MigrationRunner](../packages/foxy_core/lib/src/database/migration_runner.dart) 按序注册迁移，并用 [MySQL 集成测试](../packages/foxy/test/integration/migration_runner_integration_test.dart) 覆盖新库初始化和已有库升级。
