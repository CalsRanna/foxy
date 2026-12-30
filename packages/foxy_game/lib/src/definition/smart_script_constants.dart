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
    FoxyGameSmartScriptMessages.fieldsUnused,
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
    0: FoxyGameSmartScriptMessages.optionsTargetTypesValue0,
    1: FoxyGameSmartScriptMessages.optionsTargetTypesValue1,
    2: FoxyGameSmartScriptMessages.optionsTargetTypesValue2,
    3: FoxyGameSmartScriptMessages.optionsTargetTypesValue3,
    4: FoxyGameSmartScriptMessages.optionsTargetTypesValue4,
    5: FoxyGameSmartScriptMessages.optionsTargetTypesValue5,
    6: FoxyGameSmartScriptMessages.optionsTargetTypesValue6,
    7: FoxyGameSmartScriptMessages.optionsTargetTypesValue7,
    8: FoxyGameSmartScriptMessages.optionsTargetTypesValue8,
    9: FoxyGameSmartScriptMessages.optionsTargetTypesValue9,
    10: FoxyGameSmartScriptMessages.optionsTargetTypesValue10,
    11: FoxyGameSmartScriptMessages.optionsTargetTypesValue11,
    12: FoxyGameSmartScriptMessages.optionsTargetTypesValue12,
    13: FoxyGameSmartScriptMessages.optionsTargetTypesValue13,
    14: FoxyGameSmartScriptMessages.optionsTargetTypesValue14,
    15: FoxyGameSmartScriptMessages.optionsTargetTypesValue15,
    16: FoxyGameSmartScriptMessages.optionsTargetTypesValue16,
    17: FoxyGameSmartScriptMessages.optionsTargetTypesValue17,
    18: FoxyGameSmartScriptMessages.optionsTargetTypesValue18,
    19: FoxyGameSmartScriptMessages.optionsTargetTypesValue19,
    20: FoxyGameSmartScriptMessages.optionsTargetTypesValue20,
    21: FoxyGameSmartScriptMessages.optionsTargetTypesValue21,
    22: FoxyGameSmartScriptMessages.optionsTargetTypesValue22,
    23: FoxyGameSmartScriptMessages.optionsTargetTypesValue23,
    24: FoxyGameSmartScriptMessages.optionsTargetTypesValue24,
    25: FoxyGameSmartScriptMessages.optionsTargetTypesValue25,
    26: FoxyGameSmartScriptMessages.optionsTargetTypesValue26,
    28: FoxyGameSmartScriptMessages.optionsTargetTypesValue28,
    29: FoxyGameSmartScriptMessages.optionsTargetTypesValue29,
    201: FoxyGameSmartScriptMessages.optionsTargetTypesValue201,
    202: FoxyGameSmartScriptMessages.optionsTargetTypesValue202,
    203: FoxyGameSmartScriptMessages.optionsTargetTypesValue203,
    204: FoxyGameSmartScriptMessages.optionsTargetTypesValue204,
    205: FoxyGameSmartScriptMessages.optionsTargetTypesValue205,
    206: FoxyGameSmartScriptMessages.optionsTargetTypesValue206,
    207: FoxyGameSmartScriptMessages.optionsTargetTypesValue207,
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
    0: FoxyGameSmartScriptMessages.optionsSourceTypesValue0,
    1: FoxyGameSmartScriptMessages.optionsSourceTypesValue1,
    2: FoxyGameSmartScriptMessages.optionsSourceTypesValue2,
    9: FoxyGameSmartScriptMessages.optionsSourceTypesValue9,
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
    0: FoxyGameSmartScriptMessages.optionsConditionBooleanOptionsValue0,
    1: FoxyGameSmartScriptMessages.optionsConditionBooleanOptionsValue1,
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
    0: FoxyGameSmartScriptMessages.optionsGossipHelloFilterOptionsValue0,
    1: FoxyGameSmartScriptMessages.optionsGossipHelloFilterOptionsValue1,
    2: FoxyGameSmartScriptMessages.optionsGossipHelloFilterOptionsValue2,
  };
  static const formationTargetTypeOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('MEMBERS'),
    1: FoxyMessage.literal('LEADER'),
    2: FoxyMessage.literal('ALL'),
  };
  static const eventTypes = <int, FoxyMessage>{
    0: FoxyGameSmartScriptMessages.optionsEventTypesValue0,
    1: FoxyGameSmartScriptMessages.optionsEventTypesValue1,
    2: FoxyGameSmartScriptMessages.optionsEventTypesValue2,
    3: FoxyGameSmartScriptMessages.optionsEventTypesValue3,
    4: FoxyGameSmartScriptMessages.optionsEventTypesValue4,
    5: FoxyGameSmartScriptMessages.optionsEventTypesValue5,
    6: FoxyGameSmartScriptMessages.optionsEventTypesValue6,
    7: FoxyGameSmartScriptMessages.optionsEventTypesValue7,
    8: FoxyGameSmartScriptMessages.optionsEventTypesValue8,
    9: FoxyGameSmartScriptMessages.optionsEventTypesValue9,
    10: FoxyGameSmartScriptMessages.optionsEventTypesValue10,
    11: FoxyGameSmartScriptMessages.optionsEventTypesValue11,
    12: FoxyGameSmartScriptMessages.optionsEventTypesValue12,
    13: FoxyGameSmartScriptMessages.optionsEventTypesValue13,
    14: FoxyGameSmartScriptMessages.optionsEventTypesValue14,
    15: FoxyGameSmartScriptMessages.optionsEventTypesValue15,
    16: FoxyGameSmartScriptMessages.optionsEventTypesValue16,
    17: FoxyGameSmartScriptMessages.optionsEventTypesValue17,
    18: FoxyGameSmartScriptMessages.optionsEventTypesValue18,
    19: FoxyGameSmartScriptMessages.optionsEventTypesValue19,
    20: FoxyGameSmartScriptMessages.optionsEventTypesValue20,
    21: FoxyGameSmartScriptMessages.optionsEventTypesValue21,
    22: FoxyGameSmartScriptMessages.optionsEventTypesValue22,
    23: FoxyGameSmartScriptMessages.optionsEventTypesValue23,
    24: FoxyGameSmartScriptMessages.optionsEventTypesValue24,
    25: FoxyGameSmartScriptMessages.optionsEventTypesValue25,
    26: FoxyGameSmartScriptMessages.optionsEventTypesValue26,
    27: FoxyGameSmartScriptMessages.optionsEventTypesValue27,
    28: FoxyGameSmartScriptMessages.optionsEventTypesValue28,
    29: FoxyGameSmartScriptMessages.optionsEventTypesValue29,
    30: FoxyGameSmartScriptMessages.optionsEventTypesValue30,
    31: FoxyGameSmartScriptMessages.optionsEventTypesValue31,
    32: FoxyGameSmartScriptMessages.optionsEventTypesValue32,
    33: FoxyGameSmartScriptMessages.optionsEventTypesValue33,
    34: FoxyGameSmartScriptMessages.optionsEventTypesValue34,
    35: FoxyGameSmartScriptMessages.optionsEventTypesValue35,
    36: FoxyGameSmartScriptMessages.optionsEventTypesValue36,
    37: FoxyGameSmartScriptMessages.optionsEventTypesValue37,
    38: FoxyGameSmartScriptMessages.optionsEventTypesValue38,
    39: FoxyGameSmartScriptMessages.optionsEventTypesValue39,
    40: FoxyGameSmartScriptMessages.optionsEventTypesValue40,
    41: FoxyGameSmartScriptMessages.optionsEventTypesValue41,
    42: FoxyGameSmartScriptMessages.optionsEventTypesValue42,
    43: FoxyGameSmartScriptMessages.optionsEventTypesValue43,
    44: FoxyGameSmartScriptMessages.optionsEventTypesValue44,
    45: FoxyGameSmartScriptMessages.optionsEventTypesValue45,
    46: FoxyGameSmartScriptMessages.optionsEventTypesValue46,
    47: FoxyGameSmartScriptMessages.optionsEventTypesValue47,
    48: FoxyGameSmartScriptMessages.optionsEventTypesValue48,
    49: FoxyGameSmartScriptMessages.optionsEventTypesValue49,
    50: FoxyGameSmartScriptMessages.optionsEventTypesValue50,
    51: FoxyGameSmartScriptMessages.optionsEventTypesValue51,
    52: FoxyGameSmartScriptMessages.optionsEventTypesValue52,
    53: FoxyGameSmartScriptMessages.optionsEventTypesValue53,
    54: FoxyGameSmartScriptMessages.optionsEventTypesValue54,
    55: FoxyGameSmartScriptMessages.optionsEventTypesValue55,
    56: FoxyGameSmartScriptMessages.optionsEventTypesValue56,
    57: FoxyGameSmartScriptMessages.optionsEventTypesValue57,
    58: FoxyGameSmartScriptMessages.optionsEventTypesValue58,
    59: FoxyGameSmartScriptMessages.optionsEventTypesValue59,
    60: FoxyGameSmartScriptMessages.optionsEventTypesValue60,
    61: FoxyGameSmartScriptMessages.optionsEventTypesValue61,
    62: FoxyGameSmartScriptMessages.optionsEventTypesValue62,
    63: FoxyGameSmartScriptMessages.optionsEventTypesValue63,
    64: FoxyGameSmartScriptMessages.optionsEventTypesValue64,
    65: FoxyGameSmartScriptMessages.optionsEventTypesValue65,
    66: FoxyGameSmartScriptMessages.optionsEventTypesValue66,
    67: FoxyGameSmartScriptMessages.optionsEventTypesValue67,
    68: FoxyGameSmartScriptMessages.optionsEventTypesValue68,
    69: FoxyGameSmartScriptMessages.optionsEventTypesValue69,
    70: FoxyGameSmartScriptMessages.optionsEventTypesValue70,
    71: FoxyGameSmartScriptMessages.optionsEventTypesValue71,
    72: FoxyGameSmartScriptMessages.optionsEventTypesValue72,
    73: FoxyGameSmartScriptMessages.optionsEventTypesValue73,
    74: FoxyGameSmartScriptMessages.optionsEventTypesValue74,
    75: FoxyGameSmartScriptMessages.optionsEventTypesValue75,
    76: FoxyGameSmartScriptMessages.optionsEventTypesValue76,
    77: FoxyGameSmartScriptMessages.optionsEventTypesValue77,
    82: FoxyGameSmartScriptMessages.optionsEventTypesValue82,
    101: FoxyGameSmartScriptMessages.optionsEventTypesValue101,
    102: FoxyGameSmartScriptMessages.optionsEventTypesValue102,
    103: FoxyGameSmartScriptMessages.optionsEventTypesValue103,
    104: FoxyGameSmartScriptMessages.optionsEventTypesValue104,
    105: FoxyGameSmartScriptMessages.optionsEventTypesValue105,
    106: FoxyGameSmartScriptMessages.optionsEventTypesValue106,
    107: FoxyGameSmartScriptMessages.optionsEventTypesValue107,
    108: FoxyGameSmartScriptMessages.optionsEventTypesValue108,
    109: FoxyGameSmartScriptMessages.optionsEventTypesValue109,
    110: FoxyGameSmartScriptMessages.optionsEventTypesValue110,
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
    1: FoxyGameSmartScriptMessages.optionsActionTypesValue1,
    2: FoxyGameSmartScriptMessages.optionsActionTypesValue2,
    3: FoxyGameSmartScriptMessages.optionsActionTypesValue3,
    4: FoxyGameSmartScriptMessages.optionsActionTypesValue4,
    5: FoxyGameSmartScriptMessages.optionsActionTypesValue5,
    6: FoxyGameSmartScriptMessages.optionsActionTypesValue6,
    7: FoxyGameSmartScriptMessages.optionsActionTypesValue7,
    8: FoxyGameSmartScriptMessages.optionsActionTypesValue8,
    9: FoxyGameSmartScriptMessages.optionsActionTypesValue9,
    10: FoxyGameSmartScriptMessages.optionsActionTypesValue10,
    11: FoxyGameSmartScriptMessages.optionsActionTypesValue11,
    12: FoxyGameSmartScriptMessages.optionsActionTypesValue12,
    13: FoxyGameSmartScriptMessages.optionsActionTypesValue13,
    14: FoxyGameSmartScriptMessages.optionsActionTypesValue14,
    15: FoxyGameSmartScriptMessages.optionsActionTypesValue15,
    17: FoxyGameSmartScriptMessages.optionsActionTypesValue17,
    18: FoxyGameSmartScriptMessages.optionsActionTypesValue18,
    19: FoxyGameSmartScriptMessages.optionsActionTypesValue19,
    20: FoxyGameSmartScriptMessages.optionsActionTypesValue20,
    21: FoxyGameSmartScriptMessages.optionsActionTypesValue21,
    22: FoxyGameSmartScriptMessages.optionsActionTypesValue22,
    23: FoxyGameSmartScriptMessages.optionsActionTypesValue23,
    24: FoxyGameSmartScriptMessages.optionsEventTypesValue7,
    25: FoxyGameSmartScriptMessages.optionsActionTypesValue25,
    26: FoxyGameSmartScriptMessages.optionsActionTypesValue26,
    27: FoxyGameSmartScriptMessages.optionsActionTypesValue27,
    28: FoxyGameSmartScriptMessages.optionsActionTypesValue28,
    29: FoxyGameSmartScriptMessages.optionsActionTypesValue29,
    30: FoxyGameSmartScriptMessages.optionsActionTypesValue30,
    31: FoxyGameSmartScriptMessages.optionsActionTypesValue31,
    32: FoxyGameSmartScriptMessages.optionsActionTypesValue32,
    33: FoxyGameSmartScriptMessages.optionsActionTypesValue33,
    34: FoxyGameSmartScriptMessages.optionsActionTypesValue34,
    35: FoxyGameSmartScriptMessages.optionsActionTypesValue35,
    36: FoxyGameSmartScriptMessages.optionsActionTypesValue36,
    37: FoxyGameSmartScriptMessages.optionsActionTypesValue37,
    38: FoxyGameSmartScriptMessages.optionsActionTypesValue38,
    39: FoxyGameSmartScriptMessages.optionsActionTypesValue39,
    40: FoxyGameSmartScriptMessages.optionsActionTypesValue40,
    41: FoxyGameSmartScriptMessages.optionsActionTypesValue41,
    42: FoxyGameSmartScriptMessages.optionsActionTypesValue42,
    43: FoxyGameSmartScriptMessages.optionsActionTypesValue43,
    44: FoxyGameSmartScriptMessages.optionsActionTypesValue44,
    45: FoxyGameSmartScriptMessages.optionsActionTypesValue45,
    46: FoxyGameSmartScriptMessages.optionsActionTypesValue46,
    47: FoxyGameSmartScriptMessages.optionsActionTypesValue47,
    48: FoxyGameSmartScriptMessages.optionsActionTypesValue48,
    49: FoxyGameSmartScriptMessages.optionsActionTypesValue49,
    50: FoxyGameSmartScriptMessages.optionsActionTypesValue50,
    51: FoxyGameSmartScriptMessages.optionsActionTypesValue51,
    52: FoxyGameSmartScriptMessages.optionsActionTypesValue52,
    53: FoxyGameSmartScriptMessages.optionsActionTypesValue53,
    54: FoxyGameSmartScriptMessages.optionsActionTypesValue54,
    55: FoxyGameSmartScriptMessages.optionsActionTypesValue55,
    56: FoxyGameSmartScriptMessages.optionsActionTypesValue56,
    57: FoxyGameSmartScriptMessages.optionsActionTypesValue57,
    58: FoxyGameSmartScriptMessages.optionsActionTypesValue58,
    59: FoxyGameSmartScriptMessages.optionsActionTypesValue59,
    60: FoxyGameSmartScriptMessages.optionsActionTypesValue60,
    61: FoxyGameSmartScriptMessages.optionsActionTypesValue61,
    62: FoxyGameSmartScriptMessages.optionsActionTypesValue62,
    63: FoxyGameSmartScriptMessages.optionsActionTypesValue63,
    64: FoxyGameSmartScriptMessages.optionsActionTypesValue64,
    65: FoxyGameSmartScriptMessages.optionsActionTypesValue65,
    66: FoxyGameSmartScriptMessages.optionsActionTypesValue66,
    67: FoxyGameSmartScriptMessages.optionsActionTypesValue67,
    68: FoxyGameSmartScriptMessages.optionsActionTypesValue68,
    69: FoxyGameSmartScriptMessages.optionsActionTypesValue69,
    70: FoxyGameSmartScriptMessages.optionsActionTypesValue70,
    71: FoxyGameSmartScriptMessages.optionsActionTypesValue71,
    72: FoxyGameSmartScriptMessages.optionsActionTypesValue72,
    73: FoxyGameSmartScriptMessages.optionsActionTypesValue73,
    74: FoxyGameSmartScriptMessages.optionsActionTypesValue74,
    75: FoxyGameSmartScriptMessages.optionsActionTypesValue75,
    76: FoxyGameSmartScriptMessages.optionsActionTypesValue76,
    77: FoxyGameSmartScriptMessages.optionsActionTypesValue77,
    78: FoxyGameSmartScriptMessages.optionsActionTypesValue78,
    79: FoxyGameSmartScriptMessages.optionsActionTypesValue79,
    80: FoxyGameSmartScriptMessages.optionsActionTypesValue80,
    81: FoxyGameSmartScriptMessages.optionsActionTypesValue81,
    82: FoxyGameSmartScriptMessages.optionsActionTypesValue82,
    83: FoxyGameSmartScriptMessages.optionsActionTypesValue83,
    84: FoxyGameSmartScriptMessages.optionsActionTypesValue84,
    85: FoxyGameSmartScriptMessages.optionsActionTypesValue85,
    86: FoxyGameSmartScriptMessages.optionsActionTypesValue86,
    87: FoxyGameSmartScriptMessages.optionsActionTypesValue87,
    88: FoxyGameSmartScriptMessages.optionsActionTypesValue88,
    89: FoxyGameSmartScriptMessages.optionsActionTypesValue89,
    90: FoxyGameSmartScriptMessages.optionsActionTypesValue90,
    91: FoxyGameSmartScriptMessages.optionsActionTypesValue91,
    92: FoxyGameSmartScriptMessages.optionsActionTypesValue92,
    93: FoxyGameSmartScriptMessages.optionsActionTypesValue93,
    94: FoxyGameSmartScriptMessages.optionsActionTypesValue94,
    95: FoxyGameSmartScriptMessages.optionsActionTypesValue95,
    96: FoxyGameSmartScriptMessages.optionsActionTypesValue96,
    97: FoxyGameSmartScriptMessages.optionsActionTypesValue97,
    98: FoxyGameSmartScriptMessages.optionsActionTypesValue98,
    99: FoxyGameSmartScriptMessages.optionsActionTypesValue99,
    100: FoxyGameSmartScriptMessages.optionsActionTypesValue100,
    101: FoxyGameSmartScriptMessages.optionsActionTypesValue101,
    102: FoxyGameSmartScriptMessages.optionsActionTypesValue102,
    103: FoxyGameSmartScriptMessages.optionsActionTypesValue103,
    104: FoxyGameSmartScriptMessages.optionsActionTypesValue104,
    105: FoxyGameSmartScriptMessages.optionsActionTypesValue105,
    106: FoxyGameSmartScriptMessages.optionsActionTypesValue106,
    107: FoxyGameSmartScriptMessages.optionsActionTypesValue107,
    108: FoxyGameSmartScriptMessages.optionsActionTypesValue108,
    109: FoxyGameSmartScriptMessages.optionsActionTypesValue109,
    110: FoxyGameSmartScriptMessages.optionsActionTypesValue110,
    111: FoxyGameSmartScriptMessages.optionsActionTypesValue111,
    112: FoxyGameSmartScriptMessages.optionsActionTypesValue112,
    113: FoxyGameSmartScriptMessages.optionsActionTypesValue113,
    114: FoxyGameSmartScriptMessages.optionsActionTypesValue114,
    115: FoxyGameSmartScriptMessages.optionsActionTypesValue115,
    116: FoxyGameSmartScriptMessages.optionsActionTypesValue116,
    117: FoxyGameSmartScriptMessages.optionsActionTypesValue117,
    118: FoxyGameSmartScriptMessages.optionsActionTypesValue118,
    121: FoxyGameSmartScriptMessages.optionsActionTypesValue121,
    122: FoxyGameSmartScriptMessages.optionsActionTypesValue122,
    123: FoxyGameSmartScriptMessages.optionsActionTypesValue123,
    124: FoxyGameSmartScriptMessages.optionsActionTypesValue124,
    125: FoxyGameSmartScriptMessages.optionsActionTypesValue125,
    126: FoxyGameSmartScriptMessages.optionsActionTypesValue126,
    131: FoxyGameSmartScriptMessages.optionsActionTypesValue131,
    132: FoxyGameSmartScriptMessages.optionsActionTypesValue132,
    134: FoxyGameSmartScriptMessages.optionsActionTypesValue134,
    135: FoxyGameSmartScriptMessages.optionsActionTypesValue135,
    136: FoxyGameSmartScriptMessages.optionsActionTypesValue136,
    142: FoxyGameSmartScriptMessages.optionsActionTypesValue142,
    201: FoxyGameSmartScriptMessages.optionsActionTypesValue201,
    203: FoxyGameSmartScriptMessages.optionsActionTypesValue203,
    204: FoxyGameSmartScriptMessages.optionsActionTypesValue204,
    205: FoxyGameSmartScriptMessages.optionsActionTypesValue205,
    206: FoxyGameSmartScriptMessages.optionsActionTypesValue206,
    207: FoxyGameSmartScriptMessages.optionsActionTypesValue207,
    208: FoxyGameSmartScriptMessages.optionsActionTypesValue208,
    209: FoxyGameSmartScriptMessages.optionsActionTypesValue209,
    210: FoxyGameSmartScriptMessages.optionsActionTypesValue210,
    211: FoxyGameSmartScriptMessages.optionsActionTypesValue211,
    212: FoxyGameSmartScriptMessages.optionsActionTypesValue212,
    213: FoxyGameSmartScriptMessages.optionsActionTypesValue213,
    214: FoxyGameSmartScriptMessages.optionsActionTypesValue214,
    215: FoxyGameSmartScriptMessages.optionsActionTypesValue215,
    216: FoxyGameSmartScriptMessages.optionsActionTypesValue216,
    217: FoxyGameSmartScriptMessages.optionsActionTypesValue217,
    218: FoxyGameSmartScriptMessages.optionsActionTypesValue218,
    219: FoxyGameSmartScriptMessages.optionsActionTypesValue219,
    220: FoxyGameSmartScriptMessages.optionsActionTypesValue220,
    221: FoxyGameSmartScriptMessages.optionsActionTypesValue221,
    222: FoxyGameSmartScriptMessages.optionsActionTypesValue222,
    223: FoxyGameSmartScriptMessages.optionsActionTypesValue223,
    224: FoxyGameSmartScriptMessages.optionsActionTypesValue224,
    225: FoxyGameSmartScriptMessages.optionsActionTypesValue225,
    226: FoxyGameSmartScriptMessages.optionsActionTypesValue226,
    227: FoxyGameSmartScriptMessages.optionsActionTypesValue227,
    228: FoxyGameSmartScriptMessages.optionsActionTypesValue228,
    229: FoxyGameSmartScriptMessages.optionsActionTypesValue229,
    230: FoxyGameSmartScriptMessages.optionsActionTypesValue230,
    231: FoxyGameSmartScriptMessages.optionsActionTypesValue231,
    232: FoxyGameSmartScriptMessages.optionsActionTypesValue232,
    233: FoxyGameSmartScriptMessages.optionsActionTypesValue233,
    234: FoxyGameSmartScriptMessages.optionsActionTypesValue234,
    235: FoxyGameSmartScriptMessages.optionsActionTypesValue235,
    236: FoxyGameSmartScriptMessages.optionsActionTypesValue236,
    237: FoxyGameSmartScriptMessages.optionsActionTypesValue237,
    238: FoxyGameSmartScriptMessages.optionsActionTypesValue238,
    239: FoxyGameSmartScriptMessages.optionsActionTypesValue239,
    240: FoxyGameSmartScriptMessages.optionsActionTypesValue240,
    241: FoxyGameSmartScriptMessages.optionsActionTypesValue241,
    242: FoxyGameSmartScriptMessages.optionsActionTypesValue242,
  };
  static SmartParameterGroupConfig actionParameterConfig(
    int type, {
    int param2 = 0,
  }) {
    switch (type) {
      case 1:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTextGroupId),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsUseActionTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDelay),
        );
      case 2:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsArrayTemplateId,
            reference: SmartParameterReference.factionTemplate,
          ),
        );
      case 3:
      case 43:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsModelId,
            reference: SmartParameterReference.creatureDisplay,
          ),
        );
      case 4:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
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
            FoxyGameSmartScriptMessages.fieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
        );
      case 7:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAddDirectly,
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
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTriggerSign),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetNumberLimits,
          ),
        );
      case 12:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTemporaryCallType,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerFlagsFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCallSign,
            flags: SmartScriptConstants.summonCreatureFlagItems,
          ),
        );
      case 13:
      case 14:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsIncreasingTheRateOfHatred,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsReducingTheRateOfHatred,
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
            FoxyGameSmartScriptMessages.fieldsMarkFields,
            options: const {
              0: FoxyMessage.literal('UNIT_FIELD_FLAGS'),
              1: FoxyMessage.literal('UNIT_FIELD_FLAGS_2'),
            },
          ),
        );
      case 20:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAllowAutomaticAttack,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 21:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAllowBattleToMove,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 22:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsEventsPhase),
        );
      case 23:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAdditionPhase,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsReductionPhase,
          ),
        );
      case 25:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 28:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsLayers),
        );
      case 29:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsAngle),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsEndBiologicalId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('Credit ID')),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCreditType),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetSurvivalRequirements,
            options: const {
              0: FoxyGameSmartScriptMessages.optionsWeHaveToSurvive,
              1: FoxyGameSmartScriptMessages.optionsAllowDeath,
            },
          ),
        );
      case 30:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue1),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue2),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue3),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue4),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue5),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue6),
        );
      case 31:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMinimumStage,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMaximumStage,
          ),
        );
      case 33:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
        );
      case 34:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsField),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsData),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDataType),
        );
      case 35:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsField),
        );
      case 36:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCreatureId,
            reference: SmartParameterReference.creature,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsUpdateLevel,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 37:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDelayMilliseconds,
          ),
        );
      case 39:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPlayEmoticons,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 40:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsWeaponsStatus,
          ),
        );
      case 41:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDelay),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsForceRefreshTime,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRemoveFromWorld,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 42:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMinimumLifeValue,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPercentage),
        );
      case 44:
        return _g(IntegerNumberFieldSpec(FoxyMessage.literal('PhaseMask')));
      case 45:
      case 242:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDataFields),
          IntegerNumberFieldSpec(
            type == 242
                ? FoxyGameSmartScriptMessages.fieldsIncrement
                : FoxyGameSmartScriptMessages.fieldsDataValue,
          ),
        );
      case 46:
      case 89:
      case 114:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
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
            FoxyGameSmartScriptMessages.fieldsStatus,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 50:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGameObjectId,
            reference: SmartParameterReference.gameObject,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTargetCall),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCallType),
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
            FoxyGameSmartScriptMessages.fieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsEscortPathId,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimeOfDisappearing,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('ReactState')),
        );
      case 54:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue06,
          ),
        );
      case 55:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimeOfDisappearing,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsQuestId,
            reference: SmartParameterReference.quest,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMissionFailed,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 56:
      case 57:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsEntry,
            reference: SmartParameterReference.item,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCount),
        );
      case 58:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAiTemplateId,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters1),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters2),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters3),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters4),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters5),
        );
      case 60:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue46,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSpeed),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages
                .fieldsCreatureFlightMovementOptionsValue1,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 62:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMapId,
            reference: SmartParameterReference.map,
          ),
        );
      case 63:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCounterId),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsReset,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsExecuteSubtraction,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 64:
      case 100:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetListId,
          ),
        );
      case 66:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTurnRightNow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRandomHead,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTurnToAnAngle,
          ),
        );
      case 67:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimedEventId,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMinimumTimeForFirstTime,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsForTheFirstTime,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsChance),
        );
      case 68:
        return _g(IntegerNumberFieldSpec(FoxyMessage.literal('Movie ID')));
      case 69:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTransportCoordinates,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsControlledMovement,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDistanceOfExposure,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCombatDistance,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 70:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsObjectRefreshTime,
          ),
        );
      case 71:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsEquipmentId),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSlotMask),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMainHandy),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsItemInventoryTypeOptionsValue23,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRemoteObjects,
          ),
        );
      case 73:
      case 74:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimedEventId,
          ),
        );
      case 75:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
        );
      case 79:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsAngle),
        );
      case 80:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTimeListId),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTimingType),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAllowOverwrite,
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
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTextGroupId),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
        );
      case 86:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTypeOfTargetApplied,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue12),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue22),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue32),
        );
      case 87:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue13),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue23),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue33),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue42),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue52),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue62),
        );
      case 88:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMinimumActionId,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMaximumActionId,
          ),
        );
      case 90:
      case 91:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsByteValues),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsFieldType),
        );
      case 92:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsIncludeLateArts,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsItIncludesInstantaneousMagic,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 93:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCustomAnimationId,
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
            FoxyGameSmartScriptMessages.fieldsHorizontalSpeed,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsVerticalSpeed,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsJumpingOnYourOwn,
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
            FoxyGameSmartScriptMessages.fieldsGenerateLocation,
          ),
        );
      case 104:
      case 105:
      case 106:
        return _g(
          IntegerFlagsFieldSpec(
            FoxyGameSmartScriptMessages.fieldsObjectMark,
            flags: GameObjectConstants.gameObjectFlagItems,
          ),
        );
      case 107:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsBiogroupId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAttackTrigger,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAttackTheOwner,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 108:
      case 109:
      case 110:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTypeOfResources,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsValueOfResources,
          ),
        );
      case 111:
      case 112:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsGameEventId),
        );
      case 113:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsUnitFlag2OptionsValue64,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPathSource),
        );
      case 115:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId1),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId2),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId3),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId4),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
          ),
        );
      case 116:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTheBodySDelayed,
          ),
        );
      case 121:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsViewDistance,
          ),
        );
      case 122:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTimeOfEscape,
          ),
        );
      case 123:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsIncreasingHate,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsReducingHatred,
          ),
        );
      case 124:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsEquipmentId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsForceLoad,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 125:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMinimumTimingId,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMaximumTimedId,
          ),
        );
      case 131:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsIgnoreRefresh,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsForce,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 132:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('SpawnGroup ID')),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsWhenTheLivelihoodIsRemoved,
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
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMoveType),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpeedIntegerPart,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpeedDecimalPart,
          ),
        );
      case 142:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPercentageOfLife,
          ),
        );
      case 201:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDisableMandatoryEndpoint,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 204:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOrganisation,
          ),
        );
      case 205:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCombatDistance,
          ),
        );
      case 208:
      case 209:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTypeOfImmunization,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsIdImmunization,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue),
        );
      case 212:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsStopMoving,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMoveExpire,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 216:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMusicType),
        );
      case 217:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId1),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId2),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId3),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSoundId4),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOnlyMyself,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMusicType),
        );
      case 218:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSpellId,
            reference: SmartParameterReference.spell,
          ),
          IntegerFlagsFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMarksOfLaw,
            flags: SmartScriptConstants.smartCastFlagItems,
          ),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 0')),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 1')),
          IntegerNumberFieldSpec(FoxyMessage.literal('BasePoint 2')),
        );
      case 219:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsRingSpacing),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCallSpacing),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConicalLength,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsConeAngle),
        );
      case 220:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSystemTextId,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsSaySomething,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 221:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSpiralA),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsHelixKing),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMaximumRange,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPhiIncrement,
          ),
        );
      case 223:
        return _g(
          IntegerNumberFieldSpec(FoxyMessage.literal('Action ID')),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsNegative,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCopyTarget,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 225:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsUseTriggerId,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsLabelIndex),
        );
      case 226:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsStatus,
            options: const {
              0: FoxyGameSmartScriptMessages.optionsDisableRebirth,
              1: FoxyGameSmartScriptMessages.optionsRebornImmediately,
              2: FoxyGameSmartScriptMessages.optionsEnableRebirth,
            },
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGenerateMinimumTime,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGenerateAsLongAsPossible,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRefreshDelay,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTheBodySDelayed,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDonTDisappear,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 227:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsZoomValue),
        );
      case 228:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsCallTheLivingId,
            reference: SmartParameterReference.creature,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDuration),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsNumberOfRepeats,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsStartAngle),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsStepAngle),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
          ),
        );
      case 229:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsMagicVisualId,
          ),
        );
      case 230:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsFollow,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsFollowType),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
          ),
        );
      case 231:
        return _g(
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsHeadingMode),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetType,
            options: SmartScriptConstants.targetTypes,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetParameters1,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetParameters2,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetParameters3,
          ),
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsTargetParameters4,
          ),
        );
      case 232:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPathId,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPathSource),
        );
      case 233:
        return _g(
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPathId1,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerReferenceFieldSpec(
            FoxyGameSmartScriptMessages.fieldsPathId2,
            reference: SmartParameterReference.waypointPath,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsRepeat,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 235:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue06,
          ),
        );
      case 236:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsOverwriteTimer,
          ),
        );
      case 237:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsScriptEventId,
          ),
          IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsParameters),
        );
      case 238:
        return _g(
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDisableReputationalRewards,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
          IntegerEnumFieldSpec(
            FoxyGameSmartScriptMessages.fieldsDisableDropReward,
            options: SmartScriptConstants.smartBooleanOptions,
          ),
        );
      case 239:
        return _g(
          IntegerNumberFieldSpec(
            FoxyGameSmartScriptMessages.fieldsAnimationLevel,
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
            FoxyGameSmartScriptMessages.fieldsGameObjectGroupId,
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
              ? FoxyGameSmartScriptMessages.fieldsMinimumPercentage
              : FoxyGameSmartScriptMessages.fieldsMinimum,
        ),
        IntegerNumberFieldSpec(
          percent
              ? FoxyGameSmartScriptMessages.fieldsMaximumPercentage
              : FoxyGameSmartScriptMessages.fieldsMax,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
        hasParam5
            ? IntegerNumberFieldSpec(
                type == 32
                    ? FoxyGameSmartScriptMessages.fieldsLifePercentageThreshold
                    : type == 74
                    ? FoxyGameSmartScriptMessages.fieldsPercentageOfLife
                    : type == 110
                    ? FoxyGameSmartScriptMessages
                          .fieldsConditionTypeOptionsValue35
                    : FoxyGameSmartScriptMessages.fieldsMinimumRangeValue,
              )
            : _unused,
        hasParam6
            ? type == 110
                  ? IntegerEnumFieldSpec(
                      FoxyGameSmartScriptMessages.fieldsReverse,
                      options: SmartScriptConstants.smartBooleanOptions,
                    )
                  : IntegerNumberFieldSpec(
                      type == 74
                          ? FoxyGameSmartScriptMessages
                                .fieldsGameObjectDataSchemasValue111
                          : FoxyGameSmartScriptMessages.fieldsMaxRange,
                    )
            : _unused,
      );
    }
    return switch (type) {
      5 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      8 || 31 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSchoolMask),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      10 || 26 => _g(
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsHostileModel,
          options: SmartScriptConstants.losHostilityOptions,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsPlayersOnly,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      11 => _g(
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRebirthConditions,
          options: SmartScriptConstants.respawnConditionOptions,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsMapId,
          reference: SmartParameterReference.map,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRegionalId,
          reference: SmartParameterReference.area,
        ),
      ),
      13 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
      ),
      14 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsLifeGap),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
      ),
      15 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
      ),
      16 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsOnlyInBattle,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      17 || 35 || 82 || 107 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      19 || 20 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsQuestId,
          reference: SmartParameterReference.quest,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      22 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsTextEmoticonsId,
          reference: SmartParameterReference.textEmote,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      23 || 24 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsSpellId,
          reference: SmartParameterReference.spell,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsLayers),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
      ),
      27 || 28 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      29 => _g(
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsTriggerOnRemove,
          options: SmartScriptConstants.smartBooleanOptions,
        ),
      ),
      34 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMoveType),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      38 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsDataId),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      39 || 40 || 55 || 56 || 57 || 58 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsEscortPathId),
      ),
      108 || 109 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsPathId,
          reference: SmartParameterReference.waypointPath,
        ),
      ),
      42 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      44 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsPointId),
      ),
      45 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue6,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      46 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsAreaTriggerId),
      ),
      52 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTextGroupId),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
      ),
      59 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTimedEventId),
      ),
      62 => _g(
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsMenuId,
          reference: SmartParameterReference.gossipMenu,
        ),
        IntegerNumberFieldSpec(FoxyMessage.literal('Action ID')),
      ),
      64 => _g(
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsFilter,
          options: SmartScriptConstants.gossipHelloFilterOptions,
        ),
      ),
      66 => _g(
        IntegerFlagsFieldSpec(
          FoxyGameSmartScriptMessages.fieldsEventPhaseMask,
          flags: SmartScriptConstants.eventPhaseFlagItems,
        ),
      ),
      68 || 69 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsGameEventId),
      ),
      70 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsGoStatus),
      ),
      71 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue62,
        ),
      ),
      72 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue62,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      75 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsBiologicalGuid,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsCreatureId,
          reference: SmartParameterReference.creature,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsRepeatTime),
      ),
      76 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectGuid,
        ),
        IntegerReferenceFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectId,
          reference: SmartParameterReference.gameObject,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsConditionTypeOptionsValue35,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsRepeatTime),
      ),
      77 => _g(
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCounterId),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinCooldown),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCooldown),
      ),
      101 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsMinimumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsFirstTime),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
      ),
      102 => _g(
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsMaximumNumberOfPlayers,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsGameObjectDataSchemasValue111,
        ),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsFirstTime),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatTheShortestTime,
        ),
        IntegerNumberFieldSpec(
          FoxyGameSmartScriptMessages.fieldsRepeatForTheLongestTime,
        ),
      ),
      103 || 104 => _g(
        IntegerEnumFieldSpec(
          FoxyGameSmartScriptMessages.fieldsTypeOfUnit,
          options: SmartScriptConstants.nearUnitTypeOptions,
        ),
        IntegerNumberFieldSpec(FoxyMessage.literal('Entry')),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCount),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsRange),
        IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsTimer),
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
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsValue14),
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsMissingHalo,
        reference: SmartParameterReference.spell,
      ),
    ),
    9 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    10 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsBiologicalGuid),
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    11 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsSurvivingState,
        options: SmartScriptConstants.livingStateOptions,
      ),
    ),
    12 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsStoredTargetId),
    ),
    13 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
    ),
    14 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsGameObjectGuid),
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
    ),
    15 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
    ),
    16 => _g(
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsIncludePets,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    17 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinimumDistance),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxCount),
    ),
    18 || 21 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
    ),
    19 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsDeathTarget,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    20 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsGameObjectId,
        reference: SmartParameterReference.gameObject,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsGeneratedOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    23 => _g(
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsControlOwner,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    24 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
    ),
    25 || 26 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    28 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsPlayersOnly,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsRequestView,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinimumDistance),
    ),
    29 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsSeatingNumber),
    ),
    201 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsSpellId,
        reference: SmartParameterReference.spell,
      ),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsReverse,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMinimumDistance),
    ),
    202 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsRange),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsCount),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsItSBasedOnItself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    203 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaximumRange),
      IntegerFlagsFieldSpec(
        FoxyGameSmartScriptMessages.fieldsDutyMask,
        flags: SmartScriptConstants.targetRoleFlagItems,
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsNumberOfResults),
    ),
    204 => _g(
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
    ),
    205 => _g(
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsStoreIndex),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsObjectType,
        options: SmartScriptConstants.instanceStorageTypeOptions,
      ),
    ),
    206 => _g(
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsFormTheTarget,
        options: SmartScriptConstants.formationTargetTypeOptions,
      ),
      IntegerReferenceFieldSpec(
        FoxyGameSmartScriptMessages.fieldsCreatureId,
        reference: SmartParameterReference.creature,
      ),
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsExcludeYourself,
        options: SmartScriptConstants.smartBooleanOptions,
      ),
    ),
    207 => _g(
      IntegerEnumFieldSpec(
        FoxyGameSmartScriptMessages.fieldsEntityType,
        options: const {
          1: FoxyGameSmartScriptMessages.optionsCreature,
          2: FoxyGameSmartScriptMessages
              .optionsConditionObjectTypeMaskFlagsValue32,
        },
      ),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsEntryId),
      IntegerNumberFieldSpec(FoxyGameSmartScriptMessages.fieldsMaxDistance),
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
