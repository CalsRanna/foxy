# 项目一致性审计报告

> 状态：已完成 P0–P2 核心一致性治理（个别设计保留项保持未勾选供后续按需决策）
> 审计日期：2026-11-30
> 审计范围：整个 Dart pub workspace（`packages/foxy`、`foxy_agent`、`foxy_annotation`、`foxy_game_definition`、`foxy_game_file`、`foxy_generator`、`foxy_lint`、`foxy_widget`）、根配置、CI 工作流及项目文档

本文从**数据与业务语义、代码生成与建模、ViewModel 与 DI、异常处理、UI 与导航交互、跨包规范、CI / Lint / 架构护栏与文档**七个维度，系统整理当前仓库中存在的一致性问题，供后续逐项审核与排期治理。

---

## 优先级总览

| 优先级 | 定位 | 核心条目 |
| --- | --- | --- |
| **P0** | 影响正确性、用户可见故障或 CI 盲区 | `ci.yml` 漏测 `foxy_agent`；`FoxyExceptions.message()` 缺 `AgentException` 映射；`FeatureStateViewModel` 英文报错；5 个 `PlayerCreateInfo*` 子表 `destroy()` 漏发活动日志；`ConditionRepository.copyCondition` 静默返回；`emoteText` / `emoteTextData` 撞名；`dbc_import_dialog` / `icon_extract_dialog` 撑宽 480px 错误弹窗；`setLinkKey` 枚举 ID 误赋掩码字段 |
| **P1** | 系统性体验与行为拉齐 | 46 个子表 `FoxyDataTable` 缺 `loading` / `queryVersion`；42 个子表右键「删除」缺禁用态；`activity_sql_export_dialog` / `activity_log_detail` 弹窗违背规范；7 个 DBC Detail VM 活动日志 `module` 割裂 + 展示层缺 11 个模块标签；65 处 `copy*` 丢弃 `store*` 返回值；`FindFoxyFeatureTool` 漏配 21 个模块；多语言写入缺活动日志；`loot_template` 同族模型漂移 |
| **P2** | 护栏加固、跨包统一与文档同步 | `layer_dependencies_test.dart` 扩充并解开 `router <-> widget` 环；8 包 `analysis_options.yaml` 与 `foxy_lint` 策略统一；48 个列表筛选 `placeholder` 与冒号标点统一；清理 24 处死 `ignore` 注释与空目录；刷新 `CONVENTIONS.md` / `doc/codegen/` / `doc/module-workflow.md` |

---

## 一、数据写入、事务与活动日志一致性

- [x] **[P0] 5 个 `PlayerCreateInfo*LinkedListViewModel` 的 `destroy()` 漏发活动日志**
  - **位置**：
    - `packages/foxy/lib/view_model/player_create_info_action_linked_list_view_model.dart:66-91`
    - `packages/foxy/lib/view_model/player_create_info_cast_spell_linked_list_view_model.dart:63-88`
    - `packages/foxy/lib/view_model/player_create_info_item_linked_list_view_model.dart:61-86`
    - `packages/foxy/lib/view_model/player_create_info_skill_linked_list_view_model.dart:61-86`
    - `packages/foxy/lib/view_model/player_create_info_spell_custom_linked_list_view_model.dart:64-89`
  - **现状**：5 个文件的 `destroy()` 均包裹了 `EntityWrittenEvent.capture(...)`，但删除完成后均未调用 `_logActivity` / `EntityWrittenEvent.publish`（同文件 `persist()` 均有调用）。
  - **建议**：在 5 个 `destroy()` 成功分支补齐活动日志发布，并补充行为测试防回归。

- [x] **[P1] 数据库 `*_locale` 多语言表写入未接入活动日志**
  - **位置**：`packages/foxy/lib/use_case/locale/apply_database_locale_changes_use_case.dart:8-26`、`packages/foxy/lib/widget/picker/delegate/foxy_locale_picker_delegates.dart:264-308, 686-729`
  - **现状**：虽通过 `DatabaseTransaction` 包裹删/改/增，但全程未调用 `EntityWrittenEvent.capture` 与 `EntityWrittenEvent.publish`，导致所有数据库多语言表修改在工作台不可见、无法导出 SQL 或撤销。
  - **建议**：在用例层统一捕获行变更并发布 `EntityWrittenEvent`（或在文档中明确多语言修改是否纳入活动日志）。

- [x] **[P1] DBC 宽表多语言写入既无事务、无行变更捕获，也无活动日志**
  - **位置**：`packages/foxy/lib/repository/dbc_locale_repository_mixin.dart:51-60`、`packages/foxy/lib/widget/picker/delegate/foxy_locale_picker_delegates.dart:735-964`
  - **现状**：`storeDbcLocaleField` 先执行 `_ensureRecordExists(id)` 再直接 `laconic.table(...).update(update)`，未走 `DatabaseTransaction`、`trackActivityWrite` 和 `prepareWriteJson`，全部调用点也未发布 `EntityWrittenEvent`。
  - **建议**：纳入事务与 `trackActivityWrite`，与常规表更新保持一致。

- [x] **[P1] 7 个 DBC 模块的 `ActivityLogEntity.module` 命名在 Detail 与 List 之间割裂，且展示层缺 11 个模块标签**
  - **位置**：
    - Detail VM 手写去掉了 `dbc_` 前缀（而同模块生成的 List VM 为 `dbc_*`）：
      - `packages/foxy/lib/view_model/achievement_detail_view_model.dart:168-176`（`'achievement'` vs `'dbc_achievement'`）
      - `packages/foxy/lib/view_model/area_table_detail_view_model.dart:97-105`（`'area_table'` vs `'dbc_area_table'`）
      - `packages/foxy/lib/view_model/quest_info_detail_view_model.dart:72-80`（`'quest_info'` vs `'dbc_quest_info'`）
      - `packages/foxy/lib/view_model/quest_sort_detail_view_model.dart:72-80`（`'quest_sort'` vs `'dbc_quest_sort'`）
      - `packages/foxy/lib/view_model/skill_line_detail_view_model.dart:162-170`（`'skill_line'` vs `'dbc_skill_line'`）
      - `packages/foxy/lib/view_model/spell_detail_view_model.dart:1093-1101`（`'spell'` vs `'dbc_spell'`）
      - `packages/foxy/lib/view_model/spell_item_enchantment_detail_view_model.dart:97-108`（`'spell_item_enchantment'` vs `'dbc_spell_item_enchantment'`）
    - 展示层映射：`packages/foxy/lib/page/dashboard/component/activity_log_presentation.dart:93-197`
  - **现状**：`_tableLabels` 被迫维护带/不带 `dbc_` 两套 key；同时漏配以下 **11 个**实际会写入活动日志的模块名：`achievement_reward`、`creature_template_model`、`creature_template_movement`、`dbc_achievement_criteria`、`dbc_emotes_text_data`、`dbc_skill_race_class_info`、`quest_details`、`spell_enchant_proc_data`、`spell_group_stack_rules`、`spell_proc`、`trainer`。
  - **建议**：统一 7 个 Detail VM 使用 `dbc_*` 模块名，补全 `_tableLabels`（可考虑加测试自动核对全部注册实体与 `_tableLabels` 的覆盖率）。

