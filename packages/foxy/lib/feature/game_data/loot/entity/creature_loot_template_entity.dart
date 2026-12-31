import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_loot_template_entity.g.dart';

/// Loot template — maps to a *_loot_template table

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class CreatureLootTemplateEntity with _CreatureLootTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataLootMessages.creatureLootTemplateItem,
    dependsOn: ['reference'],
    branches: LootFieldSemantics.item,
  )
  @FoxyFullField('Item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.referenceLootTemplateTitle,
    table: 'reference_loot_template',
    column: 'Entry',
    description:
        FoxyMetadataLootMessages.creatureLootTemplateReferenceDescription,
  )
  @FoxyFullField('Reference', key: true)
  final int reference;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataLootMessages.creatureLootTemplateChance,
    description: FoxyMetadataLootMessages.creatureLootTemplateChanceDescription,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataLootMessages.creatureLootTemplateQuestRequired,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataLootMessages.creatureLootTemplateQuestRequiredDescription,
  )
  @FoxyFullField('QuestRequired')
  final bool questRequired;

  @FoxyFieldMeaning.flags(
    FoxyMetadataLootMessages.creatureLootTemplateLootMode,
    flags: CreatureFlags.lootModeFlagOptions,
    description:
        FoxyMetadataLootMessages.creatureLootTemplateLootModeDescription,
  )
  @FoxyFullField('LootMode')
  final int lootMode;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataLootMessages.creatureLootTemplateGroupId,
    specialValues: {
      0: FoxyMetadataLootMessages.creatureLootTemplateGroupIdSpecialValues,
    },
    description:
        FoxyMetadataLootMessages.creatureLootTemplateGroupIdDescription,
  )
  @FoxyFullField('GroupId', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataLootMessages.creatureLootTemplateMinCount,
    description:
        FoxyMetadataLootMessages.creatureLootTemplateMinCountDescription,
  )
  @FoxyFullField('MinCount')
  final int minCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataLootMessages.creatureLootTemplateMaxCount,
    description:
        FoxyMetadataLootMessages.creatureLootTemplateMaxCountDescription,
  )
  @FoxyFullField('MaxCount')
  final int maxCount;

  @FoxyFullField('Comment')
  final String comment;

  const CreatureLootTemplateEntity({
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

  factory CreatureLootTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureLootTemplateEntityMixin.fromJson(json);
}

extension BriefCreatureLootTemplateEntityDisplay
    on BriefCreatureLootTemplateEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}
