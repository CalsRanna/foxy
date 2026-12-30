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
    FoxyConstMessages.metadataCreatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataActivityLogPresentationMaxLevel,
    specialValues: {
      0: FoxyConstMessages.metadataQuestTemplateAddonMaxLevelSpecialValues,
    },
    description:
        FoxyConstMessages.metadataQuestTemplateAddonMaxLevelDescription,
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
    description:
        FoxyConstMessages.metadataQuestTemplateAddonAllowableClassesDescription,
  )
  @FoxyFullField('AllowableClasses')
  final int allowableClasses;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonSourceSpellId,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SourceSpellID')
  final int sourceSpellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonPrevQuestId,
    table: 'quest_template',
    column: 'ID',
    negativeMeaning:
        FoxyConstMessages.metadataQuestTemplateAddonPrevQuestIdNegativeMeaning,
    description:
        FoxyConstMessages.metadataQuestTemplateAddonPrevQuestIdDescription,
  )
  @FoxyFullField('PrevQuestID')
  final int prevQuestId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonNextQuestId,
    table: 'quest_template',
    column: 'ID',
    description:
        FoxyConstMessages.metadataQuestTemplateAddonNextQuestIdDescription,
  )
  @FoxyFullField('NextQuestID')
  final int nextQuestId;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataQuestTemplateAddonExclusiveGroup,
    specialValues: {
      0: FoxyConstMessages
          .metadataQuestTemplateAddonExclusiveGroupSpecialValues,
    },
    description:
        FoxyConstMessages.metadataQuestTemplateAddonExclusiveGroupDescription,
  )
  @FoxyFullField('ExclusiveGroup')
  final int exclusiveGroup;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonBreadcrumbForQuestId,
    table: 'quest_template',
    column: 'ID',
    description: FoxyConstMessages
        .metadataQuestTemplateAddonBreadcrumbForQuestIdDescription,
  )
  @FoxyFullField('BreadcrumbForQuestId')
  final int breadcrumbForQuestId;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonRewardMailTemplateId,
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('RewardMailTemplateID')
  final int rewardMailTemplateId;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataQuestTemplateAddonRewardMailDelay,
    description:
        FoxyConstMessages.metadataQuestTemplateAddonRewardMailDelayDescription,
  )
  @FoxyFullField('RewardMailDelay')
  final int rewardMailDelay;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredSkillId,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkillID')
  final int requiredSkillId;

  @FoxyFullField('RequiredSkillPoints')
  final int requiredSkillPoints;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredMinRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMinRepFaction')
  final int requiredMinRepFaction;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredMaxRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMaxRepFaction')
  final int requiredMaxRepFaction;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredMinRepValue,
    description: FoxyConstMessages
        .metadataQuestTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredMinRepValue')
  final int requiredMinRepValue;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredMaxRepValue,
    description: FoxyConstMessages
        .metadataQuestTemplateAddonRequiredMaxRepValueDescription,
  )
  @FoxyFullField('RequiredMaxRepValue')
  final int requiredMaxRepValue;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataQuestTemplateAddonProvidedItemCount,
    description: FoxyConstMessages
        .metadataQuestTemplateAddonProvidedItemCountDescription,
  )
  @FoxyFullField('ProvidedItemCount')
  final int providedItemCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataQuestTemplateAddonSpecialFlags,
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