- [x] **[P2] 活动日志 `copy` 语义、`entityName` 格式及嵌套捕获不一致**
  - **位置**：
    - `packages/foxy/lib/view_model/creature_text_linked_list_view_model.dart:48-59`：生成器在 `copy` 日志中统一记录源 key，此处记录的是新 `copiedKey`。
    - `packages/foxy/lib/view_model/gossip_menu_option_linked_list_view_model.dart:271-279` vs `packages/foxy/lib/use_case/gossip_menu/save_gossip_menu_option_use_case.dart:89-90` & `destroy_gossip_menu_option_use_case.dart:39`：`entityName` 分别为 `key.toString()` 与 `'GossipMenuOption ${menuId}/${optionId}'`。
    - `packages/foxy/lib/view_model/gossip_menu_detail_view_model.dart:63, 91` vs `packages/foxy/lib/use_case/gossip_menu/create_gossip_menu_use_case.dart:34`：外层与用例层冗余嵌套了两层 `EntityWrittenEvent.capture`。
  - **建议**：拉齐 `copy` 源 key 与 `entityName` 格式，去除多余嵌套捕获。

- [x] **[P2] 跨表同步与级联删除边界不统一**
  - **位置**：
    - `packages/foxy/lib/repository/item_template_repository.dart:69-72, 127-146, 173-207`：在 Repository 内部直接通过 `GetIt.instance.get<DbcItemRepository>()` 跨表同步 `foxy.dbc_item`（best-effort、不入事务），与“Repository 保持单物理表边界、跨表通过 UseCase 编排”的约定不一致。
    - `packages/foxy/lib/use_case/gossip_menu/save_npc_text_use_case.dart` 与 `destroy_npc_text_use_case.dart`（已在 `di.dart:894-908` 注册）全库零调用，`NpcText` 编辑与删除直接走生成仓储，不清理 `npc_text_locale`。
    - `packages/foxy/lib/repository/gossip_menu_option_locale_repository.dart:15-41` 的 `copyGossipMenuOptionLocales` 全库零调用，且第 32 行直接 `laconic.table(_table).insert(jsons)` 绕过 `trackActivityWrite` / `prepareWriteJson`；`GossipMenuOptionLinkedListViewModel.copy()` 只复制主表不复制 locale，与 `DestroyGossipMenuOptionUseCase` 级联删除 locale 不对称。
  - **建议**：明确各模块是否级联清理/复制 `*_locale`，清理未接入的孤儿用例与孤儿方法或完成接入。

---

## 二、Repository、实体建模与代码生成一致性

- [x] **[P0] `ConditionRepository.copyCondition` 源记录不存在时静默返回**
  - **位置**：`packages/foxy/lib/repository/condition_repository.dart:31-45`
  - **现状**：第 34 行 `if (source == null) return key;`，其余所有仓储（无论生成或手写）在 `source == null` 时均抛出 `RecordNotFoundException`。静默返回会导致上层误判复制成功并记录虚假的 `copy` 活动日志。
  - **建议**：改为抛出 `RecordNotFoundException`。

- [x] **[P0] `PlayerCreateInfoCastSpellRepository.destroy` 遗漏 `binaryKeyColumns`**
  - **位置**：`packages/foxy/lib/repository/player_create_info_cast_spell_repository.dart:49-53, 114-122, 135-143`
  - **现状**：`updatePlayerCreateInfoCastSpell` 传了 `binaryKeyColumns: const {'note'}`，但同文件 `destroyPlayerCreateInfoCastSpell` 漏传，在大小写不敏感 collation 下删前快照读取可能错行；另 `storePlayerCreateInfoCastSpell` 未调用 `prepareWriteJson`。
  - **建议**：为 `destroy` 补齐 `binaryKeyColumns: const {'note'}`，为 `store` 补齐 `prepareWriteJson`。

- [x] **[P1] 65 个手写/覆写单 `int` 主键的 `copy*` 丢弃 `store*` 返回值**
  - **位置**：24 个 `@override copy*`（如 `creature_template_repository.dart:16-26`、`item_template_repository.dart:22-32`、`quest_template_repository.dart:16-24`、`spell_repository.dart`、`npc_text_repository.dart`、`page_text_repository.dart`、`broadcast_text_repository.dart`、`game_object_template_repository.dart`、`game_event_repository.dart`、`pool_template_repository.dart`、`trainer_repository.dart`、`talent_repository.dart` 等）+ 41 个非 `@override` 手写 `copy*`（如 `achievement_category_repository.dart`、`char_title_repository.dart`、`mail_template_repository.dart` 等）。
  - **现状**：普遍写成 `await storeXxx(copied); return copied.id;`（或 `copied.entry`），在发生重复键重试并重新分配主键时，会吞掉 `store*` 返回的真实主键（生成器 `RepositoryEmitter._emitCopy` 已正确写成 `return storeXxx(copied);`）。同时不少主表仓库对 `copy*` / `create*` / `get*s()` 的 `@override` 本身是冗余手写覆写（如 `getCreatureTemplates()` / `getQuestTemplates()` / `getItemTemplates()` 还丢掉了生成器自动附带的 `.orderBy(...)`）。
  - **建议**：直接移除可完全由生成器替代的冗余覆写；需保留手写逻辑的 `copy*` 统一改为 `return storeXxx(copied);`。

- [x] **[P1] 12 个 `*_loot_template` 同族实体与 ViewModel 建模漂移**
  - **位置**：
    - `packages/foxy/lib/entity/creature_loot_template_entity.dart:17, 21, 25, 41`：声明 4 列复合主键 `['Entry', 'Item', 'Reference', 'GroupId']`，其余 11 个 `*_loot_template_entity.dart` 为 2 列主键 `['Entry', 'Item']`。
    - `packages/foxy/lib/entity/spell_loot_template_entity.dart:8-11, 32`：`questRequired` 类型为 `int`（其余 11 个均为 `bool`）；Brief 扩展字段命名为 `localeName`/`quality`/`icon`（其余 11 个均为 `itemLocaleName`/`itemQuality`/`itemIcon`）；且缺失 `@FoxyFieldMeaning` 语义注解。
    - `packages/foxy/lib/view_model/reference_loot_template_detail_view_model.dart:14`：标注 `@FoxyDetailViewModel()` 漏写了 `flags: {'lootMode'}`（其余 11 个 loot_template VM 均已声明），导致 `.g.dart:25` 生成 `IntFieldController` 而非 `FlagFieldController`。
  - **建议**：核对 AzerothCore 物理表主键与字段语义，补齐 `reference_loot_template` 的 `flags: {'lootMode'}`，拉齐 `spell_loot_template` 的字段类型、命名与语义注解。

