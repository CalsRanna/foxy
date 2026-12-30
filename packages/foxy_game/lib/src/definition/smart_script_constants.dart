import 'package:foxy_game/src/definition/creature_flags.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/game_object_constants.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

class SmartParameterGroupConfig {
  final IntegerFieldSpec<SmartParameterReference> param1;
  final IntegerFieldSpec<SmartParameterReference> param2;
  final IntegerFieldSpec<SmartParameterReference> param3;
  final IntegerFieldSpec<SmartParameterReference> param4;
  final IntegerFieldSpec<SmartParameterReference> param5;
  final IntegerFieldSpec<SmartParameterReference> param6;

  const SmartParameterGroupConfig(
    this.param1,
    this.param2,
    this.param3,
    this.param4,
    this.param5,
    this.param6,
  );

  IntegerFieldSpec<SmartParameterReference> field(int index) => switch (index) {
    1 => param1,
    2 => param2,
    3 => param3,
    4 => param4,
    5 => param5,
    6 => param6,
    _ => throw RangeError.range(index, 1, 6, 'index'),
  };
}

enum SmartParameterReference {
  area,
  cinematicSequence,
  creature,
  creatureDisplay,
  emote,
  factionTemplate,
  gameObject,
  gossipMenu,
  item,
  map,
  npcText,
  quest,
  spell,
  taxiPath,
  textEmote,
  waypointPath,
}

/// SmartAI parameter configuration: parameter specs per action/event
/// target type, event-type filter per source type.
abstract final class SmartScriptConstants {
  static const _unused = IntegerNumberFieldSpec<SmartParameterReference>(
    FoxyConstMessages.gameSmartScriptFieldsUnused,
  );

