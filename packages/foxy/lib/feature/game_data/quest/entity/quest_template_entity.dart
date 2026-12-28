import 'package:foxy/feature/game_data/quest/semantics/quest_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'quest_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeTitle')
@FoxyBriefField.text('localeDetails')
@FoxyFullEntity()
class QuestTemplateEntity with _QuestTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.enumValues('完成方式', values: QuestEnums.questMethodOptions)
  @FoxyFullField('QuestType')
  final int questType;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '任务等级',
    specialValues: {-1: '随玩家等级动态缩放'},
    description: '任务显示等级，决定任务颜色与经验衰减；填 -1 表示随玩家当前等级动态缩放。',
  )
  @FoxyFullField('QuestLevel')
  final int questLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number('最低等级', description: '角色接取该任务所需的最低等级。')
  @FoxyFullField('MinLevel')
  final int minLevel;

  @FoxyFieldMeaning.conditional(
    '所属区域或任务分类',
    dependsOn: ['questSortId'],
    branches: QuestFieldSemantics.questSortId,
  )
  @FoxyFullField('QuestSortID')
  final int questSortId;

  @FoxyFieldMeaning.reference(
    '任务类型',
    table: 'foxy.dbc_quest_info',
    column: 'ID',
  )
  @FoxyFullField('QuestInfoID')
  final int questInfoId;

  @FoxyFieldMeaning.number(
    '建议组队人数',
    specialValues: {0: '不显示建议人数'},
    description: '任务日志中提示的建议队伍人数；填 0 表示不显示建议人数。',
  )
  @FoxyFullField('SuggestedGroupNum')
  final int suggestedGroupNum;

  @FoxyFieldMeaning.reference('需求阵营 1', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RequiredFactionId1')
  final int requiredFactionId1;

  @FoxyFieldMeaning.reference('需求阵营 2', table: 'foxy.dbc_faction', column: 'ID')
  @FoxyFullField('RequiredFactionId2')
  final int requiredFactionId2;

  @FoxyFieldMeaning.number(
    '需求声望值 1',
    description: '接取任务所需的最低声望点数（3000 友善、9000 尊敬、21000 崇敬、42000 崇拜）。',
  )
  @FoxyFullField('RequiredFactionValue1')
  final int requiredFactionValue1;

  @FoxyFieldMeaning.number(
    '需求声望值 2',
    description: '接取任务所需的最低声望点数（3000 友善、9000 尊敬、21000 崇敬、42000 崇拜）。',
  )
  @FoxyFullField('RequiredFactionValue2')
  final int requiredFactionValue2;

  @FoxyFieldMeaning.reference('后续任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('RewardNextQuest')
  final int rewardNextQuest;

  @FoxyFieldMeaning.enumValues(
    '经验奖励档位',
    values: QuestEnums.questRewardDifficultyOptions,
  )
  @FoxyFullField('RewardXPDifficulty')
  final int rewardXpDifficulty;

  @FoxyFieldMeaning.number(
    '奖励金钱',
    description: '任务金钱奖励，单位为铜币（1 金 = 10000 铜）；填正数为奖励，填负数表示交任务时扣除对应金币。',
  )
  @FoxyFullField('RewardMoney')
  final int rewardMoney;

  @FoxyFieldMeaning.enumValues(
    '金钱奖励档位',
    values: QuestEnums.questRewardDifficultyOptions,
  )
  @FoxyFullField('RewardMoneyDifficulty')
  final int rewardMoneyDifficulty;

  @FoxyFieldMeaning.reference(
    '显示奖励法术',
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: '仅显示在任务奖励面板中的预览法术图标与说明，交任务时不会自动施放；实际生效法术需填在 RewardSpell。',
  )
  @FoxyFullField('RewardDisplaySpell')
  final int rewardDisplaySpell;

  @FoxyFieldMeaning.reference(
    '奖励法术',
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: '提交任务时服务端实际对玩家施放的法术编号（常用于学会技能、传送或触发剧情）。',
  )
  @FoxyFullField('RewardSpell')
  final int rewardSpell;

  @FoxyFullField('RewardHonor')
  final int rewardHonor;

  @FoxyFullField('RewardKillHonor')
  final double rewardKillHonor;

  @FoxyFieldMeaning.reference('起始物品', table: 'item_template', column: 'entry')
  @FoxyFullField('StartItem')
  final int startItem;

  @FoxyFieldMeaning.flags('任务标志', flags: QuestFlags.questFlagOptions)
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFullField('RequiredPlayerKills')
  final int requiredPlayerKills;

  @FoxyFieldMeaning.reference('奖励物品 1', table: 'item_template', column: 'entry')
  @FoxyFullField('RewardItem1')
  final int rewardItem1;

  @FoxyFullField('RewardAmount1')
  final int rewardAmount1;

  @FoxyFieldMeaning.reference('奖励物品 2', table: 'item_template', column: 'entry')
  @FoxyFullField('RewardItem2')
  final int rewardItem2;

  @FoxyFullField('RewardAmount2')
  final int rewardAmount2;

  @FoxyFieldMeaning.reference('奖励物品 3', table: 'item_template', column: 'entry')
  @FoxyFullField('RewardItem3')
  final int rewardItem3;

  @FoxyFullField('RewardAmount3')
  final int rewardAmount3;

  @FoxyFieldMeaning.reference('奖励物品 4', table: 'item_template', column: 'entry')
  @FoxyFullField('RewardItem4')
  final int rewardItem4;

  @FoxyFullField('RewardAmount4')
  final int rewardAmount4;

  @FoxyFieldMeaning.reference(
    '额外掉落物品 1',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop1')
  final int itemDrop1;

  @FoxyFullField('ItemDropQuantity1')
  final int itemDropQuantity1;

  @FoxyFieldMeaning.reference(
    '额外掉落物品 2',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop2')
  final int itemDrop2;

  @FoxyFullField('ItemDropQuantity2')
  final int itemDropQuantity2;

  @FoxyFieldMeaning.reference(
    '额外掉落物品 3',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop3')
  final int itemDrop3;

  @FoxyFullField('ItemDropQuantity3')
  final int itemDropQuantity3;

  @FoxyFieldMeaning.reference(
    '额外掉落物品 4',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop4')
  final int itemDrop4;

  @FoxyFullField('ItemDropQuantity4')
  final int itemDropQuantity4;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 1',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID1')
  final int rewardChoiceItemId1;

  @FoxyFullField('RewardChoiceItemQuantity1')
  final int rewardChoiceItemQuantity1;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 2',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID2')
  final int rewardChoiceItemId2;

  @FoxyFullField('RewardChoiceItemQuantity2')
  final int rewardChoiceItemQuantity2;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 3',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID3')
  final int rewardChoiceItemId3;

  @FoxyFullField('RewardChoiceItemQuantity3')
  final int rewardChoiceItemQuantity3;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 4',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID4')
  final int rewardChoiceItemId4;

  @FoxyFullField('RewardChoiceItemQuantity4')
  final int rewardChoiceItemQuantity4;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 5',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID5')
  final int rewardChoiceItemId5;

  @FoxyFullField('RewardChoiceItemQuantity5')
  final int rewardChoiceItemQuantity5;

  @FoxyFieldMeaning.reference(
    '可选奖励物品 6',
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID6')
  final int rewardChoiceItemId6;

  @FoxyFullField('RewardChoiceItemQuantity6')
  final int rewardChoiceItemQuantity6;

  @FoxyFieldMeaning.reference('标记地图', table: 'foxy.dbc_map', column: 'ID')
  @FoxyFullField('POIContinent')
  final int poiContinent;

  @FoxyFullField('POIx')
  final double poiX;

  @FoxyFullField('POIy')
  final double poiY;

  @FoxyFullField('POIPriority')
  final int poiPriority;

  @FoxyFieldMeaning.reference(
    '奖励称号',
    table: 'foxy.dbc_char_titles',
    column: 'ID',
  )
  @FoxyFullField('RewardTitle')
  final int rewardTitle;

  @FoxyFullField('RewardTalents')
  final int rewardTalents;

  @FoxyFullField('RewardArenaPoints')
  final int rewardArenaPoints;

  @FoxyFieldMeaning.reference(
    '奖励声望阵营 1',
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID1')
  final int rewardFactionId1;

  @FoxyFieldMeaning.number(
    '奖励声望档位 1',
    description:
        '查表声望奖励档位（非直接点数）；正数加声望、负数扣声望，需在下方 RewardFactionOverride 填值才能按精确点数覆盖。',
  )
  @FoxyFullField('RewardFactionValue1')
  final int rewardFactionValue1;

  @FoxyFieldMeaning.number(
    '声望覆盖值 1',
    description:
        '直接覆盖声望奖励的精确数值，单位为 1/100 声望点（例如填 25000 表示实际奖励 250 点声望）；填 0 时按档位计算。',
  )
  @FoxyFullField('RewardFactionOverride1')
  final int rewardFactionOverride1;

  @FoxyFieldMeaning.reference(
    '奖励声望阵营 2',
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID2')
  final int rewardFactionId2;

  @FoxyFieldMeaning.number(
    '奖励声望档位 2',
    description:
        '查表声望奖励档位（非直接点数）；正数加声望、负数扣声望，需在下方 RewardFactionOverride 填值才能按精确点数覆盖。',
  )
  @FoxyFullField('RewardFactionValue2')
  final int rewardFactionValue2;

  @FoxyFieldMeaning.number(
    '声望覆盖值 2',
    description:
        '直接覆盖声望奖励的精确数值，单位为 1/100 声望点（例如填 25000 表示实际奖励 250 点声望）；填 0 时按档位计算。',
  )
  @FoxyFullField('RewardFactionOverride2')
  final int rewardFactionOverride2;

  @FoxyFieldMeaning.reference(
    '奖励声望阵营 3',
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID3')
  final int rewardFactionId3;

  @FoxyFieldMeaning.number(
    '奖励声望档位 3',
    description:
        '查表声望奖励档位（非直接点数）；正数加声望、负数扣声望，需在下方 RewardFactionOverride 填值才能按精确点数覆盖。',
  )
  @FoxyFullField('RewardFactionValue3')
  final int rewardFactionValue3;

  @FoxyFieldMeaning.number(
    '声望覆盖值 3',
    description:
        '直接覆盖声望奖励的精确数值，单位为 1/100 声望点（例如填 25000 表示实际奖励 250 点声望）；填 0 时按档位计算。',
  )
  @FoxyFullField('RewardFactionOverride3')
  final int rewardFactionOverride3;

  @FoxyFieldMeaning.reference(
    '奖励声望阵营 4',
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID4')
  final int rewardFactionId4;

  @FoxyFieldMeaning.number(
    '奖励声望档位 4',
    description:
        '查表声望奖励档位（非直接点数）；正数加声望、负数扣声望，需在下方 RewardFactionOverride 填值才能按精确点数覆盖。',
  )
  @FoxyFullField('RewardFactionValue4')
  final int rewardFactionValue4;

  @FoxyFieldMeaning.number(
    '声望覆盖值 4',
    description:
        '直接覆盖声望奖励的精确数值，单位为 1/100 声望点（例如填 25000 表示实际奖励 250 点声望）；填 0 时按档位计算。',
  )
  @FoxyFullField('RewardFactionOverride4')
  final int rewardFactionOverride4;

  @FoxyFieldMeaning.reference(
    '奖励声望阵营 5',
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID5')
  final int rewardFactionId5;

  @FoxyFieldMeaning.number(
    '奖励声望档位 5',
    description:
        '查表声望奖励档位（非直接点数）；正数加声望、负数扣声望，需在下方 RewardFactionOverride 填值才能按精确点数覆盖。',
  )
  @FoxyFullField('RewardFactionValue5')
  final int rewardFactionValue5;

  @FoxyFieldMeaning.number(
    '声望覆盖值 5',
    description:
        '直接覆盖声望奖励的精确数值，单位为 1/100 声望点（例如填 25000 表示实际奖励 250 点声望）；填 0 时按档位计算。',
  )
  @FoxyFullField('RewardFactionOverride5')
  final int rewardFactionOverride5;

  @FoxyFieldMeaning.number(
    '时间限制',
    specialValues: {0: '无时间限制'},
    description: '限时任务的倒计时上限，单位为秒；填 0 表示不限时。',
  )
  @FoxyFullField('TimeAllowed')
  final int timeAllowed;

  @FoxyFieldMeaning.flags(
    '允许种族',
    flags: ItemFlags.allowableRaceOptions,
    description: '允许接取该任务的种族位掩码；填 0 表示所有种族均可接取。',
  )
  @FoxyFullField('AllowableRaces')
  final int allowableRaces;

  @FoxyBriefField()
  @FoxyFullField('LogTitle')
  final String logTitle;

  @FoxyFieldMeaning.text(
    '目标简介',
    description: '任务日志中的简短目标说明；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('LogDescription')
  final String logDescription;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '任务描述',
    description: '接取任务时 NPC 展示的完整正文；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('QuestDescription')
  final String questDescription;

  @FoxyFullField('AreaDescription')
  final String areaDescription;

  @FoxyFullField('QuestCompletionLog')
  final String questCompletionLog;

  @FoxyFieldMeaning.conditional(
    '需求生物或游戏对象 1',
    dependsOn: ['requiredNpcOrGo1'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo1')
  final int requiredNpcOrGo1;

  @FoxyFieldMeaning.conditional(
    '需求生物或游戏对象 2',
    dependsOn: ['requiredNpcOrGo2'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo2')
  final int requiredNpcOrGo2;

  @FoxyFieldMeaning.conditional(
    '需求生物或游戏对象 3',
    dependsOn: ['requiredNpcOrGo3'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo3')
  final int requiredNpcOrGo3;

  @FoxyFieldMeaning.conditional(
    '需求生物或游戏对象 4',
    dependsOn: ['requiredNpcOrGo4'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo4')
  final int requiredNpcOrGo4;

  @FoxyFullField('RequiredNpcOrGoCount1')
  final int requiredNpcOrGoCount1;

  @FoxyFullField('RequiredNpcOrGoCount2')
  final int requiredNpcOrGoCount2;

  @FoxyFullField('RequiredNpcOrGoCount3')
  final int requiredNpcOrGoCount3;

  @FoxyFullField('RequiredNpcOrGoCount4')
  final int requiredNpcOrGoCount4;

  @FoxyFieldMeaning.reference('需求物品 1', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId1')
  final int requiredItemId1;

  @FoxyFieldMeaning.reference('需求物品 2', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId2')
  final int requiredItemId2;

  @FoxyFieldMeaning.reference('需求物品 3', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId3')
  final int requiredItemId3;

  @FoxyFieldMeaning.reference('需求物品 4', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId4')
  final int requiredItemId4;

  @FoxyFieldMeaning.reference('需求物品 5', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId5')
  final int requiredItemId5;

  @FoxyFieldMeaning.reference('需求物品 6', table: 'item_template', column: 'entry')
  @FoxyFullField('RequiredItemId6')
  final int requiredItemId6;

  @FoxyFullField('RequiredItemCount1')
  final int requiredItemCount1;

  @FoxyFullField('RequiredItemCount2')
  final int requiredItemCount2;

  @FoxyFullField('RequiredItemCount3')
  final int requiredItemCount3;

  @FoxyFullField('RequiredItemCount4')
  final int requiredItemCount4;

  @FoxyFullField('RequiredItemCount5')
  final int requiredItemCount5;

  @FoxyFullField('RequiredItemCount6')
  final int requiredItemCount6;

  @FoxyFullField('Unknown0')
  final int unknown0;

  @FoxyFullField('ObjectiveText1')
  final String objectiveText1;

  @FoxyFullField('ObjectiveText2')
  final String objectiveText2;

  @FoxyFullField('ObjectiveText3')
  final String objectiveText3;

  @FoxyFullField('ObjectiveText4')
  final String objectiveText4;

  @FoxyFieldMeaning.number(
    '校验版本号',
    description: '数据来源的客户端版本号，仅用于数据溯源标记，不影响游戏内行为。',
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const QuestTemplateEntity({
    this.id = 0,
    this.questType = 2,
    this.questLevel = 1,
    this.minLevel = 0,
    this.questSortId = 0,
    this.questInfoId = 0,
    this.suggestedGroupNum = 0,
    this.requiredFactionId1 = 0,
    this.requiredFactionId2 = 0,
    this.requiredFactionValue1 = 0,
    this.requiredFactionValue2 = 0,
    this.rewardNextQuest = 0,
    this.rewardXpDifficulty = 0,
    this.rewardMoney = 0,
    this.rewardMoneyDifficulty = 0,
    this.rewardDisplaySpell = 0,
    this.rewardSpell = 0,
    this.rewardHonor = 0,
    this.rewardKillHonor = 0,
    this.startItem = 0,
    this.flags = 0,
    this.requiredPlayerKills = 0,
    this.rewardItem1 = 0,
    this.rewardAmount1 = 0,
    this.rewardItem2 = 0,
    this.rewardAmount2 = 0,
    this.rewardItem3 = 0,
    this.rewardAmount3 = 0,
    this.rewardItem4 = 0,
    this.rewardAmount4 = 0,
    this.itemDrop1 = 0,
    this.itemDropQuantity1 = 0,
    this.itemDrop2 = 0,
    this.itemDropQuantity2 = 0,
    this.itemDrop3 = 0,
    this.itemDropQuantity3 = 0,
    this.itemDrop4 = 0,
    this.itemDropQuantity4 = 0,
    this.rewardChoiceItemId1 = 0,
    this.rewardChoiceItemQuantity1 = 0,
    this.rewardChoiceItemId2 = 0,
    this.rewardChoiceItemQuantity2 = 0,
    this.rewardChoiceItemId3 = 0,
    this.rewardChoiceItemQuantity3 = 0,
    this.rewardChoiceItemId4 = 0,
    this.rewardChoiceItemQuantity4 = 0,
    this.rewardChoiceItemId5 = 0,
    this.rewardChoiceItemQuantity5 = 0,
    this.rewardChoiceItemId6 = 0,
    this.rewardChoiceItemQuantity6 = 0,
    this.poiContinent = 0,
    this.poiX = 0,
    this.poiY = 0,
    this.poiPriority = 0,
    this.rewardTitle = 0,
    this.rewardTalents = 0,
    this.rewardArenaPoints = 0,
    this.rewardFactionId1 = 0,
    this.rewardFactionValue1 = 0,
    this.rewardFactionOverride1 = 0,
    this.rewardFactionId2 = 0,
    this.rewardFactionValue2 = 0,
    this.rewardFactionOverride2 = 0,
    this.rewardFactionId3 = 0,
    this.rewardFactionValue3 = 0,
    this.rewardFactionOverride3 = 0,
    this.rewardFactionId4 = 0,
    this.rewardFactionValue4 = 0,
    this.rewardFactionOverride4 = 0,
    this.rewardFactionId5 = 0,
    this.rewardFactionValue5 = 0,
    this.rewardFactionOverride5 = 0,
    this.timeAllowed = 0,
    this.allowableRaces = 0,
    this.logTitle = '',
    this.logDescription = '',
    this.questDescription = '',
    this.areaDescription = '',
    this.questCompletionLog = '',
    this.requiredNpcOrGo1 = 0,
    this.requiredNpcOrGo2 = 0,
    this.requiredNpcOrGo3 = 0,
    this.requiredNpcOrGo4 = 0,
    this.requiredNpcOrGoCount1 = 0,
    this.requiredNpcOrGoCount2 = 0,
    this.requiredNpcOrGoCount3 = 0,
    this.requiredNpcOrGoCount4 = 0,
    this.requiredItemId1 = 0,
    this.requiredItemId2 = 0,
    this.requiredItemId3 = 0,
    this.requiredItemId4 = 0,
    this.requiredItemId5 = 0,
    this.requiredItemId6 = 0,
    this.requiredItemCount1 = 0,
    this.requiredItemCount2 = 0,
    this.requiredItemCount3 = 0,
    this.requiredItemCount4 = 0,
    this.requiredItemCount5 = 0,
    this.requiredItemCount6 = 0,
    this.unknown0 = 0,
    this.objectiveText1 = '',
    this.objectiveText2 = '',
    this.objectiveText3 = '',
    this.objectiveText4 = '',
    this.verifiedBuild = 0,
  });

  factory QuestTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _QuestTemplateEntityMixin.fromJson(json);
}

extension BriefQuestTemplateEntityDisplay on BriefQuestTemplateEntity {
  String get displayDescription =>
      localeDetails.isNotEmpty ? localeDetails : questDescription;

  String get displayTitle => localeTitle.isNotEmpty ? localeTitle : logTitle;
}