- [ ] **[P2] 代码生成覆写与 Locale 仓储命名不统一**
  - **位置**：
    - `packages/foxy/lib/repository/item_bag_family_repository.dart`、`item_limit_category_repository.dart`、`totem_category_repository.dart`：标准 DBC 单主键表却未标注 `@FoxyRepository()`，手写查询与 locale 方法（同类 DBC 辅助表如 `achievement_category_repository.dart` 等均使用 `@FoxyRepository()`）。
    - `packages/foxy/lib/repository/skill_line_repository.dart:60-77`、`skill_line_category_repository.dart:48-59`：已有 `@FoxyRepository()` 生成完全一致的 `get*Locales`/`save*Locales`，仍冗余手写 `@override`。
    - DBC locale 方法名为 `save*Locales`（在 `packages/foxy_lint/lib/rules/repository_no_save.dart:64-66` 特批豁免），与全库禁止 Repository 暴露 `save*` 前缀的规则冲突。
    - 12 个数据库 `*_locale_repository.dart` 接口签名风格不一（如 `creature_template_locale_repository.dart:14` 用 `{required int entry}`、`quest_template_locale_repository.dart:18` 用 `{int id = 0}`、`gossip_menu_option_locale_repository.dart:43` 用 `{int menuId = 0}`）。
    - `packages/foxy/lib/view_model/player_create_info_cast_spell_linked_list_view_model.dart:16` 未像同家族其余 4 个及 `creature_text_linked_list_view_model.dart:16` 一样显式声明 `skeleton: false`。
  - **建议**：能收口到 `@FoxyRepository()` 的尽量迁移并删除冗余覆写，统一 `*_locale_repository` 方法签名约定。

---

## 三、ViewModel 生命周期、状态管理与 DI 一致性

- [x] **[P0] 2 个 `PlayerCreateInfo*` 子表 `setLinkKey()` 将枚举 ID 错赋给位掩码字段**
  - **位置**：
    - `packages/foxy/lib/view_model/player_create_info_skill_linked_list_view_model.dart:173`：`PlayerCreateInfoSkillEntity(raceMask: link.race, classMask: link.class_)`
    - `packages/foxy/lib/view_model/player_create_info_spell_custom_linked_list_view_model.dart:179-182`：`PlayerCreateInfoSpellCustomEntity(raceMask: link.race, classMask: link.class_)`
  - **现状**：直接把 `race`/`class_` 枚举 ID 传给 `raceMask`/`classMask`，未经 `PlayerCreateInfoConstants.raceBit`/`classBit` 转换（对比 `PlayerCreateInfoCastSpellLinkedListViewModel:176` 使用了 `const PlayerCreateInfoCastSpellEntity()`）。
  - **建议**：统一占位实体的初始化方式（使用常量空实体或正确转换为位掩码）。

- [x] **[P1] 重复键重分配后的 `storedKey` 未回写至 `entity` 与主键输入框**
  - **位置**：
    - `packages/foxy/lib/view_model/creature_template_detail_view_model.dart:57-64`
    - `packages/foxy/lib/view_model/spell_detail_view_model.dart:634-641`
  - **现状**：手写/覆写 `persist()` 仅更新了 `persistedKey.value = storedKey`，未像 `FormEmitter._emitPersist`（`packages/foxy_generator/lib/src/form_emitter.dart:258-271`）同步更新 `candidate`、`entity.value` 与主键 Controller。发生重复键重试后，界面和活动日志会保留旧 ID。
  - **建议**：按生成器标准同步回写 `storedKey`。

- [x] **[P1] 4 个独立掉落 Detail VM 将 `_collectCandidate()` 置于 `try` 块之外**
  - **位置**：
    - `packages/foxy/lib/view_model/disenchant_loot_template_detail_view_model.dart:32`
    - `packages/foxy/lib/view_model/fishing_loot_template_detail_view_model.dart:32`
    - `packages/foxy/lib/view_model/mail_loot_template_detail_view_model.dart:32`
    - `packages/foxy/lib/view_model/reference_loot_template_detail_view_model.dart:31`
  - **现状**：这 4 个 VM 冗余覆写了几乎与生成器相同的 `persist()`，但把 `_collectCandidate()` 放到了 `try` 外面，导致非法数字输入抛出 `FormatException` 时不写入 `errorMessage.value`。
  - **建议**：删除冗余覆写（或将 `_collectCandidate()` 移回 `try` 内）。

- [x] **[P1] 5 个 `PlayerCreateInfo*LinkedListViewModel` 的 `_refresh()` 异常处理偏离约定**
  - **位置**：`player_create_info_{action,cast_spell,item,skill,spell_custom}_linked_list_view_model.dart`（行号约 205-219）
  - **现状**：`_refresh()` 在 `catch` 中直接 `rethrow` 且未调用 `LoggerUtil.instance.e`，与生成器 `LinkedListEmitter._refresh`、`CreatureTextLinkedListViewModel._refresh`、`GossipMenuOptionLinkedListViewModel._refresh` 记录日志、写 `refreshError` 并吞错的行为不一致。
  - **建议**：统一为写入 `refreshError` + 记录日志（或抽共用基类/生成器支持）。

- [x] **[P1] Listener 重复注册、空指针与状态清理缺陷**
  - **位置**：
    - `packages/foxy/lib/view_model/condition_detail_view_model.dart:103-109`、`smart_script_detail_view_model.dart:59-62`、`game_object_template_detail_view_model.dart:60`、`more_read_view_model.dart:24`：`initSignals()` 无条件 `addListener`，多次初始化会重复注册且 `dispose()` 仅移除一次；其中 `GameObjectTemplateDetailViewModel` 还缺 `_afterApplyCandidate`，默认 `type == 0` 时未触发 `_refreshDataFieldEditors()`。
    - `packages/foxy/lib/view_model/spell_detail_view_model.dart:582-584, 875, 1106-1121`：`_wireEffectSignals` 用匿名闭包 `addListener` 未在 `dispose()` 显式移除；`_collectCandidate()` 使用 `entity.value!.copyWith(...)`（同类 `AreaTableDetailViewModel:70`、`QuestInfoDetailViewModel:64`、`QuestSortDetailViewModel:64`、`SkillLineDetailViewModel:146`、`SpellItemEnchantmentDetailViewModel:69` 均存在加载失败后空指针崩溃风险）。
    - `packages/foxy/lib/view_model/gossip_menu_detail_view_model.dart:41-48`：加载已有记录时未重置 `_reservedTextId = null`。
    - `packages/foxy/lib/view_model/dashboard_read_view_model.dart:33-36`：`dispose()` 取消 `_activitySub` 后未置 `null`。
  - **建议**：为监听器注册增加幂等保护或移至构造函数，消除 `entity.value!` 强解包。