  static const _none = SmartParameterGroupConfig(
    _unused,
    _unused,
    _unused,
    _unused,
    _unused,
    _unused,
  );
  static const _minMaxRepeatEvents = <int>{
    0,
    1,
    2,
    3,
    9,
    12,
    18,
    32,
    33,
    53,
    60,
    67,
    74,
    105,
    106,
    110,
  };
  static const _gameObjectEvents = <int>{
    1,
    8,
    11,
    17,
    19,
    20,
    35,
    37,
    38,
    52,
    59,
    60,
    61,
    62,
    63,
    64,
    66,
    68,
    69,
    70,
    71,
    77,
    82,
    101,
    102,
    103,
    104,
    107,
  };
  static const _creatureEvents = <int>{
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    38,
    39,
    40,
    52,
    53,
    54,
    55,
    56,
    57,
    58,
    59,
    60,
    61,
    62,
    63,
    64,
    65,
    66,
    67,
    68,
    69,
    72,
    73,
    74,
    75,
    76,
    77,
    82,
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    108,
    109,
    110,
  };
  static const targetTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue0,
    1: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue1,
    2: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue2,
    3: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue3,
    4: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue4,
    5: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue5,
    6: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue6,
    7: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue7,
    8: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue8,
    9: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue9,
    10: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue10,
    11: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue11,
    12: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue12,
    13: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue13,
    14: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue14,
    15: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue15,
    16: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue16,
    17: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue17,
    18: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue18,
    19: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue19,
    20: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue20,
    21: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue21,
    22: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue22,
    23: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue23,
    24: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue24,
    25: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue25,
    26: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue26,
    28: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue28,
    29: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue29,
    201: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue201,
    202: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue202,
    203: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue203,
    204: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue204,
    205: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue205,
    206: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue206,
    207: FoxyConstMessages.gameSmartScriptOptionsTargetTypesValue207,
  };
  static const targetRoleFlagItems = <FlagItem>[
    FlagItem(0x1, FoxyMessage.literal('TANKS')),
    FlagItem(0x2, FoxyMessage.literal('HEALERS')),
    FlagItem(0x4, FoxyMessage.literal('DAMAGERS')),
  ];
  static const summonCreatureFlagItems = <FlagItem>[
    FlagItem(0x1, FoxyMessage.literal('PERSONAL_SPAWN')),
    FlagItem(0x2, FoxyMessage.literal('PREFER_UNIT')),
  ];
  // AzerothCore master@a0b6553b, SmartScriptMgr.h / SmartScriptMgr.cpp.
  // Only source types accepted by SmartAIMgr::LoadSmartAIFromDB are exposed.
  static const sourceTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSmartScriptOptionsSourceTypesValue0,
    1: FoxyConstMessages.gameSmartScriptOptionsSourceTypesValue1,
    2: FoxyConstMessages.gameSmartScriptOptionsSourceTypesValue2,
    9: FoxyConstMessages.gameSmartScriptOptionsSourceTypesValue9,
  };
  static const smartCastFlagItems = <FlagItem>[
    FlagItem(0x001, FoxyMessage.literal('INTERRUPT_PREVIOUS')),
    FlagItem(0x002, FoxyMessage.literal('TRIGGERED')),
    FlagItem(0x020, FoxyMessage.literal('AURA_NOT_PRESENT')),
    FlagItem(0x040, FoxyMessage.literal('COMBAT_MOVE')),
    FlagItem(0x080, FoxyMessage.literal('THREATLIST_NOT_SINGLE')),
    FlagItem(0x100, FoxyMessage.literal('TARGET_POWER_MANA')),
    FlagItem(0x200, FoxyMessage.literal('ENABLE_COMBAT_MOVE_ON_LOS')),
    FlagItem(0x400, FoxyMessage.literal('MAIN_SPELL')),
  ];
  static const smartBooleanOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSmartScriptOptionsConditionBooleanOptionsValue0,
    1: FoxyConstMessages.gameSmartScriptOptionsConditionBooleanOptionsValue1,
  };
  static const respawnConditionOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('NONE'),
    1: FoxyMessage.literal('MAP'),
    2: FoxyMessage.literal('AREA'),
  };
  static const nearUnitTypeOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('CREATURE'),
    1: FoxyMessage.literal('GAMEOBJECT'),
  };
  static const losHostilityOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('HOSTILE'),
    1: FoxyMessage.literal('NOT_HOSTILE'),
    2: FoxyMessage.literal('ANY'),
  };
  static const livingStateOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('ANY'),
    1: FoxyMessage.literal('ALIVE'),
    2: FoxyMessage.literal('DEAD'),
  };
  static const instanceStorageTypeOptions = <int, FoxyMessage>{
    1: FoxyMessage.literal('CREATURE'),
    2: FoxyMessage.literal('GAMEOBJECT'),
  };
  static const gossipHelloFilterOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSmartScriptOptionsGossipHelloFilterOptionsValue0,
    1: FoxyConstMessages.gameSmartScriptOptionsGossipHelloFilterOptionsValue1,
    2: FoxyConstMessages.gameSmartScriptOptionsGossipHelloFilterOptionsValue2,
  };
  static const formationTargetTypeOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('MEMBERS'),
    1: FoxyMessage.literal('LEADER'),
    2: FoxyMessage.literal('ALL'),
  };
  static const eventTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue0,
    1: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue1,
    2: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue2,
    3: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue3,
    4: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue4,
    5: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue5,
    6: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue6,
    7: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue7,
    8: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue8,
    9: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue9,
    10: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue10,
    11: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue11,
    12: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue12,
    13: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue13,
    14: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue14,
    15: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue15,
    16: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue16,
    17: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue17,
    18: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue18,
    19: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue19,
    20: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue20,
    21: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue21,
    22: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue22,
    23: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue23,
    24: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue24,
    25: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue25,
    26: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue26,
    27: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue27,
    28: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue28,
    29: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue29,
    30: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue30,
    31: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue31,
    32: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue32,
    33: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue33,
    34: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue34,
    35: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue35,
    36: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue36,
    37: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue37,
    38: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue38,
    39: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue39,
    40: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue40,
    41: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue41,
    42: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue42,
    43: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue43,
    44: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue44,
    45: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue45,
    46: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue46,
    47: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue47,
    48: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue48,
    49: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue49,
    50: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue50,
    51: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue51,
    52: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue52,
    53: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue53,
    54: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue54,
    55: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue55,
    56: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue56,
    57: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue57,
    58: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue58,
    59: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue59,
    60: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue60,
    61: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue61,
    62: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue62,
    63: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue63,
    64: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue64,
    65: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue65,
    66: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue66,
    67: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue67,
    68: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue68,
    69: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue69,
    70: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue70,
    71: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue71,
    72: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue72,
    73: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue73,
    74: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue74,
    75: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue75,
    76: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue76,
    77: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue77,
    82: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue82,
    101: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue101,
    102: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue102,
    103: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue103,
    104: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue104,
    105: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue105,
    106: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue106,
    107: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue107,
    108: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue108,
    109: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue109,
    110: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue110,
  };
  static const eventPhaseMasks = <int, FoxyMessage>{
    1: FoxyMessage.literal('Phase 1'),
    2: FoxyMessage.literal('Phase 2'),
    4: FoxyMessage.literal('Phase 3'),
    8: FoxyMessage.literal('Phase 4'),
    16: FoxyMessage.literal('Phase 5'),
    32: FoxyMessage.literal('Phase 6'),
    64: FoxyMessage.literal('Phase 7'),
    128: FoxyMessage.literal('Phase 8'),
    256: FoxyMessage.literal('Phase 9'),
    512: FoxyMessage.literal('Phase 10'),
    1024: FoxyMessage.literal('Phase 11'),
    2048: FoxyMessage.literal('Phase 12'),
  };
  static const eventPhaseFlagItems = <FlagItem>[
    FlagItem(1, FoxyMessage.literal('Phase 1')),
    FlagItem(2, FoxyMessage.literal('Phase 2')),
    FlagItem(4, FoxyMessage.literal('Phase 3')),
    FlagItem(8, FoxyMessage.literal('Phase 4')),
    FlagItem(16, FoxyMessage.literal('Phase 5')),
    FlagItem(32, FoxyMessage.literal('Phase 6')),
    FlagItem(64, FoxyMessage.literal('Phase 7')),
    FlagItem(128, FoxyMessage.literal('Phase 8')),
    FlagItem(256, FoxyMessage.literal('Phase 9')),
    FlagItem(512, FoxyMessage.literal('Phase 10')),
    FlagItem(1024, FoxyMessage.literal('Phase 11')),
    FlagItem(2048, FoxyMessage.literal('Phase 12')),
  ];
  static const eventFlagItems = <FlagItem>[
    FlagItem(0x001, FoxyMessage.literal('NOT_REPEATABLE')),
    FlagItem(0x002, FoxyMessage.literal('DIFFICULTY_0')),
    FlagItem(0x004, FoxyMessage.literal('DIFFICULTY_1')),
    FlagItem(0x008, FoxyMessage.literal('DIFFICULTY_2')),
    FlagItem(0x010, FoxyMessage.literal('DIFFICULTY_3')),
    FlagItem(0x020, FoxyMessage.literal('RESERVED_5')),
    FlagItem(0x040, FoxyMessage.literal('RESERVED_6')),
    FlagItem(0x080, FoxyMessage.literal('DEBUG_ONLY')),
    FlagItem(0x100, FoxyMessage.literal('DONT_RESET')),
    FlagItem(0x200, FoxyMessage.literal('WHILE_CHARMED')),
  ];
  static const actionTypes = <int, FoxyMessage>{
    1: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue1,
    2: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue2,
    3: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue3,
    4: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue4,
    5: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue5,
    6: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue6,
    7: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue7,
    8: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue8,
    9: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue9,
    10: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue10,
    11: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue11,
    12: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue12,
    13: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue13,
    14: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue14,
    15: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue15,
    17: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue17,
    18: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue18,
    19: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue19,
    20: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue20,
    21: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue21,
    22: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue22,
    23: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue23,
    24: FoxyConstMessages.gameSmartScriptOptionsEventTypesValue7,
    25: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue25,
    26: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue26,
    27: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue27,
    28: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue28,
    29: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue29,
    30: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue30,
    31: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue31,
    32: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue32,
    33: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue33,
    34: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue34,
    35: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue35,
    36: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue36,
    37: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue37,
    38: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue38,
    39: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue39,
    40: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue40,
    41: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue41,
    42: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue42,
    43: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue43,
    44: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue44,
    45: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue45,
    46: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue46,
    47: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue47,
    48: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue48,
    49: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue49,
    50: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue50,
    51: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue51,
    52: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue52,
    53: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue53,
    54: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue54,
    55: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue55,
    56: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue56,
    57: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue57,
    58: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue58,
    59: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue59,
    60: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue60,
    61: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue61,
    62: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue62,
    63: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue63,
    64: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue64,
    65: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue65,
    66: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue66,
    67: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue67,
    68: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue68,
    69: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue69,
    70: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue70,
    71: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue71,
    72: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue72,
    73: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue73,
    74: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue74,
    75: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue75,
    76: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue76,
    77: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue77,
    78: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue78,
    79: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue79,
    80: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue80,
    81: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue81,
    82: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue82,
    83: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue83,
    84: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue84,
    85: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue85,
    86: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue86,
    87: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue87,
    88: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue88,
    89: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue89,
    90: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue90,
    91: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue91,
    92: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue92,
    93: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue93,
    94: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue94,
    95: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue95,
    96: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue96,
    97: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue97,
    98: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue98,
    99: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue99,
    100: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue100,
    101: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue101,
    102: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue102,
    103: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue103,
    104: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue104,
    105: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue105,
    106: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue106,
    107: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue107,
    108: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue108,
    109: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue109,
    110: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue110,
    111: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue111,
    112: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue112,
    113: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue113,
    114: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue114,
    115: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue115,
    116: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue116,
    117: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue117,
    118: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue118,
    121: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue121,
    122: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue122,
    123: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue123,
    124: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue124,
    125: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue125,
    126: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue126,
    131: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue131,
    132: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue132,
    134: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue134,
    135: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue135,
    136: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue136,
    142: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue142,
    201: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue201,
    203: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue203,
    204: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue204,
    205: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue205,
    206: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue206,
    207: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue207,
    208: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue208,
    209: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue209,
    210: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue210,
    211: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue211,
    212: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue212,
    213: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue213,
    214: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue214,
    215: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue215,
    216: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue216,
    217: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue217,
    218: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue218,
    219: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue219,
    220: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue220,
    221: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue221,
    222: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue222,
    223: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue223,
    224: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue224,
    225: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue225,
    226: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue226,
    227: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue227,
    228: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue228,
    229: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue229,
    230: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue230,
    231: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue231,
    232: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue232,
    233: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue233,
    234: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue234,
    235: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue235,
    236: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue236,
    237: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue237,
    238: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue238,
    239: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue239,
    240: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue240,
    241: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue241,
    242: FoxyConstMessages.gameSmartScriptOptionsActionTypesValue242,
  };
  static SmartParameterGroupConfig actionParameterConfig(
    int type, {
    int param2 = 0,
  }) {
    switch (type) {
      case 1:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTextGroupId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsUseActionTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsDelay),
        );
      case 2:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsArrayTemplateId,
            reference: SmartParameterReference.factionTemplate,
          ),
        );
      case 3:
      case 43:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsModelId,
            reference: SmartParameterReference.creatureDisplay,
          ),
        );
      case 4:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 5:
      case 17:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID'),
            reference: SmartParameterReference.emote,
          ),
        );
      case 6:
      case 15:
      case 26:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
        );
      case 7:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAddDirectly,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 8:
        return _g(IntegerNumberFieldSpec(FoxyMessage.literal('ReactState')));
      case 10:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 1'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 2'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 3'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 4'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 5'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Emotes ID 6'),
            reference: SmartParameterReference.emote,
          ),
        );
      case 11:
      case 85:
      case 134:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTriggerSign,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetNumberLimits,
          ),
        );
      case 12:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTemporaryCallType,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerFlagsFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallSign,
            flags: SmartScriptConstants.summonCreatureFlagItems,
          ),
        );
      case 13:
      case 14:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsIncreasingTheRateOfHatred,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsReducingTheRateOfHatred,
          ),
        );
      case 18:
      case 19:
        return _g(
          IntegerFlagsFieldSpec(
            param2 == 0
                ? const FoxyMessage.literal('UnitFlags')
                : const FoxyMessage.literal('UnitFlags2'),
            flags: param2 == 0
                ? CreatureFlags.unitFlagOptions
                : CreatureFlags.unitFlag2Options,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMarkFields,
            options: const {
              0: FoxyMessage.literal('UNIT_FIELD_FLAGS'),
              1: FoxyMessage.literal('UNIT_FIELD_FLAGS_2'),
            },
          ),
        );
      case 20:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAllowAutomaticAttack,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 21:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAllowBattleToMove,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 22:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEventsPhase,
          ),
        );
      case 23:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAdditionPhase,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsReductionPhase,
          ),
        );
      case 25:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 28:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsLayers),
        );
      case 29:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsAngle),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEndBiologicalId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('Credit ID')),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCreditType,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetSurvivalRequirements,
            options: const {
              0: FoxyConstMessages.gameSmartScriptOptionsWeHaveToSurvive,
              1: FoxyConstMessages.gameSmartScriptOptionsAllowDeath,
            },
          ),
        );
      case 30:
        return _g(
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue1),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue2),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue3),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue4),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue5),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue6),
        );
      case 31:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMinimumStage,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMaximumStage,
          ),
        );
      case 33:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
        );
      case 34:
        return _g(
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsField),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsData),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDataType,
          ),
        );
      case 35:
        return _g(
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsField),
        );
      case 36:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsUpdateLevel,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 37:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDelayMilliseconds,
          ),
        );
      case 39:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages
                .gameSmartScriptFieldsGameObjectDataSchemasValue111,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 40:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsWeaponsStatus,
          ),
        );
      case 41:
        return _g(
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsDelay),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsForceRefreshTime,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRemoveFromWorld,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 42:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMinimumLifeValue,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPercentage,
          ),
        );
      case 44:
        return _g(IntegerNumberFieldSpec(FoxyMessage.literal('PhaseMask')));
      case 45:
      case 242:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDataFields,
          ),
          IntegerNumberFieldSpec(
            type == 242
                ? FoxyConstMessages.gameSmartScriptFieldsIncrement
                : FoxyConstMessages.gameSmartScriptFieldsDataValue,
          ),
        );
      case 46:
      case 89:
      case 114:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 47:
      case 48:
      case 59:
      case 61:
      case 102:
      case 103:
      case 117:
      case 207:
      case 211:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsStatus,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 50:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetCall,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallType,
          ),
        );
      case 52:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('TaxiPath ID'),
            reference: SmartParameterReference.taxiPath,
          ),
        );
      case 53:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEscortPathId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('ReactState')),
        );
      case 54:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue06,
          ),
        );
      case 55:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMissionFailed,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 56:
      case 57:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEntry,
            reference: SmartParameterReference.item,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsCount),
        );
      case 58:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAiTemplateId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters1,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters2,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters3,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters4,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters5,
          ),
        );
      case 60:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue46,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsSpeed),
          IntegerEnumFieldSpec(
            FoxyConstMessages
                .gameSmartScriptFieldsCreatureFlightMovementOptionsValue1,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 62:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMapId,
            reference: SmartParameterReference.map,
          ),
        );
      case 63:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCounterId,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsReset,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsExecuteSubtraction,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 64:
      case 100:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetListId,
          ),
        );
      case 66:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTurnRightNow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRandomHead,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTurnToAnAngle,
          ),
        );
      case 67:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimedEventId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMinimumTimeForFirstTime,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsForTheFirstTime,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsChance),
        );
      case 68:
        return _g(IntegerNumberFieldSpec(FoxyMessage.literal('Movie ID')));
      case 69:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPointId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTransportCoordinates,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsControlledMovement,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDistanceOfExposure,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCombatDistance,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 70:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsObjectRefreshTime,
          ),
        );
      case 71:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEquipmentId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSlotMask,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMainHandy,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages
                .gameSmartScriptFieldsItemInventoryTypeOptionsValue23,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRemoteObjects,
          ),
        );
      case 73:
      case 74:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimedEventId,
          ),
        );
      case 75:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
        );
      case 79:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsAngle),
        );
      case 80:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimeListId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimingType,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAllowOverwrite,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 81:
      case 82:
      case 83:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyMessage.literal('NPCFlags'),
            flags: CreatureFlags.npcFlagOptions,
          ),
        );
      case 84:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTextGroupId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
        );
      case 86:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTypeOfTargetApplied,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue12,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue22,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue32,
          ),
        );
      case 87:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue13,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue23,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue33,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue42,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue52,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValue62,
          ),
        );
      case 88:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMinimumActionId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMaximumActionId,
          ),
        );
      case 90:
      case 91:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsByteValues,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsFieldType,
          ),
        );
      case 92:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsIncludeLateArts,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsItIncludesInstantaneousMagic,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 93:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCustomAnimationId,
          ),
        );
      case 94:
      case 95:
      case 96:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyMessage.literal('DynamicFlags'),
            flags: CreatureFlags.dynamicFlagOptions,
          ),
        );
      case 97:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsHorizontalSpeed,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsVerticalSpeed,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsJumpingOnYourOwn,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 98:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('GossipMenu ID'),
            reference: SmartParameterReference.gossipMenu,
          ),
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('NpcText ID'),
            reference: SmartParameterReference.npcText,
          ),
        );
      case 99:
      case 118:
        return _g(
          IntegerNumberFieldSpec(
            type == 99
                ? const FoxyMessage.literal('LootState')
                : const FoxyMessage.literal('GOState'),
          ),
        );
      case 101:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGenerateLocation,
          ),
        );
      case 104:
      case 105:
      case 106:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsObjectMark,
            flags: GameObjectConstants.gameObjectFlagItems,
          ),
        );
      case 107:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsBiogroupId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 108:
      case 109:
      case 110:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTypeOfResources,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsValueOfResources,
          ),
        );
      case 111:
      case 112:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGameEventId,
          ),
        );
      case 113:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathSource,
          ),
        );
      case 115:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId1,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId2,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId3,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId4,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 116:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTheBodySDelayed,
          ),
        );
      case 121:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsViewDistance,
          ),
        );
      case 122:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTimeOfEscape,
          ),
        );
      case 123:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsIncreasingHate,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsReducingHatred,
          ),
        );
      case 124:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsEquipmentId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsForceLoad,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 125:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMinimumTimingId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMaximumTimedId,
          ),
        );
      case 131:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsIgnoreRefresh,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsForce,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 132:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsWhenTheLivelihoodIsRemoved,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 135:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('Cinematic ID'),
            reference: SmartParameterReference.cinematicSequence,
          ),
        );
      case 136:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMoveType,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpeedIntegerPart,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpeedDecimalPart,
          ),
        );
      case 142:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPercentageOfLife,
          ),
        );
      case 201:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPointId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 204:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOrganisation,
          ),
        );
      case 205:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCombatDistance,
          ),
        );
      case 208:
      case 209:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTypeOfImmunization,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsIdImmunization,
          ),
          IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue),
        );
      case 212:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsStopMoving,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMoveExpire,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 216:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMusicType,
          ),
        );
      case 217:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId1,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId2,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId3,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSoundId4,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMusicType,
          ),
        );
      case 218:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 0')),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 1')),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 2')),
        );
      case 219:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRingSpacing,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallSpacing,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConicalLength,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConeAngle,
          ),
        );
      case 220:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSystemTextId,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSaySomething,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 221:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsSpiralA,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsHelixKing,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMaximumRange,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPhiIncrement,
          ),
        );
      case 223:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('Action ID')),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsNegative,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCopyTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 225:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsUseTriggerId,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsLabelIndex,
          ),
        );
      case 226:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsStatus,
            options: const {
              0: FoxyConstMessages.gameSmartScriptOptionsDisableRebirth,
              1: FoxyConstMessages.gameSmartScriptOptionsRebornImmediately,
              2: FoxyConstMessages.gameSmartScriptOptionsEnableRebirth,
            },
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGenerateMinimumTime,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGenerateAsLongAsPossible,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRefreshDelay,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTheBodySDelayed,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDonTDisappear,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 227:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsZoomValue,
          ),
        );
      case 228:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDuration,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsNumberOfRepeats,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsStartAngle,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsStepAngle,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 229:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsMagicVisualId,
          ),
        );
      case 230:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsFollow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsFollowType,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 231:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsHeadingMode,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetType,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetParameters1,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetParameters2,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetParameters3,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsTargetParameters4,
          ),
        );
      case 232:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathId,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathSource,
          ),
        );
      case 233:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 235:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue06,
          ),
        );
      case 236:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsOverwriteTimer,
          ),
        );
      case 237:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsScriptEventId,
          ),
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsParameters,
          ),
        );
      case 238:
        return _g(
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDisableReputationalRewards,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsDisableDropReward,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 239:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsAnimationLevel,
          ),
        );
      case 240:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMessage.literal('GossipMenu ID'),
            reference: SmartParameterReference.gossipMenu,
          ),
        );
      case 241:
        return _g(
          IntegerNumberFieldSpec(
            FoxyConstMessages.gameSmartScriptFieldsGameObjectGroupId,
          ),
        );
      default:
        return _none;
    }
  }

  static SmartParameterGroupConfig eventParameterConfig(int type) {
    if (_minMaxRepeatEvents.contains(type)) {
      final percent = const {2, 3, 12, 18}.contains(type);
      final hasParam5 = const {9, 32, 67, 74, 105, 106, 110}.contains(type);
      final hasParam6 = const {9, 67, 74, 105, 106, 110}.contains(type);
      return _g(
        IntegerNumberFieldSpec(
          percent
              ? FoxyConstMessages.gameSmartScriptFieldsMinimumPercentage
              : FoxyConstMessages.gameSmartScriptFieldsMinimum,
        ),
        IntegerNumberFieldSpec(
          percent
              ? FoxyConstMessages.gameSmartScriptFieldsMaximumPercentage
              : FoxyConstMessages.gameSmartScriptFieldsMax,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        hasParam5
            ? IntegerNumberFieldSpec(
                type == 32
                    ? FoxyConstMessages
                          .gameSmartScriptFieldsLifePercentageThreshold
                    : type == 74
                    ? FoxyConstMessages.gameSmartScriptFieldsPercentageOfLife
                    : type == 110
                    ? FoxyConstMessages
                          .gameSmartScriptFieldsConditionTypeOptionsValue35
                    : FoxyConstMessages.gameSmartScriptFieldsMinimumRangeValue,
              )
            : _unused,
        hasParam6
            ? type == 110
                  ? IntegerEnumFieldSpec(
                      FoxyConstMessages.gameSmartScriptFieldsReverse,
                      options: SmartScriptConstants.smartBooleanOptions,
                    )
                  : IntegerNumberFieldSpec(
                      type == 74
                          ? FoxyConstMessages
                                .gameSmartScriptFieldsGameObjectDataSchemasValue111
                          : FoxyConstMessages.gameSmartScriptFieldsMaxRange,
                    )
            : _unused,
      );
    }
    return switch (type) {
      5 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      8 || 31 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsSchoolMask,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      10 || 26 => _g(
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsHostileModel,
          options: SmartScriptConstants.losHostilityOptions,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      11 => _g(
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRebirthConditions,
          options: SmartScriptConstants.respawnConditionOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMapId,
          reference: SmartParameterReference.map,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRegionalId,
          reference: SmartParameterReference.area,
        ),
      ),
      13 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
      ),
      14 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsLifeGap),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      15 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      16 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsOnlyInBattle,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      17 || 35 || 82 || 107 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      19 || 20 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsQuestId,
          reference: SmartParameterReference.quest,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      22 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsTextEmoticonsId,
          reference: SmartParameterReference.textEmote,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      23 || 24 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsLayers),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      27 || 28 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      29 => _g(
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsTriggerOnRemove,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      34 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsMoveType),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      38 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsDataId),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      39 || 40 || 55 || 56 || 57 || 58 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsPointId),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsEscortPathId,
        ),
      ),
      108 || 109 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      42 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      44 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsPointId),
      ),
      45 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue6,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      46 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsAreaTriggerId,
        ),
      ),
      52 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsTextGroupId,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      59 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsTimedEventId,
        ),
      ),
      62 => _g(
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMenuId,
          reference: SmartParameterReference.gossipMenu,
        ),
        IntegerNumberFieldSpec(FoxyMessage.literal('Action ID')),
      ),
      64 => _g(
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsFilter,
          options: SmartScriptConstants.gossipHelloFilterOptions,
        ),
      ),
      66 => _g(
        IntegerFlagsFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsEventPhaseMask,
          flags: SmartScriptConstants.eventPhaseFlagItems,
        ),
      ),
      68 || 69 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameEventId,
        ),
      ),
      70 => _g(
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsGoStatus),
      ),
      71 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue62,
        ),
      ),
      72 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue62,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      75 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsBiologicalGuid,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTime,
        ),
      ),
      76 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectGuid,
        ),
        IntegerReferenceFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
          reference: SmartParameterReference.gameObject,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTime,
        ),
      ),
      77 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsCounterId,
        ),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaxCooldown,
        ),
      ),
      101 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMinimumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsFirstTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      102 => _g(
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsMaximumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsFirstTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      103 || 104 => _g(
        IntegerEnumFieldSpec(
          FoxyConstMessages.gameSmartScriptFieldsTypeOfUnit,
          options: SmartScriptConstants.nearUnitTypeOptions,
        ),
        IntegerNumberFieldSpec(FoxyMessage.literal('Entry')),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsCount),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsRange),
        IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsTimer),
      ),
      _ => _none,
    };
  }

  static Map<int, FoxyMessage> eventTypesForSource(int sourceType) {
    if (sourceType == 9) return SmartScriptConstants.eventTypes;
    final allowed = switch (sourceType) {
      0 => _creatureEvents,
      1 => _gameObjectEvents,
      2 => const <int>{46, 61},
      _ => const <int>{},
    };
    return Map.unmodifiable(
      Map.fromEntries(
        SmartScriptConstants.eventTypes.entries.where(
          (entry) => allowed.contains(entry.key),
        ),
      ),
    );
  }

  /// Whether [spec] is the unused-slot sentinel.
  static bool isUnused(IntegerFieldSpec<SmartParameterReference> spec) =>
      identical(spec, _unused);

  static SmartParameterGroupConfig targetParameterConfig(
    int type,
  ) => switch (type) {
    3 || 4 || 5 || 6 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsValue14),
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMissingHalo,
        reference: SmartParameterReference.spell,
      ),
    ),
    9 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    10 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsBiologicalGuid,
      ),
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    11 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    12 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsStoredTargetId,
      ),
    ),
    13 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
    ),
    14 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGameObjectGuid,
      ),
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
    ),
    15 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
    ),
    16 => _g(
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsIncludePets,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    17 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsMaxCount),
    ),
    18 || 21 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
    ),
    19 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsDeathTarget,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    20 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsGeneratedOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    23 => _g(
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsControlOwner,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    24 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
    ),
    25 || 26 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    28 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsRequestView,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMinimumDistance,
      ),
    ),
    29 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsSeatingNumber,
      ),
    ),
    201 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsSpellId,
        reference: SmartParameterReference.spell,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsReverse,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMinimumDistance,
      ),
    ),
    202 => _g(
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsRange),
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsCount),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsItSBasedOnItself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    203 => _g(
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaximumRange,
      ),
      IntegerFlagsFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsDutyMask,
        flags: SmartScriptConstants.targetRoleFlagItems,
      ),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsNumberOfResults,
      ),
    ),
    204 => _g(
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    205 => _g(
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsStoreIndex),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsObjectType,
        options: SmartScriptConstants.instanceStorageTypeOptions,
      ),
    ),
    206 => _g(
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsFormTheTarget,
        options: SmartScriptConstants.formationTargetTypeOptions,
      ),
      IntegerReferenceFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsExcludeYourself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    207 => _g(
      IntegerEnumFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsEntityType,
        options: const {
          1: FoxyConstMessages.gameSmartScriptOptionsCreature,
          2: FoxyConstMessages
              .gameSmartScriptOptionsConditionObjectTypeMaskFlagsValue32,
        },
      ),
      IntegerNumberFieldSpec(FoxyConstMessages.gameSmartScriptFieldsEntryId),
      IntegerNumberFieldSpec(
        FoxyConstMessages.gameSmartScriptFieldsMaxDistance,
      ),
    ),
    _ => _none,
  };

  static SmartParameterGroupConfig _g(
    IntegerFieldSpec<SmartParameterReference> p1, [
    IntegerFieldSpec<SmartParameterReference> p2 = _unused,
    IntegerFieldSpec<SmartParameterReference> p3 = _unused,
    IntegerFieldSpec<SmartParameterReference> p4 = _unused,
    IntegerFieldSpec<SmartParameterReference> p5 = _unused,
    IntegerFieldSpec<SmartParameterReference> p6 = _unused,
  ]) => SmartParameterGroupConfig(p1, p2, p3, p4, p5, p6);
}
