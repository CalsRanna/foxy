import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'quest_template_addon_entity.g.dart';

/// QuestTemplateAddon model
/// quest_template_addon table, 1:1 with quest_template, sharing the ID
/// primary key.

@FoxyBriefEntity()
@FoxyFullEntity()
class QuestTemplateAddonEntity with _QuestTemplateAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '最高等级',
    specialValues: {0: '不限最高等级'},
    description: '允许接取该任务的最高等级；超过该等级后无法接取，填 0 表示不限制。',
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.flags(
    '允许职业',
    flags: ItemFlags.allowableClassOptions,
    description: '允许接取该任务的职业位掩码；填 0 表示所有职业均可接取。',
  )
  @FoxyFullField('AllowableClasses')
  final int allowableClasses;

  @FoxyFieldMeaning.reference('接取法术', table: 'foxy.dbc_spell', column: 'ID')
  @FoxyFullField('SourceSpellID')
  final int sourceSpellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '前置任务',
    table: 'quest_template',
    column: 'ID',
    negativeMeaning: '要求前置任务已接取',
    description: '前置任务编号；正数表示必须已完成该任务，负数表示必须正在进行该任务。',
  )
  @FoxyFullField('PrevQuestID')
  final int prevQuestId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '后续任务',
    table: 'quest_template',
    column: 'ID',
    description: '后续任务编号；正数表示交任务后自动弹出该后续任务，负数表示接取本任务后即可同步接取。',
  )
  @FoxyFullField('NextQuestID')
  final int nextQuestId;

  @FoxyFieldMeaning.number(
    '互斥分组',
    specialValues: {0: '不参与互斥分组'},
    description: '互斥或联动任务组编号；正数表示同组互斥（完成任一则其余不可接），负数表示同组全部完成后才能解锁后续任务。',
  )
  @FoxyFullField('ExclusiveGroup')
  final int exclusiveGroup;

  @FoxyFieldMeaning.reference(
    '引导任务',
    table: 'quest_template',
    column: 'ID',
    description: '引导任务指向的目标主任务；当玩家已接取或完成目标任务后，本引导任务将无法再接取。',
  )
  @FoxyFullField('BreadcrumbForQuestId')
  final int breadcrumbForQuestId;

  @FoxyFieldMeaning.reference(
    '奖励邮件模板',
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('RewardMailTemplateID')
  final int rewardMailTemplateId;

  @FoxyFieldMeaning.number('邮件延迟', description: '完成任务后延迟发送奖励邮件的时间，单位为秒。')
  @FoxyFullField('RewardMailDelay')
  final int rewardMailDelay;

  @FoxyFieldMeaning.reference(
    '需求技能线',
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkillID')
  final int requiredSkillId;

  @FoxyFullField('RequiredSkillPoints')
  final int requiredSkillPoints;

  @FoxyFieldMeaning.reference('最低声望阵营', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RequiredMinRepFaction')
  final int requiredMinRepFaction;

  @FoxyFieldMeaning.reference('最高声望阵营', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RequiredMaxRepFaction')
  final int requiredMaxRepFaction;

  @FoxyFieldMeaning.number(
    '最低声望值',
    description: '接取任务所需的最低声望点数（3000 友善、9000 尊敬、21000 崇敬、42000 崇拜）。',
  )
  @FoxyFullField('RequiredMinRepValue')
  final int requiredMinRepValue;

  @FoxyFieldMeaning.number('最高声望值', description: '接取任务允许的最高声望点数上限；达到或超过后不可再接取。')
  @FoxyFullField('RequiredMaxRepValue')
  final int requiredMaxRepValue;

  @FoxyFieldMeaning.number(
    '发放物品数量',
    description: '接取任务时自动发放起始物品（StartItem）的数量；填 0 时默认发放 1 个。',
  )
  @FoxyFullField('ProvidedItemCount')
  final int providedItemCount;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags('任务特殊标志', flags: QuestFlags.questSpecialFlagOptions)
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
