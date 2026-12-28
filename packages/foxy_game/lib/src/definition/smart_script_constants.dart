import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/creature_flags.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/game_object_constants.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';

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
    GameDefaults.definitionsConditionValueConfigUnused,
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
  static const targetTypes = <int, String>{
    0: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue0,
    1: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue1,
    2: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue2,
    3: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue3,
    4: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue4,
    5: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue5,
    6: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue6,
    7: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue7,
    8: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue8,
    9: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue9,
    10: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue10,
    11: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue11,
    12: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue12,
    13: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue13,
    14: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue14,
    15: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue15,
    16: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue16,
    17: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue17,
    18: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue18,
    19: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue19,
    20: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue20,
    21: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue21,
    22: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue22,
    23: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue23,
    24: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue24,
    25: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue25,
    26: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue26,
    28: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue28,
    29: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue29,
    201: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue201,
    202: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue202,
    203: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue203,
    204: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue204,
    205: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue205,
    206: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue206,
    207: GameDefaults.definitionsSmartScriptConstantsTargetTypesValue207,
  };
  static const targetRoleFlagItems = <FlagItem>[
    FlagItem(0x1, 'TANKS'),
    FlagItem(0x2, 'HEALERS'),
    FlagItem(0x4, 'DAMAGERS'),
  ];
  static const summonCreatureFlagItems = <FlagItem>[
    FlagItem(0x1, 'PERSONAL_SPAWN'),
    FlagItem(0x2, 'PREFER_UNIT'),
  ];
  // AzerothCore master@a0b6553b, SmartScriptMgr.h / SmartScriptMgr.cpp.
  // Only source types accepted by SmartAIMgr::LoadSmartAIFromDB are exposed.
  static const sourceTypes = <int, String>{
    0: GameDefaults.definitionsSmartScriptConstantsSourceTypesValue0,
    1: GameDefaults.definitionsSmartScriptConstantsSourceTypesValue1,
    2: GameDefaults.definitionsSmartScriptConstantsSourceTypesValue2,
    9: GameDefaults.definitionsSmartScriptConstantsSourceTypesValue9,
  };
  static const smartCastFlagItems = <FlagItem>[
    FlagItem(0x001, 'INTERRUPT_PREVIOUS'),
    FlagItem(0x002, 'TRIGGERED'),
    FlagItem(0x020, 'AURA_NOT_PRESENT'),
    FlagItem(0x040, 'COMBAT_MOVE'),
    FlagItem(0x080, 'THREATLIST_NOT_SINGLE'),
    FlagItem(0x100, 'TARGET_POWER_MANA'),
    FlagItem(0x200, 'ENABLE_COMBAT_MOVE_ON_LOS'),
    FlagItem(0x400, 'MAIN_SPELL'),
  ];
  static const smartBooleanOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
  };
  static const respawnConditionOptions = <int, String>{
    0: 'NONE',
    1: 'MAP',
    2: 'AREA',
  };
  static const nearUnitTypeOptions = <int, String>{
    0: 'CREATURE',
    1: 'GAMEOBJECT',
  };
  static const losHostilityOptions = <int, String>{
    0: 'HOSTILE',
    1: 'NOT_HOSTILE',
    2: 'ANY',
  };
  static const livingStateOptions = <int, String>{
    0: 'ANY',
    1: 'ALIVE',
    2: 'DEAD',
  };
  static const instanceStorageTypeOptions = <int, String>{
    1: 'CREATURE',
    2: 'GAMEOBJECT',
  };
  static const gossipHelloFilterOptions = <int, String>{
    0: GameDefaults
        .definitionsSmartScriptConstantsGossipHelloFilterOptionsValue0,
    1: GameDefaults
        .definitionsSmartScriptConstantsGossipHelloFilterOptionsValue1,
    2: GameDefaults
        .definitionsSmartScriptConstantsGossipHelloFilterOptionsValue2,
  };
  static const formationTargetTypeOptions = <int, String>{
    0: 'MEMBERS',
    1: 'LEADER',
    2: 'ALL',
  };
  static const eventTypes = <int, String>{
    0: GameDefaults.definitionsSmartScriptConstantsEventTypesValue0,
    1: GameDefaults.definitionsSmartScriptConstantsEventTypesValue1,
    2: GameDefaults.definitionsSmartScriptConstantsEventTypesValue2,
    3: GameDefaults.definitionsSmartScriptConstantsEventTypesValue3,
    4: GameDefaults.definitionsSmartScriptConstantsEventTypesValue4,
    5: GameDefaults.definitionsSmartScriptConstantsEventTypesValue5,
    6: GameDefaults.definitionsSmartScriptConstantsEventTypesValue6,
    7: GameDefaults.definitionsSmartScriptConstantsEventTypesValue7,
    8: GameDefaults.definitionsSmartScriptConstantsEventTypesValue8,
    9: GameDefaults.definitionsSmartScriptConstantsEventTypesValue9,
    10: GameDefaults.definitionsSmartScriptConstantsEventTypesValue10,
    11: GameDefaults.definitionsSmartScriptConstantsEventTypesValue11,
    12: GameDefaults.definitionsSmartScriptConstantsEventTypesValue12,
    13: GameDefaults.definitionsSmartScriptConstantsEventTypesValue13,
    14: GameDefaults.definitionsSmartScriptConstantsEventTypesValue14,
    15: GameDefaults.definitionsSmartScriptConstantsEventTypesValue15,
    16: GameDefaults.definitionsSmartScriptConstantsEventTypesValue16,
    17: GameDefaults.definitionsSmartScriptConstantsEventTypesValue17,
    18: GameDefaults.definitionsSmartScriptConstantsEventTypesValue18,
    19: GameDefaults.definitionsSmartScriptConstantsEventTypesValue19,
    20: GameDefaults.definitionsSmartScriptConstantsEventTypesValue20,
    21: GameDefaults.definitionsSmartScriptConstantsEventTypesValue21,
    22: GameDefaults.definitionsSmartScriptConstantsEventTypesValue22,
    23: GameDefaults.definitionsSmartScriptConstantsEventTypesValue23,
    24: GameDefaults.definitionsSmartScriptConstantsEventTypesValue24,
    25: GameDefaults.definitionsSmartScriptConstantsEventTypesValue25,
    26: GameDefaults.definitionsSmartScriptConstantsEventTypesValue26,
    27: GameDefaults.definitionsSmartScriptConstantsEventTypesValue27,
    28: GameDefaults.definitionsSmartScriptConstantsEventTypesValue28,
    29: GameDefaults.definitionsSmartScriptConstantsEventTypesValue29,
    30: GameDefaults.definitionsSmartScriptConstantsEventTypesValue30,
    31: GameDefaults.definitionsSmartScriptConstantsEventTypesValue31,
    32: GameDefaults.definitionsSmartScriptConstantsEventTypesValue32,
    33: GameDefaults.definitionsSmartScriptConstantsEventTypesValue33,
    34: GameDefaults.definitionsSmartScriptConstantsEventTypesValue34,
    35: GameDefaults.definitionsSmartScriptConstantsEventTypesValue35,
    36: GameDefaults.definitionsSmartScriptConstantsEventTypesValue36,
    37: GameDefaults.definitionsSmartScriptConstantsEventTypesValue37,
    38: GameDefaults.definitionsSmartScriptConstantsEventTypesValue38,
    39: GameDefaults.definitionsSmartScriptConstantsEventTypesValue39,
    40: GameDefaults.definitionsSmartScriptConstantsEventTypesValue40,
    41: GameDefaults.definitionsSmartScriptConstantsEventTypesValue41,
    42: GameDefaults.definitionsSmartScriptConstantsEventTypesValue42,
    43: GameDefaults.definitionsSmartScriptConstantsEventTypesValue43,
    44: GameDefaults.definitionsSmartScriptConstantsEventTypesValue44,
    45: GameDefaults.definitionsSmartScriptConstantsEventTypesValue45,
    46: GameDefaults.definitionsSmartScriptConstantsEventTypesValue46,
    47: GameDefaults.definitionsSmartScriptConstantsEventTypesValue47,
    48: GameDefaults.definitionsSmartScriptConstantsEventTypesValue48,
    49: GameDefaults.definitionsSmartScriptConstantsEventTypesValue49,
    50: GameDefaults.definitionsSmartScriptConstantsEventTypesValue50,
    51: GameDefaults.definitionsSmartScriptConstantsEventTypesValue51,
    52: GameDefaults.definitionsSmartScriptConstantsEventTypesValue52,
    53: GameDefaults.definitionsSmartScriptConstantsEventTypesValue53,
    54: GameDefaults.definitionsSmartScriptConstantsEventTypesValue54,
    55: GameDefaults.definitionsSmartScriptConstantsEventTypesValue55,
    56: GameDefaults.definitionsSmartScriptConstantsEventTypesValue56,
    57: GameDefaults.definitionsSmartScriptConstantsEventTypesValue57,
    58: GameDefaults.definitionsSmartScriptConstantsEventTypesValue58,
    59: GameDefaults.definitionsSmartScriptConstantsEventTypesValue59,
    60: GameDefaults.definitionsSmartScriptConstantsEventTypesValue60,
    61: GameDefaults.definitionsSmartScriptConstantsEventTypesValue61,
    62: GameDefaults.definitionsSmartScriptConstantsEventTypesValue62,
    63: GameDefaults.definitionsSmartScriptConstantsEventTypesValue63,
    64: GameDefaults.definitionsSmartScriptConstantsEventTypesValue64,
    65: GameDefaults.definitionsSmartScriptConstantsEventTypesValue65,
    66: GameDefaults.definitionsSmartScriptConstantsEventTypesValue66,
    67: GameDefaults.definitionsSmartScriptConstantsEventTypesValue67,
    68: GameDefaults.definitionsSmartScriptConstantsEventTypesValue68,
    69: GameDefaults.definitionsSmartScriptConstantsEventTypesValue69,
    70: GameDefaults.definitionsSmartScriptConstantsEventTypesValue70,
    71: GameDefaults.definitionsSmartScriptConstantsEventTypesValue71,
    72: GameDefaults.definitionsSmartScriptConstantsEventTypesValue72,
    73: GameDefaults.definitionsSmartScriptConstantsEventTypesValue73,
    74: GameDefaults.definitionsSmartScriptConstantsEventTypesValue74,
    75: GameDefaults.definitionsSmartScriptConstantsEventTypesValue75,
    76: GameDefaults.definitionsSmartScriptConstantsEventTypesValue76,
    77: GameDefaults.definitionsSmartScriptConstantsEventTypesValue77,
    82: GameDefaults.definitionsSmartScriptConstantsEventTypesValue82,
    101: GameDefaults.definitionsSmartScriptConstantsEventTypesValue101,
    102: GameDefaults.definitionsSmartScriptConstantsEventTypesValue102,
    103: GameDefaults.definitionsSmartScriptConstantsEventTypesValue103,
    104: GameDefaults.definitionsSmartScriptConstantsEventTypesValue104,
    105: GameDefaults.definitionsSmartScriptConstantsEventTypesValue105,
    106: GameDefaults.definitionsSmartScriptConstantsEventTypesValue106,
    107: GameDefaults.definitionsSmartScriptConstantsEventTypesValue107,
    108: GameDefaults.definitionsSmartScriptConstantsEventTypesValue108,
    109: GameDefaults.definitionsSmartScriptConstantsEventTypesValue109,
    110: GameDefaults.definitionsSmartScriptConstantsEventTypesValue110,
  };
  static const eventPhaseMasks = <int, String>{
    1: 'Phase 1',
    2: 'Phase 2',
    4: 'Phase 3',
    8: 'Phase 4',
    16: 'Phase 5',
    32: 'Phase 6',
    64: 'Phase 7',
    128: 'Phase 8',
    256: 'Phase 9',
    512: 'Phase 10',
    1024: 'Phase 11',
    2048: 'Phase 12',
  };
  static const eventPhaseFlagItems = <FlagItem>[
    FlagItem(1, 'Phase 1'),
    FlagItem(2, 'Phase 2'),
    FlagItem(4, 'Phase 3'),
    FlagItem(8, 'Phase 4'),
    FlagItem(16, 'Phase 5'),
    FlagItem(32, 'Phase 6'),
    FlagItem(64, 'Phase 7'),
    FlagItem(128, 'Phase 8'),
    FlagItem(256, 'Phase 9'),
    FlagItem(512, 'Phase 10'),
    FlagItem(1024, 'Phase 11'),
    FlagItem(2048, 'Phase 12'),
  ];
  static const eventFlagItems = <FlagItem>[
    FlagItem(0x001, 'NOT_REPEATABLE'),
    FlagItem(0x002, 'DIFFICULTY_0'),
    FlagItem(0x004, 'DIFFICULTY_1'),
    FlagItem(0x008, 'DIFFICULTY_2'),
    FlagItem(0x010, 'DIFFICULTY_3'),
    FlagItem(0x020, 'RESERVED_5'),
    FlagItem(0x040, 'RESERVED_6'),
    FlagItem(0x080, 'DEBUG_ONLY'),
    FlagItem(0x100, 'DONT_RESET'),
    FlagItem(0x200, 'WHILE_CHARMED'),
  ];
  static const actionTypes = <int, String>{
    1: GameDefaults.definitionsSmartScriptConstantsActionTypesValue1,
    2: GameDefaults.definitionsSmartScriptConstantsActionTypesValue2,
    3: GameDefaults.definitionsSmartScriptConstantsActionTypesValue3,
    4: GameDefaults.definitionsSmartScriptConstantsActionTypesValue4,
    5: GameDefaults.definitionsSmartScriptConstantsActionTypesValue5,
    6: GameDefaults.definitionsSmartScriptConstantsActionTypesValue6,
    7: GameDefaults.definitionsSmartScriptConstantsActionTypesValue7,
    8: GameDefaults.definitionsSmartScriptConstantsActionTypesValue8,
    9: GameDefaults.definitionsSmartScriptConstantsActionTypesValue9,
    10: GameDefaults.definitionsSmartScriptConstantsActionTypesValue10,
    11: GameDefaults.definitionsSmartScriptConstantsActionTypesValue11,
    12: GameDefaults.definitionsSmartScriptConstantsActionTypesValue12,
    13: GameDefaults.definitionsSmartScriptConstantsActionTypesValue13,
    14: GameDefaults.definitionsSmartScriptConstantsActionTypesValue14,
    15: GameDefaults.definitionsSmartScriptConstantsActionTypesValue15,
    17: GameDefaults.definitionsSmartScriptConstantsActionTypesValue17,
    18: GameDefaults.definitionsSmartScriptConstantsActionTypesValue18,
    19: GameDefaults.definitionsSmartScriptConstantsActionTypesValue19,
    20: GameDefaults.definitionsSmartScriptConstantsActionTypesValue20,
    21: GameDefaults.definitionsSmartScriptConstantsActionTypesValue21,
    22: GameDefaults.definitionsSmartScriptConstantsActionTypesValue22,
    23: GameDefaults.definitionsSmartScriptConstantsActionTypesValue23,
    24: GameDefaults.definitionsSmartScriptConstantsEventTypesValue7,
    25: GameDefaults.definitionsSmartScriptConstantsActionTypesValue25,
    26: GameDefaults.definitionsSmartScriptConstantsActionTypesValue26,
    27: GameDefaults.definitionsSmartScriptConstantsActionTypesValue27,
    28: GameDefaults.definitionsSmartScriptConstantsActionTypesValue28,
    29: GameDefaults.definitionsSmartScriptConstantsActionTypesValue29,
    30: GameDefaults.definitionsSmartScriptConstantsActionTypesValue30,
    31: GameDefaults.definitionsSmartScriptConstantsActionTypesValue31,
    32: GameDefaults.definitionsSmartScriptConstantsActionTypesValue32,
    33: GameDefaults.definitionsSmartScriptConstantsActionTypesValue33,
    34: GameDefaults.definitionsSmartScriptConstantsActionTypesValue34,
    35: GameDefaults.definitionsSmartScriptConstantsActionTypesValue35,
    36: GameDefaults.definitionsSmartScriptConstantsActionTypesValue36,
    37: GameDefaults.definitionsSmartScriptConstantsActionTypesValue37,
    38: GameDefaults.definitionsSmartScriptConstantsActionTypesValue38,
    39: GameDefaults.definitionsSmartScriptConstantsActionTypesValue39,
    40: GameDefaults.definitionsSmartScriptConstantsActionTypesValue40,
    41: GameDefaults.definitionsSmartScriptConstantsActionTypesValue41,
    42: GameDefaults.definitionsSmartScriptConstantsActionTypesValue42,
    43: GameDefaults.definitionsSmartScriptConstantsActionTypesValue43,
    44: GameDefaults.definitionsSmartScriptConstantsActionTypesValue44,
    45: GameDefaults.definitionsSmartScriptConstantsActionTypesValue45,
    46: GameDefaults.definitionsSmartScriptConstantsActionTypesValue46,
    47: GameDefaults.definitionsSmartScriptConstantsActionTypesValue47,
    48: GameDefaults.definitionsSmartScriptConstantsActionTypesValue48,
    49: GameDefaults.definitionsSmartScriptConstantsActionTypesValue49,
    50: GameDefaults.definitionsSmartScriptConstantsActionTypesValue50,
    51: GameDefaults.definitionsSmartScriptConstantsActionTypesValue51,
    52: GameDefaults.definitionsSmartScriptConstantsActionTypesValue52,
    53: GameDefaults.definitionsSmartScriptConstantsActionTypesValue53,
    54: GameDefaults.definitionsSmartScriptConstantsActionTypesValue54,
    55: GameDefaults.definitionsSmartScriptConstantsActionTypesValue55,
    56: GameDefaults.definitionsSmartScriptConstantsActionTypesValue56,
    57: GameDefaults.definitionsSmartScriptConstantsActionTypesValue57,
    58: GameDefaults.definitionsSmartScriptConstantsActionTypesValue58,
    59: GameDefaults.definitionsSmartScriptConstantsActionTypesValue59,
    60: GameDefaults.definitionsSmartScriptConstantsActionTypesValue60,
    61: GameDefaults.definitionsSmartScriptConstantsActionTypesValue61,
    62: GameDefaults.definitionsSmartScriptConstantsActionTypesValue62,
    63: GameDefaults.definitionsSmartScriptConstantsActionTypesValue63,
    64: GameDefaults.definitionsSmartScriptConstantsActionTypesValue64,
    65: GameDefaults.definitionsSmartScriptConstantsActionTypesValue65,
    66: GameDefaults.definitionsSmartScriptConstantsActionTypesValue66,
    67: GameDefaults.definitionsSmartScriptConstantsActionTypesValue67,
    68: GameDefaults.definitionsSmartScriptConstantsActionTypesValue68,
    69: GameDefaults.definitionsSmartScriptConstantsActionTypesValue69,
    70: GameDefaults.definitionsSmartScriptConstantsActionTypesValue70,
    71: GameDefaults.definitionsSmartScriptConstantsActionTypesValue71,
    72: GameDefaults.definitionsSmartScriptConstantsActionTypesValue72,
    73: GameDefaults.definitionsSmartScriptConstantsActionTypesValue73,
    74: GameDefaults.definitionsSmartScriptConstantsActionTypesValue74,
    75: GameDefaults.definitionsSmartScriptConstantsActionTypesValue75,
    76: GameDefaults.definitionsSmartScriptConstantsActionTypesValue76,
    77: GameDefaults.definitionsSmartScriptConstantsActionTypesValue77,
    78: GameDefaults.definitionsSmartScriptConstantsActionTypesValue78,
    79: GameDefaults.definitionsSmartScriptConstantsActionTypesValue79,
    80: GameDefaults.definitionsSmartScriptConstantsActionTypesValue80,
    81: GameDefaults.definitionsSmartScriptConstantsActionTypesValue81,
    82: GameDefaults.definitionsSmartScriptConstantsActionTypesValue82,
    83: GameDefaults.definitionsSmartScriptConstantsActionTypesValue83,
    84: GameDefaults.definitionsSmartScriptConstantsActionTypesValue84,
    85: GameDefaults.definitionsSmartScriptConstantsActionTypesValue85,
    86: GameDefaults.definitionsSmartScriptConstantsActionTypesValue86,
    87: GameDefaults.definitionsSmartScriptConstantsActionTypesValue87,
    88: GameDefaults.definitionsSmartScriptConstantsActionTypesValue88,
    89: GameDefaults.definitionsSmartScriptConstantsActionTypesValue89,
    90: GameDefaults.definitionsSmartScriptConstantsActionTypesValue90,
    91: GameDefaults.definitionsSmartScriptConstantsActionTypesValue91,
    92: GameDefaults.definitionsSmartScriptConstantsActionTypesValue92,
    93: GameDefaults.definitionsSmartScriptConstantsActionTypesValue93,
    94: GameDefaults.definitionsSmartScriptConstantsActionTypesValue94,
    95: GameDefaults.definitionsSmartScriptConstantsActionTypesValue95,
    96: GameDefaults.definitionsSmartScriptConstantsActionTypesValue96,
    97: GameDefaults.definitionsSmartScriptConstantsActionTypesValue97,
    98: GameDefaults.definitionsSmartScriptConstantsActionTypesValue98,
    99: GameDefaults.definitionsSmartScriptConstantsActionTypesValue99,
    100: GameDefaults.definitionsSmartScriptConstantsActionTypesValue100,
    101: GameDefaults.definitionsSmartScriptConstantsActionTypesValue101,
    102: GameDefaults.definitionsSmartScriptConstantsActionTypesValue102,
    103: GameDefaults.definitionsSmartScriptConstantsActionTypesValue103,
    104: GameDefaults.definitionsSmartScriptConstantsActionTypesValue104,
    105: GameDefaults.definitionsSmartScriptConstantsActionTypesValue105,
    106: GameDefaults.definitionsSmartScriptConstantsActionTypesValue106,
    107: GameDefaults.definitionsSmartScriptConstantsActionTypesValue107,
    108: GameDefaults.definitionsSmartScriptConstantsActionTypesValue108,
    109: GameDefaults.definitionsSmartScriptConstantsActionTypesValue109,
    110: GameDefaults.definitionsSmartScriptConstantsActionTypesValue110,
    111: GameDefaults.definitionsSmartScriptConstantsActionTypesValue111,
    112: GameDefaults.definitionsSmartScriptConstantsActionTypesValue112,
    113: GameDefaults.definitionsSmartScriptConstantsActionTypesValue113,
    114: GameDefaults.definitionsSmartScriptConstantsActionTypesValue114,
    115: GameDefaults.definitionsSmartScriptConstantsActionTypesValue115,
    116: GameDefaults.definitionsSmartScriptConstantsActionTypesValue116,
    117: GameDefaults.definitionsSmartScriptConstantsActionTypesValue117,
    118: GameDefaults.definitionsSmartScriptConstantsActionTypesValue118,
    121: GameDefaults.definitionsSmartScriptConstantsActionTypesValue121,
    122: GameDefaults.definitionsSmartScriptConstantsActionTypesValue122,
    123: GameDefaults.definitionsSmartScriptConstantsActionTypesValue123,
    124: GameDefaults.definitionsSmartScriptConstantsActionTypesValue124,
    125: GameDefaults.definitionsSmartScriptConstantsActionTypesValue125,
    126: GameDefaults.definitionsSmartScriptConstantsActionTypesValue126,
    131: GameDefaults.definitionsSmartScriptConstantsActionTypesValue131,
    132: GameDefaults.definitionsSmartScriptConstantsActionTypesValue132,
    134: GameDefaults.definitionsSmartScriptConstantsActionTypesValue134,
    135: GameDefaults.definitionsSmartScriptConstantsActionTypesValue135,
    136: GameDefaults.definitionsSmartScriptConstantsActionTypesValue136,
    142: GameDefaults.definitionsSmartScriptConstantsActionTypesValue142,
    201: GameDefaults.definitionsSmartScriptConstantsActionTypesValue201,
    203: GameDefaults.definitionsSmartScriptConstantsActionTypesValue203,
    204: GameDefaults.definitionsSmartScriptConstantsActionTypesValue204,
    205: GameDefaults.definitionsSmartScriptConstantsActionTypesValue205,
    206: GameDefaults.definitionsSmartScriptConstantsActionTypesValue206,
    207: GameDefaults.definitionsSmartScriptConstantsActionTypesValue207,
    208: GameDefaults.definitionsSmartScriptConstantsActionTypesValue208,
    209: GameDefaults.definitionsSmartScriptConstantsActionTypesValue209,
    210: GameDefaults.definitionsSmartScriptConstantsActionTypesValue210,
    211: GameDefaults.definitionsSmartScriptConstantsActionTypesValue211,
    212: GameDefaults.definitionsSmartScriptConstantsActionTypesValue212,
    213: GameDefaults.definitionsSmartScriptConstantsActionTypesValue213,
    214: GameDefaults.definitionsSmartScriptConstantsActionTypesValue214,
    215: GameDefaults.definitionsSmartScriptConstantsActionTypesValue215,
    216: GameDefaults.definitionsSmartScriptConstantsActionTypesValue216,
    217: GameDefaults.definitionsSmartScriptConstantsActionTypesValue217,
    218: GameDefaults.definitionsSmartScriptConstantsActionTypesValue218,
    219: GameDefaults.definitionsSmartScriptConstantsActionTypesValue219,
    220: GameDefaults.definitionsSmartScriptConstantsActionTypesValue220,
    221: GameDefaults.definitionsSmartScriptConstantsActionTypesValue221,
    222: GameDefaults.definitionsSmartScriptConstantsActionTypesValue222,
    223: GameDefaults.definitionsSmartScriptConstantsActionTypesValue223,
    224: GameDefaults.definitionsSmartScriptConstantsActionTypesValue224,
    225: GameDefaults.definitionsSmartScriptConstantsActionTypesValue225,
    226: GameDefaults.definitionsSmartScriptConstantsActionTypesValue226,
    227: GameDefaults.definitionsSmartScriptConstantsActionTypesValue227,
    228: GameDefaults.definitionsSmartScriptConstantsActionTypesValue228,
    229: GameDefaults.definitionsSmartScriptConstantsActionTypesValue229,
    230: GameDefaults.definitionsSmartScriptConstantsActionTypesValue230,
    231: GameDefaults.definitionsSmartScriptConstantsActionTypesValue231,
    232: GameDefaults.definitionsSmartScriptConstantsActionTypesValue232,
    233: GameDefaults.definitionsSmartScriptConstantsActionTypesValue233,
    234: GameDefaults.definitionsSmartScriptConstantsActionTypesValue234,
    235: GameDefaults.definitionsSmartScriptConstantsActionTypesValue235,
    236: GameDefaults.definitionsSmartScriptConstantsActionTypesValue236,
    237: GameDefaults.definitionsSmartScriptConstantsActionTypesValue237,
    238: GameDefaults.definitionsSmartScriptConstantsActionTypesValue238,
    239: GameDefaults.definitionsSmartScriptConstantsActionTypesValue239,
    240: GameDefaults.definitionsSmartScriptConstantsActionTypesValue240,
    241: GameDefaults.definitionsSmartScriptConstantsActionTypesValue241,
    242: GameDefaults.definitionsSmartScriptConstantsActionTypesValue242,
  };
  static SmartParameterGroupConfig actionParameterConfig(
    int type, {
    int param2 = 0,
  }) {
    switch (type) {
      case 1:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTextGroupId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsUseActionTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDelay,
          ),
        );
      case 2:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsArrayTemplateId,
            reference: SmartParameterReference.factionTemplate,
          ),
        );
      case 3:
      case 43:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsModelId,
            reference: SmartParameterReference.creatureDisplay,
          ),
        );
      case 4:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
        );
      case 5:
      case 17:
        return _g(
          IntegerReferenceFieldSpec(
            'Emotes ID',
            reference: SmartParameterReference.emote,
          ),
        );
      case 6:
      case 15:
      case 26:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigQuestId,
            reference: SmartParameterReference.quest,
          ),
        );
      case 7:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAddDirectly,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 8:
        return _g(IntegerNumberFieldSpec('ReactState'));
      case 10:
        return _g(
          IntegerReferenceFieldSpec(
            'Emotes ID 1',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 2',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 3',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 4',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 5',
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            'Emotes ID 6',
            reference: SmartParameterReference.emote,
          ),
        );
      case 11:
      case 85:
      case 134:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTriggerSign,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetNumberLimits,
          ),
        );
      case 12:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTemporaryCallType,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerFlagsFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallSign,
            flags: SmartScriptConstants.summonCreatureFlagItems,
          ),
        );
      case 13:
      case 14:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsIncreasingTheRateOfHatred,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsReducingTheRateOfHatred,
          ),
        );
      case 18:
      case 19:
        return _g(
          IntegerFlagsFieldSpec(
            param2 == 0 ? 'UnitFlags' : 'UnitFlags2',
            flags: param2 == 0
                ? CreatureFlags.unitFlagOptions
                : CreatureFlags.unitFlag2Options,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMarkFields,
            options: const {0: 'UNIT_FIELD_FLAGS', 1: 'UNIT_FIELD_FLAGS_2'},
          ),
        );
      case 20:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAllowAutomaticAttack,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 21:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAllowBattleToMove,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 22:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEventsPhase,
          ),
        );
      case 23:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAdditionPhase,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsReductionPhase,
          ),
        );
      case 25:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 28:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsLayers,
          ),
        );
      case 29:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAngle,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEndBiologicalId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec('Credit ID'),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCreditType,
          ),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsTargetSurvivalRequirements,
            options: const {
              0: GameDefaults.definitionsSmartScriptConstantsWeHaveToSurvive,
              1: GameDefaults.definitionsSmartScriptConstantsAllowDeath,
            },
          ),
        );
      case 30:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue1,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue2,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue3,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue4,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue5,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue6,
          ),
        );
      case 31:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMinimumStage,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMaximumStage,
          ),
        );
      case 33:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigCreatureId,
            reference: SmartParameterReference.creature,
          ),
        );
      case 34:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsField,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigData,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDataType,
          ),
        );
      case 35:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsField,
          ),
        );
      case 36:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsUpdateLevel,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 37:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDelayMilliseconds,
          ),
        );
      case 39:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults
                .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 40:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsWeaponsStatus,
          ),
        );
      case 41:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDelay,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsForceRefreshTime,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRemoveFromWorld,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 42:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMinimumLifeValue,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPercentage,
          ),
        );
      case 44:
        return _g(IntegerNumberFieldSpec('PhaseMask'));
      case 45:
      case 242:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDataFields,
          ),
          IntegerNumberFieldSpec(
            type == 242
                ? GameDefaults.definitionsSmartScriptConstantsIncrement
                : GameDefaults.definitionsSmartScriptConstantsDataValue,
          ),
        );
      case 46:
      case 89:
      case 114:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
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
            GameDefaults.definitionsConditionValueConfigStatus,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 50:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigGameObjectId,
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetCall,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallType,
          ),
        );
      case 52:
        return _g(
          IntegerReferenceFieldSpec(
            'TaxiPath ID',
            reference: SmartParameterReference.taxiPath,
          ),
        );
      case 53:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEscortPathId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec('ReactState'),
        );
      case 54:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults
                .definitionsGameObjectConstantsGameObjectDataSchemasValue06,
          ),
        );
      case 55:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimeOfDisappearing,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMissionFailed,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 56:
      case 57:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEntry,
            reference: SmartParameterReference.item,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigCount,
          ),
        );
      case 58:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAiTemplateId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigParameters1,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigParameters2,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigParameters3,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsParameters4,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsParameters5,
          ),
        );
      case 60:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue46,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSpeed,
          ),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsCreatureEnumsCreatureFlightMovementOptionsValue1,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 62:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigMapId,
            reference: SmartParameterReference.map,
          ),
        );
      case 63:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCounterId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsReset,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsExecuteSubtraction,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 64:
      case 100:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetListId,
          ),
        );
      case 66:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTurnRightNow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRandomHead,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTurnToAnAngle,
          ),
        );
      case 67:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimedEventId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMinimumTimeForFirstTime,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsForTheFirstTime,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsChance,
          ),
        );
      case 68:
        return _g(IntegerNumberFieldSpec('Movie ID'));
      case 69:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPointId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTransportCoordinates,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsControlledMovement,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDistanceOfExposure,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCombatDistance,
          ),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 70:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsObjectRefreshTime,
          ),
        );
      case 71:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEquipmentId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSlotMask,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMainHandy,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue23,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRemoteObjects,
          ),
        );
      case 73:
      case 74:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimedEventId,
          ),
        );
      case 75:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
        );
      case 79:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAngle,
          ),
        );
      case 80:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimeListId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimingType,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAllowOverwrite,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 81:
      case 82:
      case 83:
        return _g(
          IntegerFlagsFieldSpec(
            'NPCFlags',
            flags: CreatureFlags.npcFlagOptions,
          ),
        );
      case 84:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTextGroupId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
        );
      case 86:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTypeOfTargetApplied,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue12,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue22,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue32,
          ),
        );
      case 87:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue13,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue23,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue33,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue42,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue52,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue62,
          ),
        );
      case 88:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMinimumActionId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMaximumActionId,
          ),
        );
      case 90:
      case 91:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsByteValues,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsFieldType,
          ),
        );
      case 92:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsIncludeLateArts,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsItIncludesInstantaneousMagic,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 93:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCustomAnimationId,
          ),
        );
      case 94:
      case 95:
      case 96:
        return _g(
          IntegerFlagsFieldSpec(
            'DynamicFlags',
            flags: CreatureFlags.dynamicFlagOptions,
          ),
        );
      case 97:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsHorizontalSpeed,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsVerticalSpeed,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsJumpingOnYourOwn,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 98:
        return _g(
          IntegerReferenceFieldSpec(
            'GossipMenu ID',
            reference: SmartParameterReference.gossipMenu,
          ),
          IntegerReferenceFieldSpec(
            'NpcText ID',
            reference: SmartParameterReference.npcText,
          ),
        );
      case 99:
      case 118:
        return _g(IntegerNumberFieldSpec(type == 99 ? 'LootState' : 'GOState'));
      case 101:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsGenerateLocation,
          ),
        );
      case 104:
      case 105:
      case 106:
        return _g(
          IntegerFlagsFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsObjectMark,
            flags: GameObjectConstants.gameObjectFlagItems,
          ),
        );
      case 107:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsBiogroupId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 108:
      case 109:
      case 110:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTypeOfResources,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValueOfResources,
          ),
        );
      case 111:
      case 112:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionValueConfigGameEventId,
          ),
        );
      case 113:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathSource,
          ),
        );
      case 115:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId1,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId2,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId3,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId4,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
        );
      case 116:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTheBodySDelayed,
          ),
        );
      case 121:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsViewDistance,
          ),
        );
      case 122:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTimeOfEscape,
          ),
        );
      case 123:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsIncreasingHate,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsReducingHatred,
          ),
        );
      case 124:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsEquipmentId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsForceLoad,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 125:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMinimumTimingId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMaximumTimedId,
          ),
        );
      case 131:
        return _g(
          IntegerNumberFieldSpec('SpawnGroup ID'),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsIgnoreRefresh,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsForce,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 132:
        return _g(
          IntegerNumberFieldSpec('SpawnGroup ID'),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsWhenTheLivelihoodIsRemoved,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 135:
        return _g(
          IntegerReferenceFieldSpec(
            'Cinematic ID',
            reference: SmartParameterReference.cinematicSequence,
          ),
        );
      case 136:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMoveType,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSpeedIntegerPart,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSpeedDecimalPart,
          ),
        );
      case 142:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPercentageOfLife,
          ),
        );
      case 201:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPointId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 204:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOrganisation,
          ),
        );
      case 205:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCombatDistance,
          ),
        );
      case 208:
      case 209:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTypeOfImmunization,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsIdImmunization,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsValue,
          ),
        );
      case 212:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsStopMoving,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMoveExpire,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 216:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMusicType,
          ),
        );
      case 217:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId1,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId2,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId3,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSoundId4,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMusicType,
          ),
        );
      case 218:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsConditionValueConfigSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec('BasePoint 0'),
          IntegerNumberFieldSpec('BasePoint 1'),
          IntegerNumberFieldSpec('BasePoint 2'),
        );
      case 219:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRingSpacing,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallSpacing,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsConicalLength,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsConeAngle,
          ),
        );
      case 220:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSystemTextId,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSaySomething,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 221:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsSpiralA,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsHelixKing,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMaximumRange,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPhiIncrement,
          ),
        );
      case 223:
        return _g(
          IntegerNumberFieldSpec('Action ID'),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsNegative,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCopyTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 225:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsUseTriggerId,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsLabelIndex,
          ),
        );
      case 226:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsConditionValueConfigStatus,
            options: const {
              0: GameDefaults.definitionsSmartScriptConstantsDisableRebirth,
              1: GameDefaults.definitionsSmartScriptConstantsRebornImmediately,
              2: GameDefaults.definitionsSmartScriptConstantsEnableRebirth,
            },
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsGenerateMinimumTime,
          ),
          IntegerNumberFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsGenerateAsLongAsPossible,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRefreshDelay,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTheBodySDelayed,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDonTDisappear,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 227:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsZoomValue,
          ),
        );
      case 228:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDuration,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsNumberOfRepeats,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsStartAngle,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsStepAngle,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
        );
      case 229:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsMagicVisualId,
          ),
        );
      case 230:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsFollow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsFollowType,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
          ),
        );
      case 231:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsHeadingMode,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetType,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetParameters1,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetParameters2,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetParameters3,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsTargetParameters4,
          ),
        );
      case 232:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathId,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathSource,
          ),
        );
      case 233:
        return _g(
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 235:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults
                .definitionsGameObjectConstantsGameObjectDataSchemasValue06,
          ),
        );
      case 236:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsOverwriteTimer,
          ),
        );
      case 237:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsScriptEventId,
          ),
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsParameters,
          ),
        );
      case 238:
        return _g(
          IntegerEnumFieldSpec(
            GameDefaults
                .definitionsSmartScriptConstantsDisableReputationalRewards,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsDisableDropReward,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 239:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsAnimationLevel,
          ),
        );
      case 240:
        return _g(
          IntegerReferenceFieldSpec(
            'GossipMenu ID',
            reference: SmartParameterReference.gossipMenu,
          ),
        );
      case 241:
        return _g(
          IntegerNumberFieldSpec(
            GameDefaults.definitionsSmartScriptConstantsGameObjectGroupId,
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
              ? GameDefaults.definitionsSmartScriptConstantsMinimumPercentage
              : GameDefaults.definitionsSmartScriptConstantsMinimum,
        ),
        IntegerNumberFieldSpec(
          percent
              ? GameDefaults.definitionsSmartScriptConstantsMaximumPercentage
              : GameDefaults.definitionsSmartScriptConstantsMax,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
        hasParam5
            ? IntegerNumberFieldSpec(
                type == 32
                    ? GameDefaults
                          .definitionsSmartScriptConstantsLifePercentageThreshold
                    : type == 74
                    ? GameDefaults
                          .definitionsSmartScriptConstantsPercentageOfLife
                    : type == 110
                    ? GameDefaults
                          .definitionsConditionTypesConditionTypeOptionsValue35
                    : GameDefaults
                          .definitionsSmartScriptConstantsMinimumRangeValue,
              )
            : _unused,
        hasParam6
            ? type == 110
                  ? IntegerEnumFieldSpec(
                      GameDefaults.definitionsSmartScriptConstantsReverse,
                      options: SmartScriptConstants.smartBooleanOptions,
                    )
                  : IntegerNumberFieldSpec(
                      type == 74
                          ? GameDefaults
                                .definitionsGameObjectConstantsGameObjectDataSchemasValue111
                          : GameDefaults
                                .definitionsSmartScriptConstantsMaxRange,
                    )
            : _unused,
      );
    }
    return switch (type) {
      5 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      8 || 31 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsSchoolMask,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      10 || 26 => _g(
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsHostileModel,
          options: SmartScriptConstants.losHostilityOptions,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxDistance,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      11 => _g(
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRebirthConditions,
          options: SmartScriptConstants.respawnConditionOptions,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigMapId,
          reference: SmartParameterReference.map,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigRegionalId,
          reference: SmartParameterReference.area,
        ),
      ),
      13 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: SmartParameterReference.spell,
        ),
      ),
      14 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsLifeGap,
        ),
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
      ),
      15 => _g(
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
      ),
      16 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsOnlyInBattle,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      17 || 35 || 82 || 107 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      19 || 20 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigQuestId,
          reference: SmartParameterReference.quest,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      22 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTextEmoticonsId,
          reference: SmartParameterReference.textEmote,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      23 || 24 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsLayers,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
      ),
      27 || 28 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      29 => _g(
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTriggerOnRemove,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      34 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMoveType,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPointId,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      38 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsDataId,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsValue,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      39 || 40 || 55 || 56 || 57 || 58 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPointId,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsEscortPathId,
        ),
      ),
      108 || 109 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPointId,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      42 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      44 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsPointId,
        ),
      ),
      45 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue6,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      46 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsAreaTriggerId,
        ),
      ),
      52 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTextGroupId,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      59 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTimedEventId,
        ),
      ),
      62 => _g(
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMenuId,
          reference: SmartParameterReference.gossipMenu,
        ),
        IntegerNumberFieldSpec('Action ID'),
      ),
      64 => _g(
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsFilter,
          options: SmartScriptConstants.gossipHelloFilterOptions,
        ),
      ),
      66 => _g(
        IntegerFlagsFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsEventPhaseMask,
          flags: SmartScriptConstants.eventPhaseFlagItems,
        ),
      ),
      68 || 69 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsConditionValueConfigGameEventId,
        ),
      ),
      70 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsGoStatus,
        ),
      ),
      71 => _g(
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue62,
        ),
      ),
      72 => _g(
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue62,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      75 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsBiologicalGuid,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTime,
        ),
      ),
      76 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsGameObjectGuid,
        ),
        IntegerReferenceFieldSpec(
          GameDefaults.definitionsConditionValueConfigGameObjectId,
          reference: SmartParameterReference.gameObject,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTime,
        ),
      ),
      77 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsCounterId,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsValue,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinCooldown,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaxCooldown,
        ),
      ),
      101 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMinimumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsFirstTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
      ),
      102 => _g(
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsMaximumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsFirstTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRepeatForTheLongestTime,
        ),
      ),
      103 || 104 => _g(
        IntegerEnumFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTypeOfUnit,
          options: SmartScriptConstants.nearUnitTypeOptions,
        ),
        IntegerNumberFieldSpec('Entry'),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsConditionValueConfigCount,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsRange,
        ),
        IntegerNumberFieldSpec(
          GameDefaults.definitionsSmartScriptConstantsTimer,
        ),
      ),
      _ => _none,
    };
  }

  static Map<int, String> eventTypesForSource(int sourceType) {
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
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsValue14,
      ),
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMissingHalo,
        reference: SmartParameterReference.spell,
      ),
    ),
    9 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    10 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsBiologicalGuid,
      ),
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    11 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    12 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsStoredTargetId,
      ),
    ),
    13 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
    ),
    14 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsGameObjectGuid,
      ),
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
    ),
    15 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
    ),
    16 => _g(
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsIncludePets,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    17 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMinimumDistance,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxCount,
      ),
    ),
    18 || 21 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
    ),
    19 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsDeathTarget,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    20 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsGeneratedOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    23 => _g(
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsControlOwner,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    24 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
    ),
    25 || 26 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    28 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsRequestView,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMinimumDistance,
      ),
    ),
    29 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsSeatingNumber,
      ),
    ),
    201 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: SmartParameterReference.spell,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsReverse,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMinimumDistance,
      ),
    ),
    202 => _g(
      IntegerNumberFieldSpec(GameDefaults.definitionsSmartScriptConstantsRange),
      IntegerNumberFieldSpec(GameDefaults.definitionsConditionValueConfigCount),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsItSBasedOnItself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    203 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaximumRange,
      ),
      IntegerFlagsFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsDutyMask,
        flags: SmartScriptConstants.targetRoleFlagItems,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsNumberOfResults,
      ),
    ),
    204 => _g(
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    205 => _g(
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsStoreIndex,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsConditionValueConfigObjectType,
        options: SmartScriptConstants.instanceStorageTypeOptions,
      ),
    ),
    206 => _g(
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsFormTheTarget,
        options: SmartScriptConstants.formationTargetTypeOptions,
      ),
      IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsExcludeYourself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    207 => _g(
      IntegerEnumFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsEntityType,
        options: const {
          1: GameDefaults.definitionsSmartScriptConstantsCreature,
          2: GameDefaults
              .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue32,
        },
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsEntryId,
      ),
      IntegerNumberFieldSpec(
        GameDefaults.definitionsSmartScriptConstantsMaxDistance,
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
