import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue512,
    ),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {
    -1: FoxyMsg.gameAchievementOptionsAchievementFactionOptionsMinus1,
    0: FoxyMsg.gameAchievementOptionsAchievementFactionOptionsValue0,
    1: FoxyMsg.gameAchievementOptionsAchievementFactionOptionsValue1,
  };

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypeOptions = {
    0: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue0,
    1: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue1,
    2: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue2,
    5: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
    6: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
    7: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
    9: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
  };

  /// Named AchievementCriteriaTypes in AzerothCore DBCEnums.h (excluding TOTAL).
  static const achievementCriteriaTypeOptions = {
    0: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
    1: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue1,
    5: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue5,
    7: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue7,
    8: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue8,
    9: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue9,
    10: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue10,
    11: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue11,
    13: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue13,
    14: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue14,
    15: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue15,
    16: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue16,
    17: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue17,
    18: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue18,
    19: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue19,
    20: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue20,
    23: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue23,
    24: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue24,
    26: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue26,
    27: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue27,
    28: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
    29: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
    30: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue30,
    31: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue31,
    32: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue32,
    33: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue33,
    34: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue34,
    35: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue35,
    36: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue36,
    37: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue37,
    38: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue38,
    39: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue39,
    40: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue40,
    41: FoxyMsg.gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
    42: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue42,
    43: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue43,
    44: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue44,
    45: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue45,
    46: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue46,
    47: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue47,
    48: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue48,
    49: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue49,
    50: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue50,
    51: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue51,
    52: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue52,
    53: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue53,
    54: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue54,
    55: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue55,
    56: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue56,
    57: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue57,
    59: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue59,
    60: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue60,
    61: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue61,
    62: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue62,
    63: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue63,
    65: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue65,
    66: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue66,
    67: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue67,
    68: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue68,
    69: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue69,
    70: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue70,
    72: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue72,
    74: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue74,
    75: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue75,
    76: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue76,
    77: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue77,
    78: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue78,
    80: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue80,
    82: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue82,
    83: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue83,
    84: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue84,
    85: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue85,
    86: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue86,
    87: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue87,
    88: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue88,
    89: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue89,
    90: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue90,
    91: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue91,
    93: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue93,
    94: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue94,
    95: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue95,
    96: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue96,
    97: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue97,
    98: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue98,
    99: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue99,
    100: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue100,
    101: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue101,
    102: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue102,
    103: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue103,
    104: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue104,
    105: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue105,
    106: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue106,
    107: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue107,
    108: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue108,
    109: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue109,
    110: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue110,
    112: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue112,
    113: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue113,
    114: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue114,
    115: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue115,
    117: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue117,
    119: FoxyMsg.gameAchievementOptionsAchievementCriteriaTypeOptionsValue119,
  };

  /// Additional unnamed types in the 3.3.5.12340 client must round-trip.
  static final achievementCriteriaStoredTypes = Set<int>.unmodifiable({
    ...achievementCriteriaTypeOptions.keys,
    118,
    120,
    121,
    122,
    123,
  });

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags.
  static const achievementCriteriaKnownFlagMask = 0x0000003f;

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags options.
  static const achievementCriteriaFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameAchievementOptionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameAchievementOptionsAchievementCriteriaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameAchievementOptionsAchievementCriteriaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameAchievementOptionsAchievementCriteriaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameAchievementOptionsAchievementCriteriaFlagOptionsValue32,
    ),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditionOptions = {
    0: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue0,
    1: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue1,
    2: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue2,
    3: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue3,
    4: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue4,
    9: FoxyMsg.gameAchievementOptionsAchievementCriteriaConditionOptionsValue9,
    10: FoxyMsg
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue10,
    13: FoxyMsg
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue13,
  };
}
