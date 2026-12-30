import 'package:foxy/feature/game_data/quest/semantics/quest_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'quest_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeTitle')
@FoxyBriefField.text('localeDetails')
@FoxyFullEntity()
class QuestTemplateEntity with _QuestTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.questTemplateQuestType,
    values: QuestEnums.questMethodOptions,
  )
  @FoxyFullField('QuestType')
  final int questType;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateQuestLevel,
    specialValues: {
      -1: FoxyMetadataMessages.questTemplateQuestLevelSpecialValues,
    },
    description: FoxyMetadataMessages.questTemplateQuestLevelDescription,
  )
  @FoxyFullField('QuestLevel')
  final int questLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.activityLogPresentationMinLevel,
    description: FoxyMetadataMessages.questTemplateMinLevelDescription,
  )
  @FoxyFullField('MinLevel')
  final int minLevel;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.questTemplateQuestSortId,
    dependsOn: ['questSortId'],
    branches: QuestFieldSemantics.questSortId,
  )
  @FoxyFullField('QuestSortID')
  final int questSortId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuQuestInfoTitle,
    table: 'foxy.dbc_quest_info',
    column: 'ID',
  )
  @FoxyFullField('QuestInfoID')
  final int questInfoId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateSuggestedGroupNum,
    specialValues: {
      0: FoxyMetadataMessages.questTemplateSuggestedGroupNumSpecialValues,
    },
    description: FoxyMetadataMessages.questTemplateSuggestedGroupNumDescription,
  )
  @FoxyFullField('SuggestedGroupNum')
  final int suggestedGroupNum;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredFactionId1,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredFactionId1')
  final int requiredFactionId1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredFactionId2,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredFactionId2')
  final int requiredFactionId2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRequiredFactionValue1,
    description:
        FoxyMetadataMessages.questTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredFactionValue1')
  final int requiredFactionValue1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRequiredFactionValue2,
    description:
        FoxyMetadataMessages.questTemplateAddonRequiredMinRepValueDescription,
  )
  @FoxyFullField('RequiredFactionValue2')
  final int requiredFactionValue2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateAddonNextQuestId,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('RewardNextQuest')
  final int rewardNextQuest;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.questTemplateRewardXpDifficulty,
    values: QuestEnums.questRewardDifficultyOptions,
  )
  @FoxyFullField('RewardXPDifficulty')
  final int rewardXpDifficulty;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardMoney,
    description: FoxyMetadataMessages.questTemplateRewardMoneyDescription,
  )
  @FoxyFullField('RewardMoney')
  final int rewardMoney;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.questTemplateRewardMoneyDifficulty,
    values: QuestEnums.questRewardDifficultyOptions,
  )
  @FoxyFullField('RewardMoneyDifficulty')
  final int rewardMoneyDifficulty;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardDisplaySpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description:
        FoxyMetadataMessages.questTemplateRewardDisplaySpellDescription,
  )
  @FoxyFullField('RewardDisplaySpell')
  final int rewardDisplaySpell;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyMetadataMessages.questTemplateRewardSpellDescription,
  )
  @FoxyFullField('RewardSpell')
  final int rewardSpell;

  @FoxyFullField('RewardHonor')
  final int rewardHonor;

  @FoxyFullField('RewardKillHonor')
  final double rewardKillHonor;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateStartItem,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('StartItem')
  final int startItem;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.questTemplateFlags,
    flags: QuestFlags.questFlagOptions,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFullField('RequiredPlayerKills')
  final int requiredPlayerKills;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardItem1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardItem1')
  final int rewardItem1;

  @FoxyFullField('RewardAmount1')
  final int rewardAmount1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardItem2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardItem2')
  final int rewardItem2;

  @FoxyFullField('RewardAmount2')
  final int rewardAmount2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardItem3,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardItem3')
  final int rewardItem3;

  @FoxyFullField('RewardAmount3')
  final int rewardAmount3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardItem4,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardItem4')
  final int rewardItem4;

  @FoxyFullField('RewardAmount4')
  final int rewardAmount4;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateItemDrop1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop1')
  final int itemDrop1;

  @FoxyFullField('ItemDropQuantity1')
  final int itemDropQuantity1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateItemDrop2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop2')
  final int itemDrop2;

  @FoxyFullField('ItemDropQuantity2')
  final int itemDropQuantity2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateItemDrop3,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop3')
  final int itemDrop3;

  @FoxyFullField('ItemDropQuantity3')
  final int itemDropQuantity3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateItemDrop4,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemDrop4')
  final int itemDrop4;

  @FoxyFullField('ItemDropQuantity4')
  final int itemDropQuantity4;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID1')
  final int rewardChoiceItemId1;

  @FoxyFullField('RewardChoiceItemQuantity1')
  final int rewardChoiceItemQuantity1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID2')
  final int rewardChoiceItemId2;

  @FoxyFullField('RewardChoiceItemQuantity2')
  final int rewardChoiceItemQuantity2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId3,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID3')
  final int rewardChoiceItemId3;

  @FoxyFullField('RewardChoiceItemQuantity3')
  final int rewardChoiceItemQuantity3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId4,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID4')
  final int rewardChoiceItemId4;

  @FoxyFullField('RewardChoiceItemQuantity4')
  final int rewardChoiceItemQuantity4;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId5,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID5')
  final int rewardChoiceItemId5;

  @FoxyFullField('RewardChoiceItemQuantity5')
  final int rewardChoiceItemQuantity5;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardChoiceItemId6,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RewardChoiceItemID6')
  final int rewardChoiceItemId6;

  @FoxyFullField('RewardChoiceItemQuantity6')
  final int rewardChoiceItemQuantity6;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplatePoiContinent,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('POIContinent')
  final int poiContinent;

  @FoxyFullField('POIx')
  final double poiX;

  @FoxyFullField('POIy')
  final double poiY;

  @FoxyFullField('POIPriority')
  final int poiPriority;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardTitle,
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
    FoxyMetadataMessages.questTemplateRewardFactionId1,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID1')
  final int rewardFactionId1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionValue1,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionValue1Description,
  )
  @FoxyFullField('RewardFactionValue1')
  final int rewardFactionValue1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionOverride1,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionOverride1Description,
  )
  @FoxyFullField('RewardFactionOverride1')
  final int rewardFactionOverride1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardFactionId2,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID2')
  final int rewardFactionId2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionValue2,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionValue1Description,
  )
  @FoxyFullField('RewardFactionValue2')
  final int rewardFactionValue2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionOverride2,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionOverride1Description,
  )
  @FoxyFullField('RewardFactionOverride2')
  final int rewardFactionOverride2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardFactionId3,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID3')
  final int rewardFactionId3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionValue3,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionValue1Description,
  )
  @FoxyFullField('RewardFactionValue3')
  final int rewardFactionValue3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionOverride3,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionOverride1Description,
  )
  @FoxyFullField('RewardFactionOverride3')
  final int rewardFactionOverride3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardFactionId4,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID4')
  final int rewardFactionId4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionValue4,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionValue1Description,
  )
  @FoxyFullField('RewardFactionValue4')
  final int rewardFactionValue4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionOverride4,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionOverride1Description,
  )
  @FoxyFullField('RewardFactionOverride4')
  final int rewardFactionOverride4;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRewardFactionId5,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RewardFactionID5')
  final int rewardFactionId5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionValue5,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionValue1Description,
  )
  @FoxyFullField('RewardFactionValue5')
  final int rewardFactionValue5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateRewardFactionOverride5,
    description:
        FoxyMetadataMessages.questTemplateRewardFactionOverride1Description,
  )
  @FoxyFullField('RewardFactionOverride5')
  final int rewardFactionOverride5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.questTemplateTimeAllowed,
    specialValues: {
      0: FoxyMetadataMessages.questTemplateTimeAllowedSpecialValues,
    },
    description: FoxyMetadataMessages.questTemplateTimeAllowedDescription,
  )
  @FoxyFullField('TimeAllowed')
  final int timeAllowed;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateAllowableRace,
    flags: ItemFlags.allowableRaceOptions,
    description: FoxyMetadataMessages.questTemplateAllowableRacesDescription,
  )
  @FoxyFullField('AllowableRaces')
  final int allowableRaces;

  @FoxyBriefField()
  @FoxyFullField('LogTitle')
  final String logTitle;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.questTemplateLogDescription,
    description: FoxyMetadataMessages.questTemplateLogDescriptionDescription,
  )
  @FoxyFullField('LogDescription')
  final String logDescription;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.questTemplateQuestDescription,
    description: FoxyMetadataMessages.questTemplateQuestDescriptionDescription,
  )
  @FoxyFullField('QuestDescription')
  final String questDescription;

  @FoxyFullField('AreaDescription')
  final String areaDescription;

  @FoxyFullField('QuestCompletionLog')
  final String questCompletionLog;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.questTemplateRequiredNpcOrGo1,
    dependsOn: ['requiredNpcOrGo1'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo1')
  final int requiredNpcOrGo1;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.questTemplateRequiredNpcOrGo2,
    dependsOn: ['requiredNpcOrGo2'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo2')
  final int requiredNpcOrGo2;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.questTemplateRequiredNpcOrGo3,
    dependsOn: ['requiredNpcOrGo3'],
    branches: QuestFieldSemantics.requiredNpcOrGo,
  )
  @FoxyFullField('RequiredNpcOrGo3')
  final int requiredNpcOrGo3;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.questTemplateRequiredNpcOrGo4,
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

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RequiredItemId1')
  final int requiredItemId1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RequiredItemId2')
  final int requiredItemId2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId3,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RequiredItemId3')
  final int requiredItemId3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId4,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RequiredItemId4')
  final int requiredItemId4;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId5,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('RequiredItemId5')
  final int requiredItemId5;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.questTemplateRequiredItemId6,
    table: 'item_template',
    column: 'entry',
  )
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
    FoxyMetadataMessages.creatureTemplateVerifiedBuild,
    description: FoxyMetadataMessages.creatureTemplateVerifiedBuildDescription,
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
