// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _dialogueSemantics = <String, Map<String, ColumnSemantics>>{
  'broadcast_text': {
    'EmoteDelay1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay1Description,
      ),
    ),
    'EmoteDelay2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay2Description,
      ),
    ),
    'EmoteDelay3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay3,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteDelay3Description,
      ),
    ),
    'EmoteID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteId1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'EmoteID2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteId2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'EmoteID3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextEmoteId3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'FemaleText': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextFemaleText,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextFemaleTextDescription,
      ),
    ),
    'LanguageID': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextLanguage),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'MaleText': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextMaleText,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueBroadcastTextMaleTextDescription,
      ),
    ),
  },
  'foxy.dbc_emotes_text': {
    'EmoteID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonEmote),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'EmoteText0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText0),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText1),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText10': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText10),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText11': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText11),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText12': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText12),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText13': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText13),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText14': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText14),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText15': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText15),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText2),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText3),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText4),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText5),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText6),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText7),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText8': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText8),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
    'EmoteText9': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueEmoteTextEmoteText9),
      reference: ColumnReference(
        table: 'foxy.dbc_emotes_text_data',
        column: 'ID',
      ),
    ),
  },
  'gossip_menu': {
    'TextID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuNpcTextTitle),
      reference: ColumnReference(table: 'npc_text', column: 'ID'),
    ),
  },
  'gossip_menu_option': {
    'ActionMenuID': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionActionMenuId,
      ),
      dependsOn: ['OptionType', 'ActionMenuID'],
      branches: GossipMenuOptionFieldSemantics.actionMenuId,
    ),
    'ActionPoiID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionActionPoiId,
      ),
      reference: ColumnReference(table: 'points_of_interest', column: 'ID'),
    ),
    'BoxBroadcastTextID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxBroadcastTextId,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BoxCoded': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxCoded,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxCodedDescription,
      ),
    ),
    'BoxMoney': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxMoney,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxMoneyDescription,
      ),
    ),
    'BoxText': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxText,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionBoxTextDescription,
      ),
    ),
    'MenuID': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionMenuId,
      ),
      dependsOn: ['MenuID'],
      branches: GossipMenuOptionFieldSemantics.menuId,
    ),
    'OptionBroadcastTextID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionOptionBroadcastTextId,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'OptionIcon': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionOptionIcon,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue4,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionIconsValue0,
        ),
      },
    ),
    'OptionNpcFlag': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionOptionNpcFlag,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2,
          ),
        ),
        ColumnFlag(value: 4, label: FoxyMessage.literal('UNK1')),
        ColumnFlag(value: 8, label: FoxyMessage.literal('UNK2')),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagSpellClick,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue67108864,
          ),
        ),
      ],
    ),
    'OptionText': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionOptionText,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueGossipMenuOptionOptionTextDescription,
      ),
    ),
    'OptionType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreaturePickerType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsGossipOptionTypesValue20,
        ),
      },
    ),
  },
  'npc_text': {
    'BroadcastTextID0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId0,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId1,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId2,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId3,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId4,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID5': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId5,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID6': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId6,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'BroadcastTextID7': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextBroadcastTextId7,
      ),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'Probability0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability0),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability0Description,
      ),
    ),
    'Probability1': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability1),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability1Description,
      ),
    ),
    'Probability2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability2),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability2Description,
      ),
    ),
    'Probability3': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability3),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability3Description,
      ),
    ),
    'Probability4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability4),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability4Description,
      ),
    ),
    'Probability5': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability5),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability5Description,
      ),
    ),
    'Probability6': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability6),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability6Description,
      ),
    ),
    'Probability7': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextProbability7),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextProbability7Description,
      ),
    ),
    'em0_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm00),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em0_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm01),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em0_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm02),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em0_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm03),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em0_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm04),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em0_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm05),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em1_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm10),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em1_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm11),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em1_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm12),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em1_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm13),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em1_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm14),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em1_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm15),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em2_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm20),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em2_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm21),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em2_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm22),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em2_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm23),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em2_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm24),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em2_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm25),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em3_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm30),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em3_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm31),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em3_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm32),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em3_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm33),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em3_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm34),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em3_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm35),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em4_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm40),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em4_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm41),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em4_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm42),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em4_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm43),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em4_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm44),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em4_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm45),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em5_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm50),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em5_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm51),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em5_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm52),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em5_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm53),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em5_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm54),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em5_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm55),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em6_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm60),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em6_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm61),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em6_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm62),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em6_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm63),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em6_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm64),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em6_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm65),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em7_0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm70),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em7_1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm71),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em7_2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm72),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em7_3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm73),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'em7_4': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm74),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextEm00Description,
      ),
    ),
    'em7_5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextEm75),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'lang0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang0),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang1),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang2),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang3': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang3),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang4': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang4),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang5': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang5),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang6': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang6),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'lang7': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextLang7),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'text0_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText00),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text0_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText01),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText01Description,
      ),
    ),
    'text1_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText10),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text1_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText11),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText11Description,
      ),
    ),
    'text2_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText20),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text2_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText21),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText21Description,
      ),
    ),
    'text3_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText30),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text3_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText31),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText31Description,
      ),
    ),
    'text4_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText40),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text4_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText41),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText41Description,
      ),
    ),
    'text5_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText50),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text5_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText51),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText51Description,
      ),
    ),
    'text6_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText60),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text6_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText61),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText61Description,
      ),
    ),
    'text7_0': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText70),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText00Description,
      ),
    ),
    'text7_1': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataDialogueNpcTextText71),
      description: FoxyMessage.of(
        FoxyMessageId.metadataDialogueNpcTextText71Description,
      ),
    ),
  },
  'page_text': {
    'NextPageID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataDialoguePageTextNextPageId),
      reference: ColumnReference(table: 'page_text', column: 'ID'),
    ),
  },
};
