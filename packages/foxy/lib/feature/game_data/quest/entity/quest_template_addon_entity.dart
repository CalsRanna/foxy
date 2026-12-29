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
    FoxyMsg.metadataCreatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataActivityLogPresentationMaxLevel,
    specialValues: {0: FoxyMsg.metadataQuestTemplateAddonMaxLevelSpecialValues},
    description: FoxyMsg.metadataQuestTemplateAddonMaxLevelDescription,
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataItemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
    description: FoxyMsg.metadataQuestTemplateAddonAllowableClassesDescription,
  )
  @FoxyFullField('AllowableClasses')
  final int allowableClasses;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonSourceSpellId,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SourceSpellID')
  final int sourceSpellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonPrevQuestId,
    table: 'quest_template',
    column: 'ID',
    negativeMeaning:
        FoxyMsg.metadataQuestTemplateAddonPrevQuestIdNegativeMeaning,
    description: FoxyMsg.metadataQuestTemplateAddonPrevQuestIdDescription,
  )
  @FoxyFullField('PrevQuestID')
  final int prevQuestId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonNextQuestId,
    table: 'quest_template',
    column: 'ID',
    description: FoxyMsg.metadataQuestTemplateAddonNextQuestIdDescription,
  )
  @FoxyFullField('NextQuestID')
  final int nextQuestId;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataQuestTemplateAddonExclusiveGroup,
    specialValues: {
      0: FoxyMsg.metadataQuestTemplateAddonExclusiveGroupSpecialValues,
    },
    description: FoxyMsg.metadataQuestTemplateAddonExclusiveGroupDescription,
  )
  @FoxyFullField('ExclusiveGroup')
  final int exclusiveGroup;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonBreadcrumbForQuestId,
    table: 'quest_template',
    column: 'ID',
    description:
        FoxyMsg.metadataQuestTemplateAddonBreadcrumbForQuestIdDescription,
  )
  @FoxyFullField('BreadcrumbForQuestId')
  final int breadcrumbForQuestId;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonRewardMailTemplateId,
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('RewardMailTemplateID')
  final int rewardMailTemplateId;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataQuestTemplateAddonRewardMailDelay,
    description: FoxyMsg.metadataQuestTemplateAddonRewardMailDelayDescription,
  )
  @FoxyFullField('RewardMailDelay')
  final int rewardMailDelay;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonRequiredSkillId,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkillID')
  final int requiredSkillId;

  @FoxyFullField('RequiredSkillPoints')
  final int requiredSkillPoints;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonRequiredMinRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMinRepFaction')
  final int requiredMinRepFaction;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataQuestTemplateAddonRequiredMaxRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredMaxRepFaction')
  final int requiredMaxRepFaction;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataQuestTemplateAddonRequiredMinRepValue,
    description:
        FoxyMsg.metadataQuestTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredMinRepValue')
  final int requiredMinRepValue;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataQuestTemplateAddonRequiredMaxRepValue,
    description:
        FoxyMsg.metadataQuestTemplateAddonRequiredMaxRepValueDescription,
  )
  @FoxyFullField('RequiredMaxRepValue')
  final int requiredMaxRepValue;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataQuestTemplateAddonProvidedItemCount,
    description: FoxyMsg.metadataQuestTemplateAddonProvidedItemCountDescription,
  )
  @FoxyFullField('ProvidedItemCount')
  final int providedItemCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataQuestTemplateAddonSpecialFlags,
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
