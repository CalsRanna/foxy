import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'mail_loot_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('subject')
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class MailLootTemplateEntity with _MailLootTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.mailLootTemplateEntry,
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.creatureLootTemplateItem,
    dependsOn: ['reference'],
    branches: LootFieldSemantics.item,
  )
  @FoxyFullField('Item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuReferenceLootTemplateTitle,
    table: 'reference_loot_template',
    column: 'Entry',
    description: FoxyMetadataMessages.creatureLootTemplateReferenceDescription,
  )
  @FoxyFullField('Reference')
  final int reference;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureLootTemplateChance,
    description: FoxyMetadataMessages.creatureLootTemplateChanceDescription,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureLootTemplateQuestRequired,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataMessages.creatureLootTemplateQuestRequiredDescription,
  )
  @FoxyFullField('QuestRequired')
  final bool questRequired;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureLootTemplateLootMode,
    flags: CreatureFlags.lootModeFlagOptions,
    description: FoxyMetadataMessages.creatureLootTemplateLootModeDescription,
  )
  @FoxyFullField('LootMode')
  final int lootMode;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureLootTemplateGroupId,
    specialValues: {
      0: FoxyMetadataMessages.creatureLootTemplateGroupIdSpecialValues,
    },
    description: FoxyMetadataMessages.creatureLootTemplateGroupIdDescription,
  )
  @FoxyFullField('GroupId')
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureLootTemplateMinCount,
    description: FoxyMetadataMessages.creatureLootTemplateMinCountDescription,
  )
  @FoxyFullField('MinCount')
  final int minCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureLootTemplateMaxCount,
    description: FoxyMetadataMessages.creatureLootTemplateMaxCountDescription,
  )
  @FoxyFullField('MaxCount')
  final int maxCount;

  @FoxyFullField('Comment')
  final String comment;

  const MailLootTemplateEntity({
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

  factory MailLootTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _MailLootTemplateEntityMixin.fromJson(json);
}

extension BriefMailLootTemplateEntityDisplay on BriefMailLootTemplateEntity {
  String get displayName =>
      itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
}