- [x] **[P2] Signal 暴露风格与 DI 生命周期划分不统一**
  - **位置**：
    - `packages/foxy/lib/use_case/agent/agent_provider_config_use_case.dart:17, 21`：作为 UseCase 持有响应式 UI 状态并暴露 `ReadonlySignal`；`packages/foxy/lib/view_model/agent_view_model.dart:55, 64, 95-97` 混用公开可写 `Signal`、`ReadonlySignal`、`computed` 和普通 getter；其余 150+ VM 统一暴露公开可写 `Signal<T>`。
    - 派生状态写法分裂：`FeatureStateViewModel:15-21` / `AgentViewModel:55` 用 `computed(...)`，`SetupStatusViewModel:62-77` / `DbcImportWorkflowViewModel:31-45` / `DbcExportWorkflowViewModel:32-46` 用普通 Dart getter。
    - `packages/foxy/lib/di.dart:383-384, 432-434, 813-911`：无状态 UseCase 混用 `registerLazySingleton`（2 个）与 `registerFactory`（9 个）；导入工作流 VM 为 `registerSingleton`，同类导出工作流 VM 为 `registerFactory`（切页会丢失状态）。
  - **建议**：统一无状态 UseCase 注册策略与工作流 VM 生命周期约定，在 `CONVENTIONS.md` 中写明边界。

---

## 四、异常处理与错误文案映射一致性

- [x] **[P0] `FoxyExceptions.message()` 遗漏跨包异常映射（违背 `foxy_agent` 约定）**
  - **位置**：`packages/foxy/lib/exception/foxy_exceptions.dart:58-82`、`packages/foxy_agent/lib/src/agent_exception.dart:3-28`、`packages/foxy/lib/view_model/agent_view_model.dart:210, 223`
  - **现状**：`foxy_agent` 明确约定由主应用按异常类型映射为中文用户文案，`AgentViewModel` 也调用了 `FoxyExceptions.message(error)`，但 `FoxyExceptions.message()` 完全未匹配 `AgentException` / `AgentHttpException`（也未映射 `DbcFileException`），直接落入 `_ => '$error'` 向用户暴露英文原文 `'AgentException: Provider returned HTTP ...'`。此外 `AgentException.toString()`（L12）硬编码 `'AgentException: $message'`，子类 `AgentHttpException` 未覆写，导致 `toString()` 丢失子类名。
  - **建议**：在 `FoxyExceptions.message()` 补全 `AgentException` / `AgentHttpException` / `DbcFileException` 映射，并将 `AgentException.toString()` 改为 `'$runtimeType: $message'`。

- [x] **[P0] `FeatureStateViewModel` 绕过 `FoxyExceptions.message()` 直接输出英文原始错误**
  - **位置**：`packages/foxy/lib/view_model/feature_state_view_model.dart:46, 82, 109`
  - **现状**：直接赋值 `'Failed to load feature modules: $error'` 等英文错误给 `errorMessage.value`，违反 `CONVENTIONS.md §5`（UI 错误唯一入口为 `FoxyExceptions.message`）。
  - **建议**：改用 `FoxyExceptions.message(error)` 统一映射。

- [x] **[P1] `FoxyExceptions.message()` 缺少常见 `LaconicException` 映射，且死锁码判断未收口**
  - **位置**：`packages/foxy/lib/exception/foxy_exceptions.dart:58-82`、`packages/foxy/lib/infrastructure/database/activity_row_write.dart:101-102`
  - **现状**：数据库常见错误（死锁 1213、锁超时 1205、外键约束 1451/1452、字段超长 1406、数值越界 1264、连接断开等）均直出原始英文驱动异常；`ActivityRowWrite._readRow` 直接硬编码 `error.code == '1213' || error.code == '1205'` 且未校验 `error.driver == 'mysql'`。
  - **建议**：将 MySQL 错误码判定收口到 `MysqlErrorUtil`，并在 `FoxyExceptions.message()` 中为高频数据库异常提供中文提示。

- [x] **[P1] 业务层与纯 Dart 底层包的异常抛出策略分裂**
  - **位置**：
    - `packages/foxy/lib/view_model/condition_detail_view_model.dart:345, 352, 358, 378`：业务校验抛 `ArgumentError` 而非 `ValidationException`。
    - `packages/foxy/lib/use_case/dbc/import_dbc_use_case.dart:51, 58`、`export_dbc_use_case.dart:44, 51`（L44 抛 `ArgumentError`，L51 抛 `ValidationException`）、`mpq_export_use_case.dart:55`、`combined_export_use_case.dart:65, 73`、`extract_game_icons_use_case.dart:97, 104`：目录/前置业务校验混抛 `ArgumentError` / `FileSystemException` / `ValidationException`。
    - `packages/foxy_game_file/lib/src/`：`dbc_file_reader.dart` / `dbc_header_guard.dart` 抛英文 `DbcFileException`；`dbc_file_writer.dart:44, 97, 151, 168, 191, 197, 265` 抛 `FormatException` / `FileSystemException`；`game_mpq_source.dart:45` 透传第三方 `MpqCorruptException`；`game_icon_extractor.dart:75, 92, 97, 126, 160, 342, 352-355, 379` 与 `mpq_file_packer.dart:45` 则在纯 Dart 底层包中直接硬编码中文面向用户错误/进度文案。
  - **建议**：主应用业务校验统一抛 `ValidationException`；评估 `foxy_game_file` 是否统一异常类型与英文技术消息，由 `foxy` 映射中文文案。

---

## 五、UI、对话框、表格、表单与导航一致性

### 5.1 对话框与错误反馈

- [x] **[P0] 2 个任务弹窗外层固定 720px 宽，撑破了 480px 错误弹窗约束**
  - **位置**：`packages/foxy/lib/page/setting/dbc_import_dialog.dart:28-29, 97-103`、`packages/foxy/lib/page/setting/icon_extract_dialog.dart:28-29, 96-102`
  - **现状**：`SignalBuilder` 外层包裹 `SizedBox(width: DialogUtil.width)`（720px），当任务失败返回 `DialogUtil.errorDialog(...)`（约定固定 480px）时被强制拉伸到 720px。同时 `icon_extract_dialog.dart:32-40` 在 `!_ready.value` 阶段漏了 `PopScope(canPop: false)`（同构的 `dbc_import_dialog.dart:33-42` 有保护）。
  - **建议**：将 `SizedBox(width: DialogUtil.width)` 移到非错误态分支内，为 `icon_extract_dialog.dart` 补齐 `PopScope(canPop: false)`。

