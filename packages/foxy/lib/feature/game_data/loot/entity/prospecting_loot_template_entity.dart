import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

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
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataProspectingLootTemplateEntry,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataCreatureLootTemplateItem,
    dependsOn: ['reference'],
    branches: LootFieldSemantics.item,
  )
  @FoxyFullField('Item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuReferenceLootTemplateTitle,
    table: 'reference_loot_template',
    column: 'Entry',
    description: FoxyDefaults.metadataCreatureLootTemplateReferenceDescription,
  )
  @FoxyFullField('Reference')
  final int reference;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureLootTemplateChance,
    description: FoxyDefaults.metadataCreatureLootTemplateChanceDescription,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureLootTemplateQuestRequired,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyDefaults.metadataCreatureLootTemplateQuestRequiredDescription,
  )
  @FoxyFullField('QuestRequired')
  final bool questRequired;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureLootTemplateLootMode,
    flags: CreatureFlags.lootModeFlagOptions,
    description: FoxyDefaults.metadataCreatureLootTemplateLootModeDescription,
  )
  @FoxyFullField('LootMode')
  final int lootMode;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureLootTemplateGroupId,
    specialValues: {
      0: FoxyDefaults.metadataCreatureLootTemplateGroupIdSpecialValues,
    },
    description: FoxyDefaults.metadataCreatureLootTemplateGroupIdDescription,
  )
  @FoxyFullField('GroupId')
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureLootTemplateMinCount,
    description: FoxyDefaults.metadataCreatureLootTemplateMinCountDescription,
  )
  @FoxyFullField('MinCount')
  final int minCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureLootTemplateMaxCount,
    description: FoxyDefaults.metadataCreatureLootTemplateMaxCountDescription,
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
