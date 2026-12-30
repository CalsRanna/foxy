import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'milling_loot_template_entity.g.dart';

/// Loot template — maps to a *_loot_template table

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class MillingLootTemplateEntity with _MillingLootTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMillingLootTemplateEntry,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataCreatureLootTemplateItem,
    dependsOn: ['reference'],
    branches: LootFieldSemantics.item,
  )
  @FoxyFullField('Item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuReferenceLootTemplateTitle,
    table: 'reference_loot_template',
    column: 'Entry',
    description:
        FoxyConstMessages.metadataCreatureLootTemplateReferenceDescription,
  )
  @FoxyFullField('Reference')
  final int reference;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureLootTemplateChance,
    description:
        FoxyConstMessages.metadataCreatureLootTemplateChanceDescription,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureLootTemplateQuestRequired,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyConstMessages.metadataCreatureLootTemplateQuestRequiredDescription,
  )
  @FoxyFullField('QuestRequired')
  final bool questRequired;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureLootTemplateLootMode,
    flags: CreatureFlags.lootModeFlagOptions,
    description:
        FoxyConstMessages.metadataCreatureLootTemplateLootModeDescription,
  )
  @FoxyFullField('LootMode')
  final int lootMode;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureLootTemplateGroupId,
    specialValues: {
      0: FoxyConstMessages.metadataCreatureLootTemplateGroupIdSpecialValues,
    },
    description:
        FoxyConstMessages.metadataCreatureLootTemplateGroupIdDescription,
  )
  @FoxyFullField('GroupId')
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureLootTemplateMinCount,
    description:
        FoxyConstMessages.metadataCreatureLootTemplateMinCountDescription,
  )
  @FoxyFullField('MinCount')
  final int minCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureLootTemplateMaxCount,
    description:
        FoxyConstMessages.metadataCreatureLootTemplateMaxCountDescription,
  )
  @FoxyFullField('MaxCount')
  final int maxCount;

  @FoxyFullField('Comment')
  final String comment;

  const MillingLootTemplateEntity({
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

  factory MillingLootTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _MillingLootTemplateEntityMixin.fromJson(json);
}

extension BriefMillingLootTemplateEntityDisplay
    on BriefMillingLootTemplateEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}
