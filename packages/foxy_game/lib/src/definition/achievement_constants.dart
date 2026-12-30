import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue512,
    ),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {
    -1: FoxyConstMessages.gameAchievementOptionsAchievementFactionOptionsMinus1,
    0: FoxyConstMessages.gameAchievementOptionsAchievementFactionOptionsValue0,
    1: FoxyConstMessages.gameAchievementOptionsAchievementFactionOptionsValue1,
  };

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypeOptions = {
    0: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue0,
    1: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue1,
    2: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue2,
    5: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
    6: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
    7: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
    9: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
  };

  /// Named AchievementCriteriaTypes in AzerothCore DBCEnums.h (excluding TOTAL).
  static const achievementCriteriaTypeOptions = {
    0: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue7,
    1: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue1,
    5: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue5,
    7: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue7,
    8: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue8,
    9: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue9,
    10: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue10,
    11: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue11,
    13: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue13,
    14: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue14,
    15: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue15,
    16: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue16,
    17: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue17,
    18: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue18,
    19: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue19,
    20: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue20,
    23: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue23,
    24: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue24,
    26: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue26,
    27: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue27,
    28: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue6,
    29: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue5,
    30: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue30,
    31: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue31,
    32: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue32,
    33: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue33,
    34: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue34,
    35: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue35,
    36: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue36,
    37: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue37,
    38: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue38,
    39: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue39,
    40: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue40,
    41: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTimedTypeOptionsValue9,
    42: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue42,
    43: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue43,
    44: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue44,
    45: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue45,
    46: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue46,
    47: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue47,
    48: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue48,
    49: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue49,
    50: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue50,
    51: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue51,
    52: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue52,
    53: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue53,
    54: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue54,
    55: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue55,
    56: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue56,
    57: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue57,
    59: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue59,
    60: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue60,
    61: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue61,
    62: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue62,
    63: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue63,
    65: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue65,
    66: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue66,
    67: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue67,
    68: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue68,
    69: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue69,
    70: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue70,
    72: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue72,
    74: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue74,
    75: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue75,
    76: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue76,
    77: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue77,
    78: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue78,
    80: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue80,
    82: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue82,
    83: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue83,
    84: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue84,
    85: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue85,
    86: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue86,
    87: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue87,
    88: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue88,
    89: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue89,
    90: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue90,
    91: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue91,
    93: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue93,
    94: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue94,
    95: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue95,
    96: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue96,
    97: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue97,
    98: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue98,
    99: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue99,
    100: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue100,
    101: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue101,
    102: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue102,
    103: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue103,
    104: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue104,
    105: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue105,
    106: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue106,
    107: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue107,
    108: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue108,
    109: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue109,
    110: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue110,
    112: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue112,
    113: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue113,
    114: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue114,
    115: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue115,
    117: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue117,
    119: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaTypeOptionsValue119,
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
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameAchievementOptionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages
          .gameAchievementOptionsAchievementCriteriaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages
          .gameAchievementOptionsAchievementCriteriaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages
          .gameAchievementOptionsAchievementCriteriaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages
          .gameAchievementOptionsAchievementCriteriaFlagOptionsValue32,
    ),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditionOptions = {
    0: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue0,
    1: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue1,
    2: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue2,
    3: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue3,
    4: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue4,
    9: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue9,
    10: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue10,
    13: FoxyConstMessages
        .gameAchievementOptionsAchievementCriteriaConditionOptionsValue13,
  };
}