- [x] **[P1] `activity_sql_export_dialog.dart` 与 `activity_log_detail.dart` 违背多项对话框规范**
  - **位置**：
    - `packages/foxy/lib/page/dashboard/component/activity_sql_export_dialog.dart:29, 43-46, 53-69, 78-79, 94-111, 200, 231`
    - `packages/foxy/lib/page/dashboard/component/activity_log_detail.dart:69-89`
  - **现状**：
    1. `activity_sql_export_dialog.dart` 用 `_error` + `_buildErrorBox` 渲染红色内联错误框（违反 `CONVENTIONS.md §6` 禁止对话框内联错误，且同文件 `_saveSqlFile` 第 231 行走 `DialogUtil.instance.error`）；
    2. 手写 `BoxConstraints(maxWidth: 760, maxHeight: ... * 0.85)` 绕过 `DialogUtil.constraints(context)`；
    3. 上述两个弹窗的 `actions` 均为 `[主操作..., Spacer(), 关闭]`，与全库「取消/关闭在左、主操作在右」相反。
  - **建议**：错误改走阻塞模态或明确说明特例；宽度收口至 `DialogUtil.constraints`；按钮顺序统一为关闭在左、主操作在右。

- [x] **[P1] `DialogUtil.instance.alert` 宽度、多语言弹窗反馈与禁用态细节不一致**
  - **位置**：
    - `packages/foxy/lib/widget/dialog/dialog_util.dart:77`：`alert` 使用 720px `constraints(context)` 且缺 `actionsMainAxisSize: MainAxisSize.max`，而 `confirm`（L105-106）和 `errorDialog`（L222-223）均用 480px `compactConstraints(context)`。
    - `packages/foxy/lib/widget/picker/locale/database_locale_editor.dart:124, 318-321` 与 `dbc_locale_field_editor.dart:88, 232-235`：保存成功后直接 `pop` 无 `DialogUtil.instance.success(...)` toast；且 `dbc_locale_field_editor` 保存中禁用「取消」，`database_locale_editor` 与 `FoxyFormDialog.saveActions` 未禁用。
    - `packages/foxy/lib/page/scaffold/quick_jump_dialog.dart:45`：硬编码 `maxWidth: 520`（若为命令面板特化尺寸，建议在 `DialogUtil` 命名常量收敛）。

### 5.2 子表与主列表交互

- [x] **[P1] 全部 46 个子表的 `FoxyDataTable` 未绑定 `loading` 与 `queryVersion`**
  - **位置**：`packages/foxy/lib/page/**/` 下全部 46 个子表视图（对比全部 48 个主列表页均有绑定）
  - **现状**：生成的 `*LinkedListViewModel` 均提供 `loading` 信号，但子表视图均未传入 `FoxyDataTable`，导致加载/翻页期间闪现「暂无数据」且滚动位置无法按查询版本重置。
  - **建议**：全量补齐 `loading:` 与 `queryVersion:`（同时为 `*LinkedListViewModel` 确认/补齐 `queryVersion` 信号）。

- [x] **[P1] 42 / 46 个子表右键菜单「删除」项遗漏 `enabled: !viewModel.submitting.value`**
  - **位置**：42 个子表视图（仅 `achievement_criteria_view.dart`、`creature_template_model_view.dart`、`creature_template_text_view.dart`、`skill_race_class_info_view.dart` 4 个子表及全部 48 个主列表页正确设置；其中 `creature_equip_template_view.dart`、`gossip_menu_option_view.dart` 等 11 个子表在同一菜单中给「复制」写了 `enabled:`，紧邻的「删除」却漏写）。
  - **建议**：批量补齐全部子表右键菜单操作项的 `enabled: !viewModel.submitting.value`；顺便统一 3 个额外设了 `pinnedRowCount: 1` 的子表（`game_object_loot_template_view.dart`、`game_object_quest_item_view.dart`、`gossip_menu_option_view.dart`）。

### 5.3 导航、命名与子视图生命周期

- [x] **[P0] 两个独立模块完全撞名「表情文本」**
  - **位置**：
    - `packages/foxy/lib/router/router_menu.dart:25`（`emoteText`，对应 `EmotesText.dbc`）与 `L45`（`emoteTextData`，对应 `EmotesTextData.dbc`）均为 `label: '表情文本列表'`；
    - 种子数据 `migration_202604270000.dart:62` 与 `migration_202611290000.dart:63` 均为 `'表情文本'`；
    - `emote_text_list_page.dart:34` / `emote_text_data_list_page.dart:34` 与对应详情页标题均重名。
  - **建议**：明确区分两者中文名（例如「表情文本」vs「表情文本数据」），并追加数据迁移更新 `foxy.features`。

- [x] **[P1] `FindFoxyFeatureTool._primaryTables` 漏配 21 个模块**
  - **位置**：`packages/foxy/lib/router/find_foxy_feature_tool.dart:9-37`
  - **现状**：仅映射了 27/48 个模块的主表，缺失 `trainer`、`spellGroup`、`disenchantLootTemplate`、`itemEnchantmentTemplate`、`npcText`、`emoteTextData`、`broadcastText`、`creatureText`、`itemRandomProperties`、`itemRandomSuffix`、`itemDisplayInfo`、`disable`、`gameTele`、`fishingLootTemplate`、`mailLootTemplate`、`dbcFaction`、`dbcFactionTemplate`、`waypointData`、`poolTemplate`、`holiday`、`gameEvent`。
  - **建议**：补齐全部 48 个模块映射，并加单元测试校验 `_primaryTables` 与 `RouterMenu` 业务菜单一一对应。

- [x] **[P2] 路由名、标题、目录名与引导文案不一致**
  - **位置**：
    - `packages/foxy/lib/page/page_text/page_text_list_page.dart:16-17` & `page_text_detail_page.dart:12-13`：因 `replaceInRouteName: 'Page,Route'` 误替换开头的 `Page`，生成了 `RouteTextListRoute` / `RouteTextDetailRoute`（`router_menu.dart:85`、`router.dart:54-55`），建议用 `@RoutePage(name: 'PageTextListRoute')` 修正。
    - `packages/foxy/lib/router/router_menu.dart:16` 为「内建脚本列表」，但 `smart_script_list_page.dart:35` / `smart_script_detail_page.dart:32` 为「脚本列表」/「脚本详情」。
    - `packages/foxy/lib/page/scaffold/server_dir_reminder_dialog.dart:30, 45` 写「设置 → 目录设置」且调 `navigateToMenu(RouterMenu.setting)`（对比 `dbc_reminder_dialog.dart:34` 调 `navigateToSettings(SettingSection.data)`）；`dbc_import_dialog.dart:115` / `icon_extract_dialog.dart:112` 只写「目录设置」；导出弹窗均写「设置 → 游戏环境」。
    - `packages/foxy/lib/router/router.dart:25` 将 `QuestTemplateDetailRoute` 误归在 `/// Scaffold` 注释分组下。
    - `page/` 目录名中 `item/`、`quest/`、`game_object/` 省略了 `_template`，而 `creature_template/`、`pool_template/` 保留了 `_template`；`SpellGroupListPage` 绑定 `SpellGroupStackRuleListViewModel`、`WaypointDataListPage` 绑定 `WaypointDataPointListViewModel`。

