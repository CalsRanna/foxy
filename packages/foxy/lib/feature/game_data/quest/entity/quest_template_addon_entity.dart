import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'quest_template_addon_entity.g.dart';

/// QuestTemplateAddon model
/// quest_template_addon table, 1:1 with quest_template, sharing the ID
/// primary key.

@FoxyBriefEntity()
@FoxyFullEntity()
class QuestTemplateAddonEntity with _QuestTemplateAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataActivityLogPresentationMaxLevel,
    specialValues: {
      0: FoxyDefaults.metadataQuestTemplateAddonMaxLevelSpecialValues,
    },
    description: FoxyDefaults.metadataQuestTemplateAddonMaxLevelDescription,
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
    description:
        FoxyDefaults.metadataQuestTemplateAddonAllowableClassesDescription,
  )
  @FoxyFullField('AllowableClasses')
  final int allowableClasses;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonSourceSpellId,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SourceSpellID')
  final int sourceSpellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonPrevQuestId,
    table: 'quest_template',
    column: 'ID',
    negativeMeaning:
        FoxyDefaults.metadataQuestTemplateAddonPrevQuestIdNegativeMeaning,
    description: FoxyDefaults.metadataQuestTemplateAddonPrevQuestIdDescription,
  )
  @FoxyFullField('PrevQuestID')
  final int prevQuestId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonNextQuestId,
    table: 'quest_template',
    column: 'ID',
    description: FoxyDefaults.metadataQuestTemplateAddonNextQuestIdDescription,
  )
  @FoxyFullField('NextQuestID')
  final int nextQuestId;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataQuestTemplateAddonExclusiveGroup,
    specialValues: {
      0: FoxyDefaults.metadataQuestTemplateAddonExclusiveGroupSpecialValues,
    },
    description:
        FoxyDefaults.metadataQuestTemplateAddonExclusiveGroupDescription,
  )
  @FoxyFullField('ExclusiveGroup')
  final int exclusiveGroup;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonBreadcrumbForQuestId,
    table: 'quest_template',
    column: 'ID',
    description:
        FoxyDefaults.metadataQuestTemplateAddonBreadcrumbForQuestIdDescription,
  )
  @FoxyFullField('BreadcrumbForQuestId')
  final int breadcrumbForQuestId;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonRewardMailTemplateId,
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('RewardMailTemplateID')
  final int rewardMailTemplateId;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataQuestTemplateAddonRewardMailDelay,
    description:
        FoxyDefaults.metadataQuestTemplateAddonRewardMailDelayDescription,
  )
  @FoxyFullField('RewardMailDelay')
  final int rewardMailDelay;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonRequiredSkillId,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkillID')
  final int requiredSkillId;

  @FoxyFullField('RequiredSkillPoints')
  final int requiredSkillPoints;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonRequiredMinRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMinRepFaction')
  final int requiredMinRepFaction;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataQuestTemplateAddonRequiredMaxRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMaxRepFaction')
  final int requiredMaxRepFaction;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataQuestTemplateAddonRequiredMinRepValue,
    description:
        FoxyDefaults.metadataQuestTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredMinRepValue')
  final int requiredMinRepValue;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataQuestTemplateAddonRequiredMaxRepValue,
    description:
        FoxyDefaults.metadataQuestTemplateAddonRequiredMaxRepValueDescription,
  )
  @FoxyFullField('RequiredMaxRepValue')
  final int requiredMaxRepValue;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataQuestTemplateAddonProvidedItemCount,
    description:
        FoxyDefaults.metadataQuestTemplateAddonProvidedItemCountDescription,
  )
  @FoxyFullField('ProvidedItemCount')
  final int providedItemCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataQuestTemplateAddonSpecialFlags,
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
