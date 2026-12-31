import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_loot_template_entity.g.dart';

/// Spell loot template

@FoxyBriefEntity()
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class SpellLootTemplateEntity with _SpellLootTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.spellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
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
  @FoxyFullField('Reference')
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
  @FoxyBriefField()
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
  @FoxyFullField('GroupId')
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

  @FoxyBriefField()
  @FoxyFullField('Comment')
  final String comment;

  const SpellLootTemplateEntity({
    this.entry = 0,
    this.item = 0,
    this.reference = 0,
    this.chance = 100.0,
    this.questRequired = false,
    this.lootMode = 1,
    this.groupId = 0,
    this.minCount = 1,
    this.maxCount = 1,
    this.comment = '',
  });

  factory SpellLootTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _SpellLootTemplateEntityMixin.fromJson(json);
}

extension BriefSpellLootTemplateEntityDisplay on BriefSpellLootTemplateEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}