- [x] **[P2] 详情页 `ValueKey` 重建与子表 `didUpdateWidget` 混用/冗余**
  - **位置**：
    - **7 个掉落子表 + 1 个 1:1 子视图尚未实现 `didUpdateWidget`**：`creature_loot_template_view.dart`、`pickpocketing_loot_template_view.dart`、`skinning_loot_template_view.dart`、`game_object_loot_template_view.dart`、`item_loot_template_view.dart`、`milling_loot_template_view.dart`、`prospecting_loot_template_view.dart`、`spell_group_stack_rule_view.dart`。
    - **12 个多 Tab 详情页对已实现 `didUpdateWidget` 的 40+ 子视图仍冗余传 `ValueKey`**（`achievement`、`creature_template`、`spell`、`spell_item_enchantment`、`skill_line`、`game_object_template`、`quest_template`、`spell_group`、`game_event`、`pool_template`、`gossip_menu`、`trainer`），导致 `didUpdateWidget` 实际不可达（对比 `player_create_info_detail_page.dart:58-87` 已移除 `ValueKey`）。
  - **建议**：补齐剩余子表的 `didUpdateWidget`，逐步移除父页冗余的 `ValueKey`。

### 5.4 表单控件、布局样式与文案标点

- [x] **[P2] 表单 `placeholder` 违反英文列名约定，且 48 个列表筛选框分裂为 5 种风格**
  - **位置**：
    - 详情页 2 处违规：`packages/foxy/lib/page/creature_template/creature_template_addon_view.dart:150`（`'以空格分隔的法术 ID'`，应为 `'auras'`）、`packages/foxy/lib/page/spell/spell_view.dart:1890`（`'选择...'`，同控件其余分支为 `'MiscValue'`）。
    - 48 个列表页筛选框分裂为 5 种风格：纯英文列名（21 页）、中文+全角括号英文（约 20 页）、纯中文无列名（7 页，如 `achievement_list_page.dart:66`）、英文+全角括号中文（`waypoint_data_list_page.dart:64-74`）、中文+半角括号英文（`player_create_info_list_page.dart:69, 76`）。
  - **建议**：明确列表筛选框 `placeholder` 统一规范（例如全量统一为「中文（column）」或纯英文列名）并收敛。

- [x] **[P2] 绕过 `FoxyStringInput`、`SizedBox` 间距残留与硬编码样式**
  - **位置**：
    - 绕过 `FoxyStringInput` 直接用 `ShadInput`：`combined_export_dialog.dart:186, 232`、`dbc_export_dialog.dart:226`、`mpq_export_dialog.dart:179, 225`、`setting_dialog_shell.dart:61`（缺失统一清除按钮）；`agent_provider_dialog.dart:53, 57, 61` 使用原生 `TextEditingController` + `ShadInput`。
    - `SizedBox` 充当间距共 **20 个文件 46 处**：18 个子表弹窗 `_buildDialogForm`（共 43 处 `SizedBox(height: 16)`，如 `creature_loot_template_view.dart:104, 141, 174`）+ `dashboard_page.dart:46` + `scaffold_page.dart:389, 421`。
    - 硬编码颜色与重复字族：`packages/foxy/lib/widget/feature/foxy_feature_card.dart:180-181, 335-336` 硬编码阴影色与 DBC 分类色未收口到 `theme/`；`packages/foxy/lib/page/dashboard/component/activity_log_presentation.dart:81-87` 重复定义了 `FoxyTheme.monospaceFallback`。

- [x] **[P2] 错误提示冒号、前缀与省略号标点不统一**
  - **位置**：
    - **生成器模板与多处代码使用半角 `:`**（其余 390+ 处为全角 `：`）：`packages/foxy_generator/lib/src/list_emitter.dart:126`（`'刷新列表失败: ...'`，扩散至所有生成列表 VM）、`bootstrap_workflow_view_model.dart:69`、`dbc_import_workflow_view_model.dart:76, 100`、`icon_extract_workflow_view_model.dart:63`、`database_locale_editor.dart:67, 330`、`dbc_locale_field_editor.dart:55, 244`、`foxy_entity_picker.dart:349-351`、`foxy_signed_entity_picker.dart:340-342`、`foxy_enum_picker.dart:64`、`foxy_flag_picker.dart:83`、`game_icon_extractor.dart:160`。
    - **缺少 `失败类型：` 前缀**：`packages/foxy/lib/widget/picker/foxy_entity_picker.dart:386`、`foxy_signed_entity_picker.dart:65`。
    - **混用 ASCII `...`（其余为中文 `…`）**：`database_locale_editor.dart:129`、`dbc_locale_field_editor.dart:93`、`setting_dialog_shell.dart:84`、`spell_view.dart:1890`。

---

## 六、跨包结构、命名、工程配置与测试一致性

- [x] **[P1] 8 个子包的 `analysis_options.yaml` 与 `foxy_lint` 策略严重分裂**
  - **位置**：根 `analysis_options.yaml` 及 `packages/*/analysis_options.yaml`
  - **现状**：
    1. 仅 `packages/foxy/analysis_options.yaml:12` `include: ../../analysis_options.yaml` 启用了 `foxy_lint`；其余 **7 个子包均未启用 `foxy_lint`**（导致 `foxy_agent/lib/src/` 已出现 5 处顶层函数/常量：`sse.dart:8`、`read_only_tools.dart:16`、`read_only_instructions.dart:4, 19, 32`，且 `no_chinese_throw`、`no_k_prefixed_static_member` 等通用规则在子包不生效）。
    2. `strict-casts` / `strict-inference` / `strict-raw-types` 仅在 `foxy_agent`、`foxy_annotation`、`foxy_game_definition`（3/8）开启，其余 5 个包（含主应用 `foxy`）未开启。
    3. 纯 Dart 包 `foxy_generator/analysis_options.yaml:4-9` 与 `foxy_lint/analysis_options.yaml:4-9` 残留无效的 `android/**` / `ios/**` / `web/**` / `windows/**` / `macos/**` / `linux/**` 排除项，且这两个包的 `pubspec.yaml` 未显式声明 `dev_dependencies: lints` 却 `include: package:lints/recommended.yaml`。
    4. `pubspec.yaml` 元数据细节不一：`packages/foxy/pubspec.yaml:3` 写 `publish_to: "none"`（其余为 `publish_to: none`）；`packages/foxy_lint/pubspec.yaml:3` 是除主应用外唯一声明 `version: 0.1.0` 的子包。
  - **建议**：明确 workspace 统一的静态分析基线（哪些 `foxy_lint` 规则跨包生效、是否全仓开启 strict 模式），清理纯 Dart 包冗余配置与隐式依赖。

