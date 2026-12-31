// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _questSemantics = <String, Map<String, ColumnSemantics>>{
  'creature_questender': {
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'creature_queststarter': {
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'gameobject_questender': {
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestGameObjectQuestEnderId),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'gameobject_queststarter': {
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestGameObjectQuestEnderId),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'quest_details': {
    'Emote1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote1),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote2),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote3),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote4),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuQuestTemplateTitle),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'quest_offer_reward': {
    'Emote1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote1),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote2),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote3),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Emote4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestDetailsEmote4),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'quest_request_items': {
    'EmoteOnComplete': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestRequestItemsEmoteOnComplete,
      ),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'EmoteOnIncomplete': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestRequestItemsEmoteOnIncomplete,
      ),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'quest_template': {
    'AllowableRaces': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateAllowableRace,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAllowableRacesDescription,
      ),
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue4,
          ),
        ),
      ],
    ),
    'ItemDrop1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateItemDrop1),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemDrop2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateItemDrop2),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemDrop3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateItemDrop3),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemDrop4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateItemDrop4),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'LogDescription': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateLogDescription,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateLogDescriptionDescription,
      ),
    ),
    'MinLevel': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataAppActivityLogPresentationMinLevel,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateMinLevelDescription,
      ),
    ),
    'POIContinent': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplatePoiContinent,
      ),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'QuestDescription': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateQuestDescription,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateQuestDescriptionDescription,
      ),
    ),
    'QuestInfoID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuQuestInfoTitle),
      reference: ColumnReference(table: 'foxy.dbc_quest_info', column: 'ID'),
    ),
    'QuestLevel': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateQuestLevel),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataQuestQuestTemplateQuestLevelSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateQuestLevelDescription,
      ),
    ),
    'QuestSortID': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateQuestSortId,
      ),
      dependsOn: ['QuestSortID'],
      branches: QuestFieldSemantics.questSortId,
    ),
    'QuestType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateQuestType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameQuestEnumsQuestMethodOptionsValue0),
        1: FoxyMessage.literal('1'),
        2: FoxyMessage.of(FoxyMessageId.gameQuestEnumsQuestMethodOptionsValue2),
      },
    ),
    'RequiredFactionId1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredFactionId1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RequiredFactionId2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredFactionId2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RequiredFactionValue1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredFactionValue1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonRequiredMinRepValueDescription,
      ),
    ),
    'RequiredFactionValue2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredFactionValue2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonRequiredMinRepValueDescription,
      ),
    ),
    'RequiredItemId1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId1,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredItemId2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId2,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredItemId3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId3,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredItemId4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId4,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredItemId5': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId5,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredItemId6': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredItemId6,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredNpcOrGo1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredNpcOrGo1,
      ),
      dependsOn: ['RequiredNpcOrGo1'],
      branches: QuestFieldSemantics.requiredNpcOrGo,
    ),
    'RequiredNpcOrGo2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredNpcOrGo2,
      ),
      dependsOn: ['RequiredNpcOrGo2'],
      branches: QuestFieldSemantics.requiredNpcOrGo,
    ),
    'RequiredNpcOrGo3': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredNpcOrGo3,
      ),
      dependsOn: ['RequiredNpcOrGo3'],
      branches: QuestFieldSemantics.requiredNpcOrGo,
    ),
    'RequiredNpcOrGo4': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRequiredNpcOrGo4,
      ),
      dependsOn: ['RequiredNpcOrGo4'],
      branches: QuestFieldSemantics.requiredNpcOrGo,
    ),
    'RewardChoiceItemID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId1,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardChoiceItemID2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId2,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardChoiceItemID3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId3,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardChoiceItemID4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId4,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardChoiceItemID5': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId5,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardChoiceItemID6': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardChoiceItemId6,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardDisplaySpell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardDisplaySpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardDisplaySpellDescription,
      ),
    ),
    'RewardFactionID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionId1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewardFactionID2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionId2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewardFactionID3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionId3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewardFactionID4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionId4,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewardFactionID5': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionId5,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewardFactionOverride1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionOverride1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateRewardFactionOverride1Description,
      ),
    ),
    'RewardFactionOverride2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionOverride2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateRewardFactionOverride1Description,
      ),
    ),
    'RewardFactionOverride3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionOverride3,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateRewardFactionOverride1Description,
      ),
    ),
    'RewardFactionOverride4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionOverride4,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateRewardFactionOverride1Description,
      ),
    ),
    'RewardFactionOverride5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionOverride5,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateRewardFactionOverride1Description,
      ),
    ),
    'RewardFactionValue1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1Description,
      ),
    ),
    'RewardFactionValue2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1Description,
      ),
    ),
    'RewardFactionValue3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue3,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1Description,
      ),
    ),
    'RewardFactionValue4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue4,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1Description,
      ),
    ),
    'RewardFactionValue5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue5,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardFactionValue1Description,
      ),
    ),
    'RewardItem1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardItem1,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardItem2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardItem2,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardItem3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardItem3,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardItem4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardItem4,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RewardMoney': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardMoney,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardMoneyDescription,
      ),
    ),
    'RewardMoneyDifficulty': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardMoneyDifficulty,
      ),
      values: {
        0: FoxyMessage.literal('0'),
        1: FoxyMessage.literal('1'),
        2: FoxyMessage.literal('2'),
        3: FoxyMessage.literal('3'),
        4: FoxyMessage.literal('4'),
        5: FoxyMessage.literal('5'),
        6: FoxyMessage.literal('6'),
        7: FoxyMessage.literal('7'),
        8: FoxyMessage.literal('8'),
        9: FoxyMessage.literal('9'),
      },
    ),
    'RewardNextQuest': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonNextQuestId,
      ),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'RewardSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardSpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardSpellDescription,
      ),
    ),
    'RewardTitle': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardTitle,
      ),
      reference: ColumnReference(table: 'foxy.dbc_char_titles', column: 'ID'),
    ),
    'RewardXPDifficulty': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateRewardXpDifficulty,
      ),
      values: {
        0: FoxyMessage.literal('0'),
        1: FoxyMessage.literal('1'),
        2: FoxyMessage.literal('2'),
        3: FoxyMessage.literal('3'),
        4: FoxyMessage.literal('4'),
        5: FoxyMessage.literal('5'),
        6: FoxyMessage.literal('6'),
        7: FoxyMessage.literal('7'),
        8: FoxyMessage.literal('8'),
        9: FoxyMessage.literal('9'),
      },
    ),
    'StartItem': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestQuestTemplateStartItem),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'SuggestedGroupNum': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateSuggestedGroupNum,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId
              .metadataQuestQuestTemplateSuggestedGroupNumSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateSuggestedGroupNumDescription,
      ),
    ),
    'TimeAllowed': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateTimeAllowed,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataQuestQuestTemplateTimeAllowedSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateTimeAllowedDescription,
      ),
    ),
    'VerifiedBuild': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuild,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuildDescription,
      ),
    ),
  },
  'quest_template_addon': {
    'AllowableClasses': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateAllowableClass,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonAllowableClassesDescription,
      ),
    ),
    'BreadcrumbForQuestId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonBreadcrumbForQuestId,
      ),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonBreadcrumbForQuestIdDescription,
      ),
    ),
    'ExclusiveGroup': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonExclusiveGroup,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId
              .metadataQuestQuestTemplateAddonExclusiveGroupSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonExclusiveGroupDescription,
      ),
    ),
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'MaxLevel': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataAppActivityLogPresentationMaxLevel,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataQuestQuestTemplateAddonMaxLevelSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonMaxLevelDescription,
      ),
    ),
    'NextQuestID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonNextQuestId,
      ),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonNextQuestIdDescription,
      ),
    ),
    'PrevQuestID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonPrevQuestId,
      ),
      reference: ColumnReference(
        table: 'quest_template',
        column: 'ID',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId
              .metadataQuestQuestTemplateAddonPrevQuestIdNegativeMeaning,
        ),
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonPrevQuestIdDescription,
      ),
    ),
    'ProvidedItemCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonProvidedItemCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonProvidedItemCountDescription,
      ),
    ),
    'RequiredMaxRepFaction': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredMaxRepFaction,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RequiredMaxRepValue': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredMaxRepValue,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonRequiredMaxRepValueDescription,
      ),
    ),
    'RequiredMinRepFaction': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredMinRepFaction,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RequiredMinRepValue': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredMinRepValue,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataQuestQuestTemplateAddonRequiredMinRepValueDescription,
      ),
    ),
    'RequiredSkillID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredSkillId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'RewardMailDelay': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRewardMailDelay,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRewardMailDelayDescription,
      ),
    ),
    'RewardMailTemplateID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRewardMailTemplateId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_mail_template', column: 'ID'),
    ),
    'SourceSpellID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonSourceSpellId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpecialFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonSpecialFlags,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameQuestFlagsQuestSpecialFlagOptionsValue256,
          ),
        ),
      ],
    ),
  },
};
