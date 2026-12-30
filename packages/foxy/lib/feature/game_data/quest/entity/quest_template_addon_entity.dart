import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'quest_template_addon_entity.g.dart';

/// QuestTemplateAddon model
/// quest_template_addon table, 1:1 with quest_template, sharing the ID
/// primary key.

@FoxyBriefEntity()
@FoxyFullEntity()
class QuestTemplateAddonEntity with _QuestTemplateAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.activityLogPresentationMaxLevel,
    specialValues: {
      0: FoxyMetadataMessages.questTemplateAddonMaxLevelSpecialValues,
    },
    description: FoxyMetadataMessages.questTemplateAddonMaxLevelDescription,
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
    description:
        FoxyMetadataMessages.questTemplateAddonAllowableClassesDescription,
  )
  @FoxyFullField('AllowableClasses')
  final int allowableClasses;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonSourceSpellId,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SourceSpellID')
  final int sourceSpellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonPrevQuestId,
    table: 'quest_template',
    column: 'ID',
    negativeMeaning:
        FoxyMetadataMessages.questTemplateAddonPrevQuestIdNegativeMeaning,
    description: FoxyMetadataMessages.questTemplateAddonPrevQuestIdDescription,
  )
  @FoxyFullField('PrevQuestID')
  final int prevQuestId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonNextQuestId,
    table: 'quest_template',
    column: 'ID',
    description: FoxyMetadataMessages.questTemplateAddonNextQuestIdDescription,
  )
  @FoxyFullField('NextQuestID')
  final int nextQuestId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateAddonExclusiveGroup,
    specialValues: {
      0: FoxyMetadataMessages.questTemplateAddonExclusiveGroupSpecialValues,
    },
    description:
        FoxyMetadataMessages.questTemplateAddonExclusiveGroupDescription,
  )
  @FoxyFullField('ExclusiveGroup')
  final int exclusiveGroup;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonBreadcrumbForQuestId,
    table: 'quest_template',
    column: 'ID',
    description:
        FoxyMetadataMessages.questTemplateAddonBreadcrumbForQuestIdDescription,
  )
  @FoxyFullField('BreadcrumbForQuestId')
  final int breadcrumbForQuestId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonRewardMailTemplateId,
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('RewardMailTemplateID')
  final int rewardMailTemplateId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateAddonRewardMailDelay,
    description:
        FoxyMetadataMessages.questTemplateAddonRewardMailDelayDescription,
  )
  @FoxyFullField('RewardMailDelay')
  final int rewardMailDelay;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonRequiredSkillId,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkillID')
  final int requiredSkillId;

  @FoxyFullField('RequiredSkillPoints')
  final int requiredSkillPoints;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonRequiredMinRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMinRepFaction')
  final int requiredMinRepFaction;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonRequiredMaxRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMaxRepFaction')
  final int requiredMaxRepFaction;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateAddonRequiredMinRepValue,
    description:
        FoxyMetadataMessages.questTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredMinRepValue')
  final int requiredMinRepValue;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateAddonRequiredMaxRepValue,
    description:
        FoxyMetadataMessages.questTemplateAddonRequiredMaxRepValueDescription,
  )
  @FoxyFullField('RequiredMaxRepValue')
  final int requiredMaxRepValue;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateAddonProvidedItemCount,
    description:
        FoxyMetadataMessages.questTemplateAddonProvidedItemCountDescription,
  )
  @FoxyFullField('ProvidedItemCount')
  final int providedItemCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.questTemplateAddonSpecialFlags,
    flags: QuestFlags.questSpecialFlagOptions,
  )
  @FoxyFullField('SpecialFlags')
  final int specialFlags;

  const QuestTemplateAddonEntity({
    this.id = 0,
    this.maxLevel = 0,
    this.allowableClasses = 0,
    this.sourceSpellId = 0,
    this.prevQuestId = 0,
    this.nextQuestId = 0,
    this.exclusiveGroup = 0,
    this.breadcrumbForQuestId = 0,
    this.rewardMailTemplateId = 0,
    this.rewardMailDelay = 0,
    this.requiredSkillId = 0,
    this.requiredSkillPoints = 0,
    this.requiredMinRepFaction = 0,
    this.requiredMaxRepFaction = 0,
    this.requiredMinRepValue = 0,
    this.requiredMaxRepValue = 0,
    this.providedItemCount = 0,
    this.specialFlags = 0,
  });

  factory QuestTemplateAddonEntity.fromJson(Map<String, dynamic> json) =>
      _QuestTemplateAddonEntityMixin.fromJson(json);
}