- [ ] **[P2] 子包 `lib/` 目录结构、导出粒度与 `README.md` 齐备度不一**
  - **位置**：
    - `packages/foxy_annotation/lib/` 直接平铺 5 个文件，既无 barrel 文件也无 `lib/src/`；`foxy_lint/lib/` 将规则暴露在 `lib/rules/` 而非 `lib/src/rules/`；`foxy_generator` 无自身 `build.yaml`，4 个 builder 全写在消费方 `packages/foxy/build.yaml:17-52`。
    - 5 个子包缺失 `README.md`：`foxy`、`foxy_annotation`、`foxy_generator`、`foxy_lint`、`foxy_widget`。
    - 导出粒度偏宽：`foxy_game_file/lib/foxy_game_file.dart:1-10` 导出全部 10 个内部文件（含跨包未引用的 `DbcHeaderGuard`、`GameMpqSource`、`WarcraftyMpqSource`、`runGameIconExtractWorker` 等）；`foxy_agent/lib/foxy_agent.dart:7-14` 导出多个主应用未直接引用的具体 Tool 类。

- [ ] **[P2] 跨包命名规范局部不一致**
  - **位置**：
    - `packages/foxy_agent/lib/src/agent.dart:18`：`FoxyAgent` 是该包唯一带 `Foxy` 前缀的类（其余均为 `Agent*`）且文件名是 `agent.dart`；`agent_config.dart:6` 类名为 `AgentProviderConfig`；`tools/reference_tools.dart:9` 复数文件名仅含单个类 `DescribeReferencesTool`。
    - `packages/foxy_game_definition/lib/src/`：文件粒度与后缀存在 4 种风格并存（`*_constants.dart`、`*_enums.dart` + `*_flags.dart`、三者并存、无后缀），`condition_type.dart:3` 单数 vs `condition_error_types.dart:3` / `condition_source_types.dart:3` 复数，成员后缀混用 `Labels` 与 `Options`。
    - `packages/foxy_game_file/lib/src/game_icon_extract_progress.dart:2, 15, 34, 39`：混用 `Extract`（`GameIconExtractProgress` 等）与 `Extraction`（`GameIconExtractionResult`），且 `sealed` 子类未加 `final`；`dbc_file_writer.dart:7, 9` 使用业务术语 `DbcExportPhase` 及非异常类 `DbcFileCopyError`。
    - `packages/foxy_annotation/lib/form_annotations.dart:20, 76, 121` 承载 3 个 `*ViewModel` 注解，而 `FoxyListViewModel` 单独在 `list_annotations.dart:15`；`foxy_generator/lib/src/form_generator.dart:10` 类名为 `FoxyViewModelGenerator`，`repository_filter_generator.dart:15` 类名为 `FoxyFilterGenerator`。
    - `packages/foxy_lint/lib/rules/no_flex_readonly_in_view.dart:11, 39`：13 个规则文件中唯一在单文件定义 2 个规则类的特例。

- [x] **[P2] 测试目录结构、遗留包装与断言语言不一致**
  - **位置**：
    - `packages/foxy_annotation` 完全没有 `test/`；`packages/foxy/test/model/` 与 `packages/foxy/test/widget/layout/` 为残留空目录。
    - `packages/foxy_agent/test/` 目录倒置：`test/src/tools/query_sql_tool_test.dart:1` 测的是公开入口，而 `test/sse_test.dart:3` 测的是私有 `src/sse.dart`。
    - `packages/foxy_generator/test/` 9 套旧测试仍保留 3 行转发包装 `*_test.dart` → `*_vm.dart`，而较新的 `form_generator_test.dart` / `smoke_parse_test.dart` 已直接写成单文件；`generator_test_support.dart:88-93` 通过相对路径 `../foxy_annotation/`、`../foxy/` 强耦合工作目录。
    - 多处测试断言诊断消息（`reason:` / `predicate`）仍为中文：`packages/foxy_generator/test/brief_entity_generator_vm.dart:35, 122`、`repository_generator_vm.dart:364, 455, 511`、`foxy_game_file/test/dbc_file_writer_test.dart:294`、`game_icon_extractor_test.dart:260`、`foxy_widget/test/game_asset/foxy_blp_decoder_test.dart:123, 127, 132`、`foxy_blp_icon_provider_test.dart:70`、`packages/foxy/test/widget/dialog/foxy_form_dialog_test.dart:130, 135, 142, 154`。

---

## 七、CI、工具链、Lint、架构护栏与文档一致性

- [x] **[P0] CI 漏测 `foxy_agent` 且与本地 `check.sh` 严重脱节**
  - **位置**：`.github/workflows/ci.yml:10-76`、`.github/workflows/release.yml:50-53`、`check.sh:6-21`
  - **现状**：
    1. `ci.yml` **完全遗漏了 `packages/foxy_agent`**（既无 `dart analyze` 也无 `dart test`）；
    2. `ci.yml` 未对 `foxy_annotation`、`foxy_generator`、`foxy_lint` 执行 `dart analyze`；
    3. `ci.yml` 无 `dart format --set-exit-if-changed` / `sort_members` 校验（本地 `check.sh` 有）；
    4. `release.yml:50-53` 只指定 `channel: stable`，未像 `ci.yml:21, 104` 锁定 `flutter-version: '3.47.8'`。
  - **建议**：对齐 `ci.yml` 与 `check.sh`（根 `dart analyze` + 全部 7 个有测试的包 + 格式检查），并在 `release.yml` 锁定 Flutter 版本。

- [x] **[P1] 架构边界测试存在明显盲区，且已漏进 `router <-> widget` 循环依赖**
  - **位置**：`packages/foxy/test/architecture/layer_dependencies_test.dart:7-111`
  - **现状**：
    1. 未纳管 `event/`、`exception/`、`page/`、`router/`、`theme/` 以及根文件 `di.dart`/`foxy_app.dart`/`main.dart`；
    2. 私有 `src/` 拦截清单（L96-103）漏掉了 `foxy_agent`；
    3. 已出现 `router <-> widget` 双向循环：`packages/foxy/lib/router/find_foxy_feature_tool.dart:5` 导入 `widget/directory/directory_setting_row.dart`（引用 `DirectoryConfigTarget`），而 `widget/dialog/dialog_util.dart:5` 与 `widget/form/foxy_detail_form_scope.dart:4` 导入 `router/`；同时 `FindFoxyFeatureTool` 作为 `AgentTool` 落在 `lib/router/` 而非 `lib/use_case/agent/`；
    4. `page/setting/setting_page.dart:5` 与 `page/dashboard/component/welcome.dart:2` 直连 `infrastructure/database/database.dart`；
    5. UI 框架隔离检查仅覆盖 `model/`（且未拦 `dart:ui`、`lucide_icons_flutter`）；对 `foxy_locale_picker_delegates.dart` 放行导入 `use_case/locale/` 的硬编码豁免（L85-91）未记录进 `CONVENTIONS.md`。
  - **建议**：将 `DirectoryConfigTarget` 下沉到 `model/` 或 `router/` 解开循环依赖，将全部目录和 `foxy_agent/src/` 纳入架构测试。

