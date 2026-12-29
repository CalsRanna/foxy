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
    FoxyMsg.gameSmartScriptFieldsUnused,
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
    0: FoxyMsg.gameSmartScriptOptionsTargetTypesValue0,
    1: FoxyMsg.gameSmartScriptOptionsTargetTypesValue1,
    2: FoxyMsg.gameSmartScriptOptionsTargetTypesValue2,
    3: FoxyMsg.gameSmartScriptOptionsTargetTypesValue3,
    4: FoxyMsg.gameSmartScriptOptionsTargetTypesValue4,
    5: FoxyMsg.gameSmartScriptOptionsTargetTypesValue5,
    6: FoxyMsg.gameSmartScriptOptionsTargetTypesValue6,
    7: FoxyMsg.gameSmartScriptOptionsTargetTypesValue7,
    8: FoxyMsg.gameSmartScriptOptionsTargetTypesValue8,
    9: FoxyMsg.gameSmartScriptOptionsTargetTypesValue9,
    10: FoxyMsg.gameSmartScriptOptionsTargetTypesValue10,
    11: FoxyMsg.gameSmartScriptOptionsTargetTypesValue11,
    12: FoxyMsg.gameSmartScriptOptionsTargetTypesValue12,
    13: FoxyMsg.gameSmartScriptOptionsTargetTypesValue13,
    14: FoxyMsg.gameSmartScriptOptionsTargetTypesValue14,
    15: FoxyMsg.gameSmartScriptOptionsTargetTypesValue15,
    16: FoxyMsg.gameSmartScriptOptionsTargetTypesValue16,
    17: FoxyMsg.gameSmartScriptOptionsTargetTypesValue17,
    18: FoxyMsg.gameSmartScriptOptionsTargetTypesValue18,
    19: FoxyMsg.gameSmartScriptOptionsTargetTypesValue19,
    20: FoxyMsg.gameSmartScriptOptionsTargetTypesValue20,
    21: FoxyMsg.gameSmartScriptOptionsTargetTypesValue21,
    22: FoxyMsg.gameSmartScriptOptionsTargetTypesValue22,
    23: FoxyMsg.gameSmartScriptOptionsTargetTypesValue23,
    24: FoxyMsg.gameSmartScriptOptionsTargetTypesValue24,
    25: FoxyMsg.gameSmartScriptOptionsTargetTypesValue25,
    26: FoxyMsg.gameSmartScriptOptionsTargetTypesValue26,
    28: FoxyMsg.gameSmartScriptOptionsTargetTypesValue28,
    29: FoxyMsg.gameSmartScriptOptionsTargetTypesValue29,
    201: FoxyMsg.gameSmartScriptOptionsTargetTypesValue201,
    202: FoxyMsg.gameSmartScriptOptionsTargetTypesValue202,
    203: FoxyMsg.gameSmartScriptOptionsTargetTypesValue203,
    204: FoxyMsg.gameSmartScriptOptionsTargetTypesValue204,
    205: FoxyMsg.gameSmartScriptOptionsTargetTypesValue205,
    206: FoxyMsg.gameSmartScriptOptionsTargetTypesValue206,
    207: FoxyMsg.gameSmartScriptOptionsTargetTypesValue207,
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
    0: FoxyMsg.gameSmartScriptOptionsSourceTypesValue0,
    1: FoxyMsg.gameSmartScriptOptionsSourceTypesValue1,
    2: FoxyMsg.gameSmartScriptOptionsSourceTypesValue2,
    9: FoxyMsg.gameSmartScriptOptionsSourceTypesValue9,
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
    0: FoxyMsg.gameSmartScriptOptionsConditionBooleanOptionsValue0,
    1: FoxyMsg.gameSmartScriptOptionsConditionBooleanOptionsValue1,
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
    0: FoxyMsg.gameSmartScriptOptionsGossipHelloFilterOptionsValue0,
    1: FoxyMsg.gameSmartScriptOptionsGossipHelloFilterOptionsValue1,
    2: FoxyMsg.gameSmartScriptOptionsGossipHelloFilterOptionsValue2,
  };
  static const formationTargetTypeOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('MEMBERS'),
    1: FoxyMessage.literal('LEADER'),
    2: FoxyMessage.literal('ALL'),
  };
  static const eventTypes = <int, FoxyMessage>{
    0: FoxyMsg.gameSmartScriptOptionsEventTypesValue0,
    1: FoxyMsg.gameSmartScriptOptionsEventTypesValue1,
    2: FoxyMsg.gameSmartScriptOptionsEventTypesValue2,
    3: FoxyMsg.gameSmartScriptOptionsEventTypesValue3,
    4: FoxyMsg.gameSmartScriptOptionsEventTypesValue4,
    5: FoxyMsg.gameSmartScriptOptionsEventTypesValue5,
    6: FoxyMsg.gameSmartScriptOptionsEventTypesValue6,
    7: FoxyMsg.gameSmartScriptOptionsEventTypesValue7,
    8: FoxyMsg.gameSmartScriptOptionsEventTypesValue8,
    9: FoxyMsg.gameSmartScriptOptionsEventTypesValue9,
    10: FoxyMsg.gameSmartScriptOptionsEventTypesValue10,
    11: FoxyMsg.gameSmartScriptOptionsEventTypesValue11,
    12: FoxyMsg.gameSmartScriptOptionsEventTypesValue12,
    13: FoxyMsg.gameSmartScriptOptionsEventTypesValue13,
    14: FoxyMsg.gameSmartScriptOptionsEventTypesValue14,
    15: FoxyMsg.gameSmartScriptOptionsEventTypesValue15,
    16: FoxyMsg.gameSmartScriptOptionsEventTypesValue16,
    17: FoxyMsg.gameSmartScriptOptionsEventTypesValue17,
    18: FoxyMsg.gameSmartScriptOptionsEventTypesValue18,
    19: FoxyMsg.gameSmartScriptOptionsEventTypesValue19,
    20: FoxyMsg.gameSmartScriptOptionsEventTypesValue20,
    21: FoxyMsg.gameSmartScriptOptionsEventTypesValue21,
    22: FoxyMsg.gameSmartScriptOptionsEventTypesValue22,
    23: FoxyMsg.gameSmartScriptOptionsEventTypesValue23,
    24: FoxyMsg.gameSmartScriptOptionsEventTypesValue24,
    25: FoxyMsg.gameSmartScriptOptionsEventTypesValue25,
    26: FoxyMsg.gameSmartScriptOptionsEventTypesValue26,
    27: FoxyMsg.gameSmartScriptOptionsEventTypesValue27,
    28: FoxyMsg.gameSmartScriptOptionsEventTypesValue28,
    29: FoxyMsg.gameSmartScriptOptionsEventTypesValue29,
    30: FoxyMsg.gameSmartScriptOptionsEventTypesValue30,
    31: FoxyMsg.gameSmartScriptOptionsEventTypesValue31,
    32: FoxyMsg.gameSmartScriptOptionsEventTypesValue32,
    33: FoxyMsg.gameSmartScriptOptionsEventTypesValue33,
    34: FoxyMsg.gameSmartScriptOptionsEventTypesValue34,
    35: FoxyMsg.gameSmartScriptOptionsEventTypesValue35,
    36: FoxyMsg.gameSmartScriptOptionsEventTypesValue36,
    37: FoxyMsg.gameSmartScriptOptionsEventTypesValue37,
    38: FoxyMsg.gameSmartScriptOptionsEventTypesValue38,
    39: FoxyMsg.gameSmartScriptOptionsEventTypesValue39,
    40: FoxyMsg.gameSmartScriptOptionsEventTypesValue40,
    41: FoxyMsg.gameSmartScriptOptionsEventTypesValue41,
    42: FoxyMsg.gameSmartScriptOptionsEventTypesValue42,
    43: FoxyMsg.gameSmartScriptOptionsEventTypesValue43,
    44: FoxyMsg.gameSmartScriptOptionsEventTypesValue44,
    45: FoxyMsg.gameSmartScriptOptionsEventTypesValue45,
    46: FoxyMsg.gameSmartScriptOptionsEventTypesValue46,
    47: FoxyMsg.gameSmartScriptOptionsEventTypesValue47,
    48: FoxyMsg.gameSmartScriptOptionsEventTypesValue48,
    49: FoxyMsg.gameSmartScriptOptionsEventTypesValue49,
    50: FoxyMsg.gameSmartScriptOptionsEventTypesValue50,
    51: FoxyMsg.gameSmartScriptOptionsEventTypesValue51,
    52: FoxyMsg.gameSmartScriptOptionsEventTypesValue52,
    53: FoxyMsg.gameSmartScriptOptionsEventTypesValue53,
    54: FoxyMsg.gameSmartScriptOptionsEventTypesValue54,
    55: FoxyMsg.gameSmartScriptOptionsEventTypesValue55,
    56: FoxyMsg.gameSmartScriptOptionsEventTypesValue56,
    57: FoxyMsg.gameSmartScriptOptionsEventTypesValue57,
    58: FoxyMsg.gameSmartScriptOptionsEventTypesValue58,
    59: FoxyMsg.gameSmartScriptOptionsEventTypesValue59,
    60: FoxyMsg.gameSmartScriptOptionsEventTypesValue60,
    61: FoxyMsg.gameSmartScriptOptionsEventTypesValue61,
    62: FoxyMsg.gameSmartScriptOptionsEventTypesValue62,
    63: FoxyMsg.gameSmartScriptOptionsEventTypesValue63,
    64: FoxyMsg.gameSmartScriptOptionsEventTypesValue64,
    65: FoxyMsg.gameSmartScriptOptionsEventTypesValue65,
    66: FoxyMsg.gameSmartScriptOptionsEventTypesValue66,
    67: FoxyMsg.gameSmartScriptOptionsEventTypesValue67,
    68: FoxyMsg.gameSmartScriptOptionsEventTypesValue68,
    69: FoxyMsg.gameSmartScriptOptionsEventTypesValue69,
    70: FoxyMsg.gameSmartScriptOptionsEventTypesValue70,
    71: FoxyMsg.gameSmartScriptOptionsEventTypesValue71,
    72: FoxyMsg.gameSmartScriptOptionsEventTypesValue72,
    73: FoxyMsg.gameSmartScriptOptionsEventTypesValue73,
    74: FoxyMsg.gameSmartScriptOptionsEventTypesValue74,
    75: FoxyMsg.gameSmartScriptOptionsEventTypesValue75,
    76: FoxyMsg.gameSmartScriptOptionsEventTypesValue76,
    77: FoxyMsg.gameSmartScriptOptionsEventTypesValue77,
    82: FoxyMsg.gameSmartScriptOptionsEventTypesValue82,
    101: FoxyMsg.gameSmartScriptOptionsEventTypesValue101,
    102: FoxyMsg.gameSmartScriptOptionsEventTypesValue102,
    103: FoxyMsg.gameSmartScriptOptionsEventTypesValue103,
    104: FoxyMsg.gameSmartScriptOptionsEventTypesValue104,
    105: FoxyMsg.gameSmartScriptOptionsEventTypesValue105,
    106: FoxyMsg.gameSmartScriptOptionsEventTypesValue106,
    107: FoxyMsg.gameSmartScriptOptionsEventTypesValue107,
    108: FoxyMsg.gameSmartScriptOptionsEventTypesValue108,
    109: FoxyMsg.gameSmartScriptOptionsEventTypesValue109,
    110: FoxyMsg.gameSmartScriptOptionsEventTypesValue110,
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
    1: FoxyMsg.gameSmartScriptOptionsActionTypesValue1,
    2: FoxyMsg.gameSmartScriptOptionsActionTypesValue2,
    3: FoxyMsg.gameSmartScriptOptionsActionTypesValue3,
    4: FoxyMsg.gameSmartScriptOptionsActionTypesValue4,
    5: FoxyMsg.gameSmartScriptOptionsActionTypesValue5,
    6: FoxyMsg.gameSmartScriptOptionsActionTypesValue6,
    7: FoxyMsg.gameSmartScriptOptionsActionTypesValue7,
    8: FoxyMsg.gameSmartScriptOptionsActionTypesValue8,
    9: FoxyMsg.gameSmartScriptOptionsActionTypesValue9,
    10: FoxyMsg.gameSmartScriptOptionsActionTypesValue10,
    11: FoxyMsg.gameSmartScriptOptionsActionTypesValue11,
    12: FoxyMsg.gameSmartScriptOptionsActionTypesValue12,
    13: FoxyMsg.gameSmartScriptOptionsActionTypesValue13,
    14: FoxyMsg.gameSmartScriptOptionsActionTypesValue14,
    15: FoxyMsg.gameSmartScriptOptionsActionTypesValue15,
    17: FoxyMsg.gameSmartScriptOptionsActionTypesValue17,
    18: FoxyMsg.gameSmartScriptOptionsActionTypesValue18,
    19: FoxyMsg.gameSmartScriptOptionsActionTypesValue19,
    20: FoxyMsg.gameSmartScriptOptionsActionTypesValue20,
    21: FoxyMsg.gameSmartScriptOptionsActionTypesValue21,
    22: FoxyMsg.gameSmartScriptOptionsActionTypesValue22,
    23: FoxyMsg.gameSmartScriptOptionsActionTypesValue23,
    24: FoxyMsg.gameSmartScriptOptionsEventTypesValue7,
    25: FoxyMsg.gameSmartScriptOptionsActionTypesValue25,
    26: FoxyMsg.gameSmartScriptOptionsActionTypesValue26,
    27: FoxyMsg.gameSmartScriptOptionsActionTypesValue27,
    28: FoxyMsg.gameSmartScriptOptionsActionTypesValue28,
    29: FoxyMsg.gameSmartScriptOptionsActionTypesValue29,
    30: FoxyMsg.gameSmartScriptOptionsActionTypesValue30,
    31: FoxyMsg.gameSmartScriptOptionsActionTypesValue31,
    32: FoxyMsg.gameSmartScriptOptionsActionTypesValue32,
    33: FoxyMsg.gameSmartScriptOptionsActionTypesValue33,
    34: FoxyMsg.gameSmartScriptOptionsActionTypesValue34,
    35: FoxyMsg.gameSmartScriptOptionsActionTypesValue35,
    36: FoxyMsg.gameSmartScriptOptionsActionTypesValue36,
    37: FoxyMsg.gameSmartScriptOptionsActionTypesValue37,
    38: FoxyMsg.gameSmartScriptOptionsActionTypesValue38,
    39: FoxyMsg.gameSmartScriptOptionsActionTypesValue39,
    40: FoxyMsg.gameSmartScriptOptionsActionTypesValue40,
    41: FoxyMsg.gameSmartScriptOptionsActionTypesValue41,
    42: FoxyMsg.gameSmartScriptOptionsActionTypesValue42,
    43: FoxyMsg.gameSmartScriptOptionsActionTypesValue43,
    44: FoxyMsg.gameSmartScriptOptionsActionTypesValue44,
    45: FoxyMsg.gameSmartScriptOptionsActionTypesValue45,
    46: FoxyMsg.gameSmartScriptOptionsActionTypesValue46,
    47: FoxyMsg.gameSmartScriptOptionsActionTypesValue47,
    48: FoxyMsg.gameSmartScriptOptionsActionTypesValue48,
    49: FoxyMsg.gameSmartScriptOptionsActionTypesValue49,
    50: FoxyMsg.gameSmartScriptOptionsActionTypesValue50,
    51: FoxyMsg.gameSmartScriptOptionsActionTypesValue51,
    52: FoxyMsg.gameSmartScriptOptionsActionTypesValue52,
    53: FoxyMsg.gameSmartScriptOptionsActionTypesValue53,
    54: FoxyMsg.gameSmartScriptOptionsActionTypesValue54,
    55: FoxyMsg.gameSmartScriptOptionsActionTypesValue55,
    56: FoxyMsg.gameSmartScriptOptionsActionTypesValue56,
    57: FoxyMsg.gameSmartScriptOptionsActionTypesValue57,
    58: FoxyMsg.gameSmartScriptOptionsActionTypesValue58,
    59: FoxyMsg.gameSmartScriptOptionsActionTypesValue59,
    60: FoxyMsg.gameSmartScriptOptionsActionTypesValue60,
    61: FoxyMsg.gameSmartScriptOptionsActionTypesValue61,
    62: FoxyMsg.gameSmartScriptOptionsActionTypesValue62,
    63: FoxyMsg.gameSmartScriptOptionsActionTypesValue63,
    64: FoxyMsg.gameSmartScriptOptionsActionTypesValue64,
    65: FoxyMsg.gameSmartScriptOptionsActionTypesValue65,
    66: FoxyMsg.gameSmartScriptOptionsActionTypesValue66,
    67: FoxyMsg.gameSmartScriptOptionsActionTypesValue67,
    68: FoxyMsg.gameSmartScriptOptionsActionTypesValue68,
    69: FoxyMsg.gameSmartScriptOptionsActionTypesValue69,
    70: FoxyMsg.gameSmartScriptOptionsActionTypesValue70,
    71: FoxyMsg.gameSmartScriptOptionsActionTypesValue71,
    72: FoxyMsg.gameSmartScriptOptionsActionTypesValue72,
    73: FoxyMsg.gameSmartScriptOptionsActionTypesValue73,
    74: FoxyMsg.gameSmartScriptOptionsActionTypesValue74,
    75: FoxyMsg.gameSmartScriptOptionsActionTypesValue75,
    76: FoxyMsg.gameSmartScriptOptionsActionTypesValue76,
    77: FoxyMsg.gameSmartScriptOptionsActionTypesValue77,
    78: FoxyMsg.gameSmartScriptOptionsActionTypesValue78,
    79: FoxyMsg.gameSmartScriptOptionsActionTypesValue79,
    80: FoxyMsg.gameSmartScriptOptionsActionTypesValue80,
    81: FoxyMsg.gameSmartScriptOptionsActionTypesValue81,
    82: FoxyMsg.gameSmartScriptOptionsActionTypesValue82,
    83: FoxyMsg.gameSmartScriptOptionsActionTypesValue83,
    84: FoxyMsg.gameSmartScriptOptionsActionTypesValue84,
    85: FoxyMsg.gameSmartScriptOptionsActionTypesValue85,
    86: FoxyMsg.gameSmartScriptOptionsActionTypesValue86,
    87: FoxyMsg.gameSmartScriptOptionsActionTypesValue87,
    88: FoxyMsg.gameSmartScriptOptionsActionTypesValue88,
    89: FoxyMsg.gameSmartScriptOptionsActionTypesValue89,
    90: FoxyMsg.gameSmartScriptOptionsActionTypesValue90,
    91: FoxyMsg.gameSmartScriptOptionsActionTypesValue91,
    92: FoxyMsg.gameSmartScriptOptionsActionTypesValue92,
    93: FoxyMsg.gameSmartScriptOptionsActionTypesValue93,
    94: FoxyMsg.gameSmartScriptOptionsActionTypesValue94,
    95: FoxyMsg.gameSmartScriptOptionsActionTypesValue95,
    96: FoxyMsg.gameSmartScriptOptionsActionTypesValue96,
    97: FoxyMsg.gameSmartScriptOptionsActionTypesValue97,
    98: FoxyMsg.gameSmartScriptOptionsActionTypesValue98,
    99: FoxyMsg.gameSmartScriptOptionsActionTypesValue99,
    100: FoxyMsg.gameSmartScriptOptionsActionTypesValue100,
    101: FoxyMsg.gameSmartScriptOptionsActionTypesValue101,
    102: FoxyMsg.gameSmartScriptOptionsActionTypesValue102,
    103: FoxyMsg.gameSmartScriptOptionsActionTypesValue103,
    104: FoxyMsg.gameSmartScriptOptionsActionTypesValue104,
    105: FoxyMsg.gameSmartScriptOptionsActionTypesValue105,
    106: FoxyMsg.gameSmartScriptOptionsActionTypesValue106,
    107: FoxyMsg.gameSmartScriptOptionsActionTypesValue107,
    108: FoxyMsg.gameSmartScriptOptionsActionTypesValue108,
    109: FoxyMsg.gameSmartScriptOptionsActionTypesValue109,
    110: FoxyMsg.gameSmartScriptOptionsActionTypesValue110,
    111: FoxyMsg.gameSmartScriptOptionsActionTypesValue111,
    112: FoxyMsg.gameSmartScriptOptionsActionTypesValue112,
    113: FoxyMsg.gameSmartScriptOptionsActionTypesValue113,
    114: FoxyMsg.gameSmartScriptOptionsActionTypesValue114,
    115: FoxyMsg.gameSmartScriptOptionsActionTypesValue115,
    116: FoxyMsg.gameSmartScriptOptionsActionTypesValue116,
    117: FoxyMsg.gameSmartScriptOptionsActionTypesValue117,
    118: FoxyMsg.gameSmartScriptOptionsActionTypesValue118,
    121: FoxyMsg.gameSmartScriptOptionsActionTypesValue121,
    122: FoxyMsg.gameSmartScriptOptionsActionTypesValue122,
    123: FoxyMsg.gameSmartScriptOptionsActionTypesValue123,
    124: FoxyMsg.gameSmartScriptOptionsActionTypesValue124,
    125: FoxyMsg.gameSmartScriptOptionsActionTypesValue125,
    126: FoxyMsg.gameSmartScriptOptionsActionTypesValue126,
    131: FoxyMsg.gameSmartScriptOptionsActionTypesValue131,
    132: FoxyMsg.gameSmartScriptOptionsActionTypesValue132,
    134: FoxyMsg.gameSmartScriptOptionsActionTypesValue134,
    135: FoxyMsg.gameSmartScriptOptionsActionTypesValue135,
    136: FoxyMsg.gameSmartScriptOptionsActionTypesValue136,
    142: FoxyMsg.gameSmartScriptOptionsActionTypesValue142,
    201: FoxyMsg.gameSmartScriptOptionsActionTypesValue201,
    203: FoxyMsg.gameSmartScriptOptionsActionTypesValue203,
    204: FoxyMsg.gameSmartScriptOptionsActionTypesValue204,
    205: FoxyMsg.gameSmartScriptOptionsActionTypesValue205,
    206: FoxyMsg.gameSmartScriptOptionsActionTypesValue206,
    207: FoxyMsg.gameSmartScriptOptionsActionTypesValue207,
    208: FoxyMsg.gameSmartScriptOptionsActionTypesValue208,
    209: FoxyMsg.gameSmartScriptOptionsActionTypesValue209,
    210: FoxyMsg.gameSmartScriptOptionsActionTypesValue210,
    211: FoxyMsg.gameSmartScriptOptionsActionTypesValue211,
    212: FoxyMsg.gameSmartScriptOptionsActionTypesValue212,
    213: FoxyMsg.gameSmartScriptOptionsActionTypesValue213,
    214: FoxyMsg.gameSmartScriptOptionsActionTypesValue214,
    215: FoxyMsg.gameSmartScriptOptionsActionTypesValue215,
    216: FoxyMsg.gameSmartScriptOptionsActionTypesValue216,
    217: FoxyMsg.gameSmartScriptOptionsActionTypesValue217,
    218: FoxyMsg.gameSmartScriptOptionsActionTypesValue218,
    219: FoxyMsg.gameSmartScriptOptionsActionTypesValue219,
    220: FoxyMsg.gameSmartScriptOptionsActionTypesValue220,
    221: FoxyMsg.gameSmartScriptOptionsActionTypesValue221,
    222: FoxyMsg.gameSmartScriptOptionsActionTypesValue222,
    223: FoxyMsg.gameSmartScriptOptionsActionTypesValue223,
    224: FoxyMsg.gameSmartScriptOptionsActionTypesValue224,
    225: FoxyMsg.gameSmartScriptOptionsActionTypesValue225,
    226: FoxyMsg.gameSmartScriptOptionsActionTypesValue226,
    227: FoxyMsg.gameSmartScriptOptionsActionTypesValue227,
    228: FoxyMsg.gameSmartScriptOptionsActionTypesValue228,
    229: FoxyMsg.gameSmartScriptOptionsActionTypesValue229,
    230: FoxyMsg.gameSmartScriptOptionsActionTypesValue230,
    231: FoxyMsg.gameSmartScriptOptionsActionTypesValue231,
    232: FoxyMsg.gameSmartScriptOptionsActionTypesValue232,
    233: FoxyMsg.gameSmartScriptOptionsActionTypesValue233,
    234: FoxyMsg.gameSmartScriptOptionsActionTypesValue234,
    235: FoxyMsg.gameSmartScriptOptionsActionTypesValue235,
    236: FoxyMsg.gameSmartScriptOptionsActionTypesValue236,
    237: FoxyMsg.gameSmartScriptOptionsActionTypesValue237,
    238: FoxyMsg.gameSmartScriptOptionsActionTypesValue238,
    239: FoxyMsg.gameSmartScriptOptionsActionTypesValue239,
    240: FoxyMsg.gameSmartScriptOptionsActionTypesValue240,
    241: FoxyMsg.gameSmartScriptOptionsActionTypesValue241,
    242: FoxyMsg.gameSmartScriptOptionsActionTypesValue242,
  };
  static SmartParameterGroupConfig actionParameterConfig(
    int type, {
    int param2 = 0,
  }) {
    switch (type) {
      case 1:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTextGroupId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsUseActionTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDelay),
        );
      case 2:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsArrayTemplateId,
            reference: SmartParameterReference.factionTemplate,
          ),
        );
      case 3:
      case 43:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsModelId,
            reference: SmartParameterReference.creatureDisplay,
          ),
        );
      case 4:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 5:
      case 17:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID'),
            reference: SmartParameterReference.emote,
          ),
        );
      case 6:
      case 15:
      case 26:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
        );
      case 7:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAddDirectly,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 8:
        return _g(IntegerNumberFieldSpec(FoxyFieldLabel.literal('ReactState')));
      case 10:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 1'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 2'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 3'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 4'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 5'),
            reference: SmartParameterReference.emote,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Emotes ID 6'),
            reference: SmartParameterReference.emote,
          ),
        );
      case 11:
      case 85:
      case 134:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTriggerSign),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetNumberLimits,
          ),
        );
      case 12:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTemporaryCallType,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerFlagsFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCallSign,
            flags: SmartScriptConstants.summonCreatureFlagItems,
          ),
        );
      case 13:
      case 14:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsIncreasingTheRateOfHatred,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsReducingTheRateOfHatred,
          ),
        );
      case 18:
      case 19:
        return _g(
          IntegerFlagsFieldSpec(
            param2 == 0
                ? const FoxyFieldLabel.literal('UnitFlags')
                : const FoxyFieldLabel.literal('UnitFlags2'),
            flags: param2 == 0
                ? CreatureFlags.unitFlagOptions
                : CreatureFlags.unitFlag2Options,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMarkFields,
            options: const {
              0: FoxyMessage.literal('UNIT_FIELD_FLAGS'),
              1: FoxyMessage.literal('UNIT_FIELD_FLAGS_2'),
            },
          ),
        );
      case 20:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAllowAutomaticAttack,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 21:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAllowBattleToMove,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 22:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEventsPhase),
        );
      case 23:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAdditionPhase),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsReductionPhase),
        );
      case 25:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 28:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsLayers),
        );
      case 29:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAngle),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsEndBiologicalId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('Credit ID')),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCreditType),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetSurvivalRequirements,
            options: const {
              0: FoxyMsg.gameSmartScriptOptionsWeHaveToSurvive,
              1: FoxyMsg.gameSmartScriptOptionsAllowDeath,
            },
          ),
        );
      case 30:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue1),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue2),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue3),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue4),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue5),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue6),
        );
      case 31:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumStage),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaximumStage),
        );
      case 33:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
        );
      case 34:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsField),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsData),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDataType),
        );
      case 35:
        return _g(IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsField));
      case 36:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsUpdateLevel,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 37:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDelayMilliseconds,
          ),
        );
      case 39:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 40:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsWeaponsStatus),
        );
      case 41:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDelay),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsForceRefreshTime),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRemoveFromWorld,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 42:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumLifeValue),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPercentage),
        );
      case 44:
        return _g(IntegerNumberFieldSpec(FoxyFieldLabel.literal('PhaseMask')));
      case 45:
      case 242:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDataFields),
          IntegerNumberFieldSpec(
            type == 242
                ? FoxyMsg.gameSmartScriptFieldsIncrement
                : FoxyMsg.gameSmartScriptFieldsDataValue,
          ),
        );
      case 46:
      case 89:
      case 114:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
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
            FoxyMsg.gameSmartScriptFieldsStatus,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 50:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGameObjectId,
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTargetCall),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCallType),
        );
      case 52:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('TaxiPath ID'),
            reference: SmartParameterReference.taxiPath,
          ),
        );
      case 53:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEscortPathId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('ReactState')),
        );
      case 54:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue06,
          ),
        );
      case 55:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTimeOfDisappearing,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMissionFailed,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 56:
      case 57:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsEntry,
            reference: SmartParameterReference.item,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCount),
        );
      case 58:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAiTemplateId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters1),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters2),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters3),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters4),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters5),
        );
      case 60:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue46,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSpeed),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCreatureFlightMovementOptionsValue1,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 62:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMapId,
            reference: SmartParameterReference.map,
          ),
        );
      case 63:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCounterId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsReset,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsExecuteSubtraction,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 64:
      case 100:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTargetListId),
        );
      case 66:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTurnRightNow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRandomHead,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTurnToAnAngle),
        );
      case 67:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimedEventId),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMinimumTimeForFirstTime,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsForTheFirstTime),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsChance),
        );
      case 68:
        return _g(IntegerNumberFieldSpec(FoxyFieldLabel.literal('Movie ID')));
      case 69:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTransportCoordinates,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsControlledMovement,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDistanceOfExposure,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCombatDistance),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 70:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsObjectRefreshTime,
          ),
        );
      case 71:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEquipmentId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSlotMask),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMainHandy),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsItemInventoryTypeOptionsValue23,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRemoteObjects),
        );
      case 73:
      case 74:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimedEventId),
        );
      case 75:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
        );
      case 79:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAngle),
        );
      case 80:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimeListId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimingType),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAllowOverwrite,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 81:
      case 82:
      case 83:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyFieldLabel.literal('NPCFlags'),
            flags: CreatureFlags.npcFlagOptions,
          ),
        );
      case 84:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTextGroupId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
        );
      case 86:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTypeOfTargetApplied,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue12),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue22),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue32),
        );
      case 87:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue13),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue23),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue33),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue42),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue52),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue62),
        );
      case 88:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumActionId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaximumActionId),
        );
      case 90:
      case 91:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsByteValues),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsFieldType),
        );
      case 92:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsIncludeLateArts,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsItIncludesInstantaneousMagic,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 93:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCustomAnimationId,
          ),
        );
      case 94:
      case 95:
      case 96:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyFieldLabel.literal('DynamicFlags'),
            flags: CreatureFlags.dynamicFlagOptions,
          ),
        );
      case 97:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsHorizontalSpeed),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsVerticalSpeed),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsJumpingOnYourOwn,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 98:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('GossipMenu ID'),
            reference: SmartParameterReference.gossipMenu,
          ),
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('NpcText ID'),
            reference: SmartParameterReference.npcText,
          ),
        );
      case 99:
      case 118:
        return _g(
          IntegerNumberFieldSpec(
            type == 99
                ? const FoxyFieldLabel.literal('LootState')
                : const FoxyFieldLabel.literal('GOState'),
          ),
        );
      case 101:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGenerateLocation),
        );
      case 104:
      case 105:
      case 106:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyMsg.gameSmartScriptFieldsObjectMark,
            flags: GameObjectConstants.gameObjectFlagItems,
          ),
        );
      case 107:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsBiogroupId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 108:
      case 109:
      case 110:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTypeOfResources),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValueOfResources),
        );
      case 111:
      case 112:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGameEventId),
        );
      case 113:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPathSource),
        );
      case 115:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId1),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId2),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId3),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId4),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 116:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTheBodySDelayed),
        );
      case 121:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsViewDistance),
        );
      case 122:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimeOfEscape),
        );
      case 123:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsIncreasingHate),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsReducingHatred),
        );
      case 124:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEquipmentId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsForceLoad,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 125:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumTimingId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaximumTimedId),
        );
      case 131:
        return _g(
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsIgnoreRefresh,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsForce,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 132:
        return _g(
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsWhenTheLivelihoodIsRemoved,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 135:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('Cinematic ID'),
            reference: SmartParameterReference.cinematicSequence,
          ),
        );
      case 136:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMoveType),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSpeedIntegerPart),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSpeedDecimalPart),
        );
      case 142:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPercentageOfLife),
        );
      case 201:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 204:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsOrganisation),
        );
      case 205:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCombatDistance),
        );
      case 208:
      case 209:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTypeOfImmunization,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsIdImmunization),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue),
        );
      case 212:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsStopMoving,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMoveExpire,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 216:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMusicType),
        );
      case 217:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId1),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId2),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId3),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSoundId4),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMusicType),
        );
      case 218:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyMsg.gameSmartScriptFieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('BasePoint 0')),
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('BasePoint 1')),
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('BasePoint 2')),
        );
      case 219:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRingSpacing),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCallSpacing),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsConicalLength),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsConeAngle),
        );
      case 220:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSystemTextId),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsSaySomething,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 221:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSpiralA),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsHelixKing),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaximumRange),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPhiIncrement),
        );
      case 223:
        return _g(
          IntegerNumberFieldSpec(FoxyFieldLabel.literal('Action ID')),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsNegative,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCopyTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 225:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsUseTriggerId,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsLabelIndex),
        );
      case 226:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsStatus,
            options: const {
              0: FoxyMsg.gameSmartScriptOptionsDisableRebirth,
              1: FoxyMsg.gameSmartScriptOptionsRebornImmediately,
              2: FoxyMsg.gameSmartScriptOptionsEnableRebirth,
            },
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGenerateMinimumTime,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGenerateAsLongAsPossible,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRefreshDelay),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTheBodySDelayed),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDonTDisappear,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 227:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsZoomValue),
        );
      case 228:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDuration),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsNumberOfRepeats),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsStartAngle),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsStepAngle),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 229:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMagicVisualId),
        );
      case 230:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsFollow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsFollowType),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
          ),
        );
      case 231:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsHeadingMode),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetType,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetParameters1,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetParameters2,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetParameters3,
          ),
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsTargetParameters4,
          ),
        );
      case 232:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPathId,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPathSource),
        );
      case 233:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyMsg.gameSmartScriptFieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 235:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue06,
          ),
        );
      case 236:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsOverwriteTimer),
        );
      case 237:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsScriptEventId),
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsParameters),
        );
      case 238:
        return _g(
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDisableReputationalRewards,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyMsg.gameSmartScriptFieldsDisableDropReward,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 239:
        return _g(
          IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAnimationLevel),
        );
      case 240:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyFieldLabel.literal('GossipMenu ID'),
            reference: SmartParameterReference.gossipMenu,
          ),
        );
      case 241:
        return _g(
          IntegerNumberFieldSpec(
            FoxyMsg.gameSmartScriptFieldsGameObjectGroupId,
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
              ? FoxyMsg.gameSmartScriptFieldsMinimumPercentage
              : FoxyMsg.gameSmartScriptFieldsMinimum,
        ),
        IntegerNumberFieldSpec(
          percent
              ? FoxyMsg.gameSmartScriptFieldsMaximumPercentage
              : FoxyMsg.gameSmartScriptFieldsMax,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        hasParam5
            ? IntegerNumberFieldSpec(
                type == 32
                    ? FoxyMsg.gameSmartScriptFieldsLifePercentageThreshold
                    : type == 74
                    ? FoxyMsg.gameSmartScriptFieldsPercentageOfLife
                    : type == 110
                    ? FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35
                    : FoxyMsg.gameSmartScriptFieldsMinimumRangeValue,
              )
            : _unused,
        hasParam6
            ? type == 110
                  ? IntegerEnumFieldSpec(
                      FoxyMsg.gameSmartScriptFieldsReverse,
                      options: SmartScriptConstants.smartBooleanOptions,
                    )
                  : IntegerNumberFieldSpec(
                      type == 74
                          ? FoxyMsg
                                .gameSmartScriptFieldsGameObjectDataSchemasValue111
                          : FoxyMsg.gameSmartScriptFieldsMaxRange,
                    )
            : _unused,
      );
    }
    return switch (type) {
      5 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      8 || 31 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSchoolMask),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      10 || 26 => _g(
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsHostileModel,
          options: SmartScriptConstants.losHostilityOptions,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      11 => _g(
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRebirthConditions,
          options: SmartScriptConstants.respawnConditionOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsMapId,
          reference: SmartParameterReference.map,
        ),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRegionalId,
          reference: SmartParameterReference.area,
        ),
      ),
      13 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
      ),
      14 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsLifeGap),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      15 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      16 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsOnlyInBattle,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      17 || 35 || 82 || 107 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      19 || 20 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsQuestId,
          reference: SmartParameterReference.quest,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      22 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsTextEmoticonsId,
          reference: SmartParameterReference.textEmote,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      23 || 24 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsLayers),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      27 || 28 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      29 => _g(
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsTriggerOnRemove,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      34 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMoveType),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      38 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsDataId),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      39 || 40 || 55 || 56 || 57 || 58 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEscortPathId),
      ),
      108 || 109 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      42 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      44 => _g(IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsPointId)),
      45 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue6,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      46 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsAreaTriggerId),
      ),
      52 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTextGroupId),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      59 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimedEventId),
      ),
      62 => _g(
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsMenuId,
          reference: SmartParameterReference.gossipMenu,
        ),
        IntegerNumberFieldSpec(FoxyFieldLabel.literal('Action ID')),
      ),
      64 => _g(
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsFilter,
          options: SmartScriptConstants.gossipHelloFilterOptions,
        ),
      ),
      66 => _g(
        IntegerFlagsFieldSpec(
          FoxyMsg.gameSmartScriptFieldsEventPhaseMask,
          flags: SmartScriptConstants.eventPhaseFlagItems,
        ),
      ),
      68 || 69 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGameEventId),
      ),
      70 => _g(IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGoStatus)),
      71 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue62,
        ),
      ),
      72 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue62,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      75 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsBiologicalGuid),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRepeatTime),
      ),
      76 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGameObjectGuid),
        IntegerReferenceFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectId,
          reference: SmartParameterReference.gameObject,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRepeatTime),
      ),
      77 => _g(
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCounterId),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCooldown),
      ),
      101 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsMinimumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsFirstTime),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      102 => _g(
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsMaximumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsFirstTime),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyMsg.gameSmartScriptFieldsRepeatForTheLongestTime,
        ),
      ),
      103 || 104 => _g(
        IntegerEnumFieldSpec(
          FoxyMsg.gameSmartScriptFieldsTypeOfUnit,
          options: SmartScriptConstants.nearUnitTypeOptions,
        ),
        IntegerNumberFieldSpec(FoxyFieldLabel.literal('Entry')),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCount),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRange),
        IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsTimer),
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
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsValue14),
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsMissingHalo,
        reference: SmartParameterReference.spell,
      ),
    ),
    9 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    10 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsBiologicalGuid),
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    11 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    12 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsStoredTargetId),
    ),
    13 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
    ),
    14 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsGameObjectGuid),
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
    ),
    15 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
    ),
    16 => _g(
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsIncludePets,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    17 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxCount),
    ),
    18 ||
    21 => _g(IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance)),
    19 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsDeathTarget,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    20 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsGeneratedOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    23 => _g(
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsControlOwner,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    24 => _g(IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance)),
    25 || 26 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    28 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsRequestView,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumDistance),
    ),
    29 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsSeatingNumber),
    ),
    201 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsSpellId,
        reference: SmartParameterReference.spell,
      ),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsReverse,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMinimumDistance),
    ),
    202 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsRange),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsCount),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsItSBasedOnItself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    203 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaximumRange),
      IntegerFlagsFieldSpec(
        FoxyMsg.gameSmartScriptFieldsDutyMask,
        flags: SmartScriptConstants.targetRoleFlagItems,
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsNumberOfResults),
    ),
    204 => _g(
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    205 => _g(
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsStoreIndex),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsObjectType,
        options: SmartScriptConstants.instanceStorageTypeOptions,
      ),
    ),
    206 => _g(
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsFormTheTarget,
        options: SmartScriptConstants.formationTargetTypeOptions,
      ),
      IntegerReferenceFieldSpec(
        FoxyMsg.gameSmartScriptFieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsExcludeYourself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    207 => _g(
      IntegerEnumFieldSpec(
        FoxyMsg.gameSmartScriptFieldsEntityType,
        options: const {
          1: FoxyMsg.gameSmartScriptOptionsCreature,
          2: FoxyMsg.gameSmartScriptOptionsConditionObjectTypeMaskFlagsValue32,
        },
      ),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsEntryId),
      IntegerNumberFieldSpec(FoxyMsg.gameSmartScriptFieldsMaxDistance),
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
