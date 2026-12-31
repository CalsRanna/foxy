// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _worldSemantics = <String, Map<String, ColumnSemantics>>{
  'achievement_reward': {
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAchievementTitle),
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
    'ItemID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureQuestItemItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'MailTemplateID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataLootMailLootTemplateEntry),
      reference: ColumnReference(table: 'foxy.dbc_mail_template', column: 'ID'),
    ),
    'Sender': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementRewardSender),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'TitleA': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementRewardTitleA),
      reference: ColumnReference(table: 'foxy.dbc_char_titles', column: 'ID'),
    ),
    'TitleH': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementRewardTitleH),
      reference: ColumnReference(table: 'foxy.dbc_char_titles', column: 'ID'),
    ),
  },
  'areatrigger': {
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
  },
  'areatrigger_involvedrelation': {
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTriggerQuestId),
      reference: ColumnReference(table: 'areatrigger', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTriggerQuestQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'areatrigger_tavern': {
    'faction': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTriggerTavernFaction,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameAreaTableOptionsAreaTeamOptionsValue0,
        ),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsBoth),
      },
    ),
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTriggerQuestId),
      reference: ColumnReference(table: 'areatrigger', column: 'entry'),
    ),
  },
  'areatrigger_teleport': {
    'ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTriggerQuestId),
      reference: ColumnReference(table: 'areatrigger', column: 'entry'),
    ),
    'target_map': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTriggerTeleportTargetMap,
      ),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'target_orientation': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataRuleSmartScriptTargetO),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataWorldAreaTriggerTeleportTargetOrientationDescription,
      ),
    ),
  },
  'dungeon_access_requirements': {
    'dungeon_access_id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessRequirementDungeonAccessId,
      ),
      reference: ColumnReference(
        table: 'dungeon_access_template',
        column: 'id',
      ),
    ),
    'faction': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTriggerTavernFaction,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsBoth),
      },
    ),
    'leader_only': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessRequirementLeaderOnly,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataWorldDungeonAccessRequirementLeaderOnlyDescription,
      ),
    ),
    'priority': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessRequirementPriority,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessRequirementPriorityDescription,
      ),
    ),
    'requirement_id': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataRuleConditionConditionTarget),
      dependsOn: ['requirement_type'],
      branches: DungeonAccessFieldSemantics.requirementId,
    ),
    'requirement_note': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessRequirementRequirementNote,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataWorldDungeonAccessRequirementRequirementNoteDescription,
      ),
    ),
    'requirement_type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementCriteriaType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameDungeonAccessOptionsRequirementTypesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameDungeonAccessOptionsRequirementTypesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameDungeonAccessOptionsRequirementTypesValue2,
        ),
      },
    ),
  },
  'dungeon_access_template': {
    'difficulty': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateDifficulty,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue1,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue2,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameConditionValuesConditionDifficultyOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue8,
        ),
      },
    ),
    'map_id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateMapId,
      ),
      reference: ColumnReference(table: 'instance_template', column: 'map'),
    ),
    'max_level': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataAppActivityLogPresentationMaxLevel,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateMaxLevelDescription,
      ),
    ),
    'min_avg_item_level': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateMinAvgItemLevel,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataWorldDungeonAccessTemplateMinAvgItemLevelDescription,
      ),
    ),
    'min_level': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataAppActivityLogPresentationMinLevel,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateMinLevelDescription,
      ),
    ),
  },
  'foxy.dbc_achievement': {
    'Category': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementCategory),
      reference: ColumnReference(
        table: 'foxy.dbc_achievement_category',
        column: 'ID',
      ),
    ),
    'Faction': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuDbcFactionTitle),
      values: {
        -1: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsBoth),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
      },
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue512,
          ),
        ),
      ],
    ),
    'IconID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementIconId),
      reference: ColumnReference(table: 'foxy.dbc_spell_icon', column: 'ID'),
    ),
    'Instance_ID': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementInstanceId),
      dependsOn: ['Instance_ID'],
      branches: AchievementFieldSemantics.instanceId,
    ),
    'Shares_criteria': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementSharesCriteria,
      ),
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
    'Supercedes': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementSupercedes),
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
  },
  'foxy.dbc_achievement_category': {
    'Parent': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCategoryParent,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_achievement_category',
        column: 'ID',
      ),
    ),
  },
  'foxy.dbc_achievement_criteria': {
    'Achievement_ID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAchievementTitle),
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
    'Asset_ID': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaAssetId,
      ),
      dependsOn: ['Type'],
      branches: AchievementFieldSemantics.asset,
    ),
    'Fail_asset': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaFailAsset,
      ),
      dependsOn: ['Fail_event'],
      branches: AchievementFieldSemantics.conditionAsset,
    ),
    'Fail_event': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaFailEvent,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue4,
        ),
        9: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue10,
        ),
        13: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue13,
        ),
      },
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaFlags,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameAchievementOptionsAchievementFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameAchievementOptionsAchievementCriteriaFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameAchievementOptionsAchievementCriteriaFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameAchievementOptionsAchievementCriteriaFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameAchievementOptionsAchievementCriteriaFlagOptionsValue32,
          ),
        ),
      ],
    ),
    'Start_asset': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaStartAsset,
      ),
      dependsOn: ['Start_event'],
      branches: AchievementFieldSemantics.conditionAsset,
    ),
    'Start_event': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaStartEvent,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue4,
        ),
        9: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue10,
        ),
        13: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaConditionOptionsValue13,
        ),
      },
    ),
    'Timer_asset_ID': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaTimerAssetId,
      ),
      dependsOn: ['Timer_start_event', 'Timer_time'],
      branches: AchievementFieldSemantics.timerAsset,
    ),
    'Timer_start_event': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaTimerStartEvent,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue2,
        ),
        5: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
        ),
        9: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
        ),
      },
    ),
    'Timer_time': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAchievementCriteriaTimerTime,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataWorldAchievementCriteriaTimerTimeSpecialValues,
        ),
      },
    ),
    'Type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAchievementCriteriaType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue1,
        ),
        5: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue5,
        ),
        7: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue11,
        ),
        13: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue20,
        ),
        23: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue24,
        ),
        26: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
        ),
        29: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
        ),
        30: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
        ),
        42: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue57,
        ),
        59: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue63,
        ),
        65: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue70,
        ),
        72: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue72,
        ),
        74: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue78,
        ),
        80: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue80,
        ),
        82: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue91,
        ),
        93: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue110,
        ),
        112: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue115,
        ),
        117: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue117,
        ),
        119: FoxyMessage.of(
          FoxyMessageId
              .gameAchievementOptionsAchievementCriteriaTypeOptionsValue119,
        ),
      },
    ),
  },
  'foxy.dbc_area_table': {
    'AmbienceID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataReferencePickerAmbientSound),
      reference: ColumnReference(
        table: 'foxy.dbc_sound_ambience',
        column: 'ID',
      ),
    ),
    'ContinentID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableContinentId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'FactionGroupMask': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTableFactionGroupMask,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameAreaTableOptionsAreaTeamOptionsValue0,
        ),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsBoth),
      },
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameAreaTableOptionsAreaFlagOptionsValue1073741824,
          ),
        ),
      ],
    ),
    'IntroSound': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableIntroSound),
      reference: ColumnReference(
        table: 'foxy.dbc_zone_intro_music_table',
        column: 'ID',
      ),
    ),
    'LightID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataReferencePickerLight),
      reference: ColumnReference(table: 'foxy.dbc_light', column: 'ID'),
    ),
    'LiquidTypeID0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableLiquidTypeId0),
      reference: ColumnReference(table: 'foxy.dbc_liquid_type', column: 'ID'),
    ),
    'LiquidTypeID1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableLiquidTypeId1),
      reference: ColumnReference(table: 'foxy.dbc_liquid_type', column: 'ID'),
    ),
    'LiquidTypeID2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableLiquidTypeId2),
      reference: ColumnReference(table: 'foxy.dbc_liquid_type', column: 'ID'),
    ),
    'LiquidTypeID3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableLiquidTypeId3),
      reference: ColumnReference(table: 'foxy.dbc_liquid_type', column: 'ID'),
    ),
    'ParentAreaID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldAreaTableParentAreaId),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'SoundProviderPref': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTableSoundProviderPref,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_sound_provider_preferences',
        column: 'ID',
      ),
    ),
    'SoundProviderPrefUnderwater': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldAreaTableSoundProviderPrefUnderwater,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_sound_provider_preferences',
        column: 'ID',
      ),
    ),
    'ZoneMusic': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataReferencePickerRegionalMusic),
      reference: ColumnReference(table: 'foxy.dbc_zone_music', column: 'ID'),
    ),
  },
  'foxy.dbc_faction': {
    'ParentFactionID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionParentFactionId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'ReputationClassMask0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationClassMask0,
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
    ),
    'ReputationClassMask1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationClassMask1,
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
    ),
    'ReputationClassMask2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationClassMask2,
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
    ),
    'ReputationClassMask3': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationClassMask3,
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
    ),
    'ReputationFlags0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationFlags0,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue128,
          ),
        ),
      ],
    ),
    'ReputationFlags1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationFlags1,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue128,
          ),
        ),
      ],
    ),
    'ReputationFlags2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationFlags2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue128,
          ),
        ),
      ],
    ),
    'ReputationFlags3': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationFlags3,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsReputationFlagsValue128,
          ),
        ),
      ],
    ),
    'ReputationRaceMask0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationRaceMask0,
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
    ),
    'ReputationRaceMask1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationRaceMask1,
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
    ),
    'ReputationRaceMask2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationRaceMask2,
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
    ),
    'ReputationRaceMask3': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionReputationRaceMask3,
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
    ),
  },
  'foxy.dbc_faction_template': {
    'Enemies0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateEnemies0,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Enemies1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateEnemies1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Enemies2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateEnemies2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Enemies3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateEnemies3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'EnemyGroup': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateEnemyGroup,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue8,
          ),
        ),
      ],
    ),
    'Faction': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuDbcFactionTitle),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'FactionGroup': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFactionGroup,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue8,
          ),
        ),
      ],
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldDbcFactionTemplateFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionTemplateFlagsValue8192,
          ),
        ),
      ],
    ),
    'Friend0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFriend0,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Friend1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFriend1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Friend2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFriend2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'Friend3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFriend3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'FriendGroup': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDbcFactionTemplateFriendGroup,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameFactionOptionsFactionMasksValue8,
          ),
        ),
      ],
    ),
  },
  'game_event': {
    'announce': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventAnnounce),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsAnnounceModesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsAnnounceModesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsAnnounceModesValue2,
        ),
      },
    ),
    'end_time': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventEndTime),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventEndTimeDescription,
      ),
    ),
    'holiday': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuHolidayTitle),
      reference: ColumnReference(table: 'foxy.dbc_holidays', column: 'ID'),
    ),
    'holidayStage': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventHolidayStage),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventHolidayStageDescription,
      ),
    ),
    'length': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextDuration),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventLengthDescription,
      ),
    ),
    'occurence': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventOccurence),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventOccurenceDescription,
      ),
    ),
    'start_time': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventStartTime),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventStartTimeDescription,
      ),
    ),
    'world_event': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataRuleSmartScriptEventType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameGameEventOptionsWorldEventTypesValue5,
        ),
      },
    ),
  },
  'game_event_creature': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(
        table: 'game_event',
        column: 'eventEntry',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId.metadataWorldGameEventCreatureEventEntryNegativeMeaning,
        ),
      ),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTitle),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
  },
  'game_event_creature_quest': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTemplateTitle),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'game_event_gameobject': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(
        table: 'game_event',
        column: 'eventEntry',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId.metadataWorldGameEventCreatureEventEntryNegativeMeaning,
        ),
      ),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameObjectTitle),
      reference: ColumnReference(table: 'gameobject', column: 'guid'),
    ),
  },
  'game_event_gameobject_quest': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventGameObjectQuestId,
      ),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'quest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'game_event_npc_vendor': {
    'ExtendedCost': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorExtendedCost,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_item_extended_cost',
        column: 'ID',
      ),
    ),
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameEventNpcVendorGuid),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'item': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureQuestItemItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'game_event_pool': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'pool_entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuPoolTemplateTitle),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
  },
  'game_event_prerequisite': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'prerequisite_event': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameEventPrerequisitePrerequisiteEvent,
      ),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
  },
  'game_event_seasonal_questrelation': {
    'eventEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameEventTitle),
      reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
    ),
    'questId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
  },
  'game_tele': {
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
  },
  'gameobject': {
    'animprogress': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectAnimProgress),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectAnimProgressDescription,
      ),
    ),
    'areaId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAreaId),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameObjectTemplateTitle),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'orientation': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureOrientation),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectOrientationDescription,
      ),
    ),
    'phaseMask': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreaturePhaseMask),
      specialValues: {
        1: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreaturePhaseMaskSpecialValues,
        ),
        65535: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureVisibleInAllPhases,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectPhaseMaskDescription,
      ),
    ),
    'rotation0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectRotation0),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectRotation0Description,
      ),
    ),
    'rotation1': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectRotation1),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectRotation1Description,
      ),
    ),
    'rotation2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectRotation2),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectRotation2Description,
      ),
    ),
    'rotation3': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectRotation3),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectRotation3Description,
      ),
    ),
    'spawnMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureSpawnMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue8,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectSpawnMaskDescription,
      ),
    ),
    'spawntimesecs': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpawnTimeSecs,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectSpawnTimeSecsDescription,
      ),
    ),
    'state': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectState),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsStateOptionsValue0,
        ),
        1: FoxyMessage.of(FoxyMessageId.gameGameObjectOptionsReady),
        2: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsStateOptionsValue2,
        ),
      },
    ),
    'zoneId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAreaTableTitle),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
  },
  'gameobject_addon': {
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameObjectTitle),
      reference: ColumnReference(table: 'gameobject', column: 'guid'),
    ),
    'invisibilityType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectAddonInvisibilityType,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue5,
        ),
        6: FoxyMessage.of(FoxyMessageId.gameGameObjectOptionsDrunk),
        7: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue11,
        ),
      },
    ),
  },
  'gameobject_questitem': {
    'GameObjectEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestGameObjectQuestEnderId),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'ItemId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureQuestItemItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'gameobject_template': {
    'AIName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateAiName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateAiNameDescription,
      ),
    ),
    'Data0': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData0),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data0,
    ),
    'Data1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData1),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data1,
    ),
    'Data10': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData10,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data10,
    ),
    'Data11': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData11,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data11,
    ),
    'Data12': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData12,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data12,
    ),
    'Data13': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData13,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data13,
    ),
    'Data14': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData14,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data14,
    ),
    'Data15': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData15,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data15,
    ),
    'Data16': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData16,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data16,
    ),
    'Data17': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData17,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data17,
    ),
    'Data18': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData18,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data18,
    ),
    'Data19': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData19,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data19,
    ),
    'Data2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData2),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data2,
    ),
    'Data20': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData20,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data20,
    ),
    'Data21': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData21,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data21,
    ),
    'Data22': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData22,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data22,
    ),
    'Data23': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateData23,
      ),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data23,
    ),
    'Data3': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData3),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data3,
    ),
    'Data4': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData4),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data4,
    ),
    'Data5': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData5),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data5,
    ),
    'Data6': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData6),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data6,
    ),
    'Data7': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData7),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data7,
    ),
    'Data8': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData8),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data8,
    ),
    'Data9': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateData9),
      dependsOn: ['type'],
      branches: GameObjectFieldSemantics.data9,
    ),
    'IconName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateIconName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateIconNameDescription,
      ),
    ),
    'ScriptName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateScriptName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateScriptNameDescription,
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
    'castBarCaption': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateCastBarCaption,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateCastBarCaptionDescription,
      ),
    ),
    'displayId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateDisplayId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_game_object_display_info',
        column: 'ID',
      ),
    ),
    'size': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldGameObjectTemplateSize),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateSizeDescription,
      ),
    ),
    'type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreaturePickerType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGameObjectOptionsGameObjectTypeOptionsValue35,
        ),
      },
    ),
  },
  'gameobject_template_addon': {
    'entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameObjectTemplateTitle),
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    'faction': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuDbcFactionTemplateTitle),
      reference: ColumnReference(
        table: 'foxy.dbc_faction_template',
        column: 'ID',
      ),
    ),
    'flags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldGameObjectTemplateAddonFlags,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue64,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameGameObjectOptionsGameObjectFlagItemsValue1024,
          ),
        ),
      ],
    ),
  },
  'instance_template': {
    'allowMount': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldInstanceTemplateAllowMount,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldDungeonAccessTemplateMapId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'parent': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldInstanceTemplateParent),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
  },
  'playercreateinfo': {
    'class': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionLabelClass,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        9: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
      },
    ),
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataReferencePickerStartingMap),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'race': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionRace,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        10: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
      },
    ),
    'zone': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPlayerCreateInfoZone),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
  },
  'playercreateinfo_action': {
    'action': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionAction,
      ),
      dependsOn: ['type'],
      branches: PlayerCreateInfoActionFieldSemantics.action,
    ),
    'class': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionLabelClass,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        9: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
      },
    ),
    'race': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionRace,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        10: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
      },
    ),
    'type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreaturePickerType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue1,
        ),
        32: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue32,
        ),
        64: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue65,
        ),
        128: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue128,
        ),
      },
    ),
  },
  'playercreateinfo_cast_spell': {
    'classMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityClassMask,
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
    ),
    'raceMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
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
    ),
    'spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'playercreateinfo_item': {
    'class': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionLabelClass,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerCreateItemClassOptionsValue0,
        ),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        9: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
      },
    ),
    'itemid': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureQuestItemItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'race': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoActionRace,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gamePlayerCreateInfoOptionsPlayerCreateItemRaceOptionsValue0,
        ),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        10: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
      },
    ),
  },
  'playercreateinfo_skills': {
    'classMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityClassMask,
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
    ),
    'raceMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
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
    ),
    'skill': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataWorldPlayerCreateInfoSkillSkill,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
  },
  'playercreateinfo_spell_custom': {
    'Spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'classmask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityClassMask,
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
    ),
    'racemask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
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
    ),
  },
  'pool_creature': {
    'chance': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolCreatureChance),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldPoolCreatureChanceDescription,
      ),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTitle),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'pool_entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuPoolTemplateTitle),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
  },
  'pool_gameobject': {
    'chance': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolCreatureChance),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldPoolGameObjectChanceDescription,
      ),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGameObjectTitle),
      reference: ColumnReference(table: 'gameobject', column: 'guid'),
    ),
    'pool_entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuPoolTemplateTitle),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
  },
  'pool_pool': {
    'chance': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolCreatureChance),
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldPoolPoolChanceDescription,
      ),
    ),
    'mother_pool': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolPoolMotherPool),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
    'pool_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolPoolPoolId),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
  },
  'pool_quest': {
    'entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataQuestCreatureQuestEnderQuest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'pool_entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuPoolTemplateTitle),
      reference: ColumnReference(table: 'pool_template', column: 'entry'),
    ),
  },
  'pool_template': {
    'max_limit': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataWorldPoolTemplateMaxLimit),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataWorldPoolTemplateMaxLimitSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataWorldPoolTemplateMaxLimitDescription,
      ),
    ),
  },
};
