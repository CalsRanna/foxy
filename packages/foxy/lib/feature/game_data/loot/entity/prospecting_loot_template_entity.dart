import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'prospecting_loot_template_entity.g.dart';

/// Loot template — maps to a *_loot_template table

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class ProspectingLootTemplateEntity with _ProspectingLootTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('选矿物品', table: 'item_template', column: 'entry')
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '掉落物品或引用槽位',
    dependsOn: ['reference'],
    branches: LootFieldSemantics.item,
  )
  @FoxyFullField('Item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '引用掉落模板',
    table: 'reference_loot_template',
    column: 'Entry',
    description: '非 0 时改从引用掉落模板抽选；此时 Item 仅作占位编号，MaxCount 变为整组抽取次数。',
  )
  @FoxyFullField('Reference')
  final int reference;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '掉落几率',
    description: '掉落几率百分比（0–100）；当 GroupId > 0 且填 0 时，与同组其他 0 几率项平分剩余概率。',
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '需要任务',
    values: CreatureEnums.booleanOptions,
    description: '勾选后仅已接取需要该物品任务的玩家可见并可拾取。',
  )
  @FoxyFullField('QuestRequired')
  final bool questRequired;

  @FoxyFieldMeaning.flags(
    '掉落模式',
    flags: CreatureFlags.lootModeFlagOptions,
    description: '掉落模式位掩码（默认 1）；用于区分不同副本难度或特殊条件下的独立掉落池。',
  )
  @FoxyFullField('LootMode')
  final int lootMode;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '分组编号',
    specialValues: {0: '独立判定掉落'},
    description: '掉落分组编号；0 表示按自身几率独立判定，大于 0 时同组内所有项互斥（最多掉落 1 件）。',
  )
  @FoxyFullField('GroupId')
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '最小数量',
    description: '单次掉落的最小堆叠数量；若 Reference > 0 则此字段通常填 1。',
  )
  @FoxyFullField('MinCount')
  final int minCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '最大数量',
    description: '单次掉落的最大堆叠数量；若 Reference > 0，则表示从引用模板中重复抽取的次数。',
  )
  @FoxyFullField('MaxCount')
  final int maxCount;

  @FoxyFullField('Comment')
  final String comment;

  const ProspectingLootTemplateEntity({
    this.entry = 0,
    this.item = 0,
    this.reference = 0,
    this.chance = 100,
    this.questRequired = false,
    this.lootMode = 1,
    this.groupId = 0,
    this.minCount = 1,
    this.maxCount = 1,
    this.comment = '',
  });

  factory ProspectingLootTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _ProspectingLootTemplateEntityMixin.fromJson(json);
}

extension BriefProspectingLootTemplateEntityDisplay
    on BriefProspectingLootTemplateEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}