- [x] **[P2] `foxy_lint` 规则小漏洞与 24 处死 `ignore` 抑制**
  - **位置**：
    - `packages/foxy_lint/lib/rules/annotation_file_mismatch.dart:14-22`：漏检 `@FoxyFilter` 与 `@FoxyFieldMeaning`。
    - `packages/foxy_lint/lib/rules/min_table_column_width.dart:63`：仅检查 `IntegerLiteral`，浮点字面量（如 `80.0`）会绕过。
    - `packages/foxy_lint/lib/rules/entity_no_flutter_import.dart:50-55`：未将 `shadcn_ui` / `lucide_icons_flutter` 列入黑名单。
    - `packages/foxy_lint/lib/src/file_scopes.dart:4`：`_entityUtilities` 中的 `dbc_locale_field_definition.dart` 已不存在。
    - 旧符号残留：`packages/foxy_lint/lib/rules/no_chinese_throw.dart:17, 24` 与 `packages/foxy_game_file/lib/src/dbc_file_writer.dart:96, 263` 仍引用旧名 `foxyErrorMessage`；`avoid_top_level_declarations.dart:15` 引用不存在的 `doc/dependency_architecture.md`。
    - `packages/foxy/lib/repository/repository_mixin.dart:15`：保留了实例字段 `final kPageSize = 50;`（虽不触发仅查 `static` 的 `no_k_prefixed_static_member`）。
    - **24 处死/冗余 `ignore` 注释**：18 处 `packages/foxy_generator/lib/` 中的 `ignore_for_file: depend_on_referenced_packages`（仅 `semantics_generator.dart:1` 真实需要）；5 处 `packages/foxy/lib/repository/` 中的无效 `// ignore: unused_field`（`condition_repository.dart:15`、`emote_text_repository.dart:16`、`player_create_info_repository.dart:16`、`quest_faction_reward_repository.dart:15`、`creature_default_trainer_repository.dart:12`）；1 处已失效的 `// ignore: foxy_lint/no_collection_loops`（`packages/foxy/lib/model/dbc/dbc_locale.dart:184`）。

- [x] **[P2] 工具脚本与辅配置小偏差**
  - **位置**：
    - `packages/foxy/tool/release/make_update_manifest.dart:148, 184`：生成的 `latest.yaml` 首行注释为中文；报错提示写 `'Run from the project root.'`，实际需在 `packages/foxy/` 运行。
    - `packages/foxy/dart_test.yaml:8, 14`：集成测试提示命令缺少 `-j 1`（与 `ci.yml:126`、`CONVENTIONS.md:119` 不一致）。
    - 根 `codebook.toml`（7 词）与 `packages/foxy/codebook.toml`（11 词）重复维护且词表漂移。

- [x] **[P2] 项目文档与代码现状大面积滞后**
  - **位置**：
    - `CONVENTIONS.md`：未收录 `foxy_agent`、`lib/{use_case,infrastructure,page}/agent/` 及第 4 个 Builder `foxy_semantics`（L21）；L11 对 `always_use_package_imports` 描述过窄且未注明 `test/` 辅助文件例外；L7 未提及 `comment_language_test.dart` 也拦截中文 `test`/`group` 描述；L112 列了空目录 `test/model/` 却漏列 `test/router/`、`test/theme/`、`packages/foxy_agent/test/`、`packages/foxy_lint/test/`。
    - `README.md:54, 221, 242, 248-257`、`doc/codegen/README.md:3, 24-32, 58-67`、`doc/codegen/generators.md:290-291`、`packages/foxy_annotation/pubspec.yaml:2`、`packages/foxy_generator/pubspec.yaml:2`：均仍停留在“3 组 Builder / 4 个注解文件 / 130 张表”，漏掉第 4 个 Builder `foxySemanticsBuilder`；`doc/codegen/README.md:24-27` 有一处未闭合反引号围栏；`README.md` 与 4 个子包 `pubspec.yaml` 描述中混用半角标点。
    - `packages/foxy_agent/README.md:14, 84`：事件列表缺 3 个 `AgentReasoning*Event`；第 84 行误写不存在的 `@FoxyEntity`。
    - `doc/module-workflow.md:334, 372, 376, 431, 462, 471-497`：所有基线计数（迁移 10→17、实体 130→162、路由 59→102、菜单 30→52、DI 注册等）已全面过期；仍引用旧符号 `_kFeatureIconMap`（现 `_featureIconMap`）；UseCase 路径与实际子目录结构矛盾；生成器测试命令缺 `-j 1`；README 计数更新步骤已失效。

---

## 附录：正面基线（当前保持良好的一致性项）

以下项目级硬性约定目前执行非常干净，可作为后续回归守卫的基准：

1. **导入路径**：8 个子包的全部 `lib/` 源码 100% 使用 `package:` 绝对导入；全仓库跨包导入 `src/` 违规为 0。
2. **`foxy_widget` 命名与隔离**：全部源码、私有类、测试文件、测试辅助类与 fixture 100% 遵守 `foxy_`/`Foxy`/`_Foxy` 前缀约定，`FoxyBlpDecoder` 未从公共入口泄漏。
3. **代码注释与日志输出**：全仓库 `*.dart`/`*.yaml`/`*.yml` 代码注释无中文违规；业务 `lib/` 中 0 处 `print` / `debugPrint` / `developer.log`，统一使用 `LoggerUtil`。
4. **重复键判定**：全库 MySQL `1062` 判定 100% 收口于 `MysqlErrorUtil.isDuplicateEntry`。
5. **基础 UI 控件收口**：全库 0 处裸 `ShadSonner.of` / `ShadToast` / `SnackBar`；0 处 Material `Icons.*` 混用；0 处业务代码裸 `CircularProgressIndicator`；0 处裸 `showShadDialog` / `showDialog`；所有子表增删改弹窗均统一使用 `FoxyFormDialog` + `FoxyFormDialog.saveActions`。
6. **`foxy_lint` 零违规绕过**：14 条自定义规则中 12 条全仓 0 抑制，仅有的有效抑制均有明确技术理由。
