import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue512,
    ),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {
    -1: FoxyGameAchievementMessages.optionsAchievementFactionOptionsMinus1,
    0: FoxyGameAchievementMessages.optionsAchievementFactionOptionsValue0,
    1: FoxyGameAchievementMessages.optionsAchievementFactionOptionsValue1,
  };

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypeOptions = {
    0: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue0,
    1: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue1,
    2: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue2,
    5: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue5,
    6: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue6,
    7: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue7,
    9: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue9,
  };

  /// Named AchievementCriteriaTypes in AzerothCore DBCEnums.h (excluding TOTAL).
  static const achievementCriteriaTypeOptions = {
    0: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue7,
    1: FoxyGameAchievementMessages.optionsAchievementCriteriaTypeOptionsValue1,
    5: FoxyGameAchievementMessages.optionsAchievementCriteriaTypeOptionsValue5,
    7: FoxyGameAchievementMessages.optionsAchievementCriteriaTypeOptionsValue7,
    8: FoxyGameAchievementMessages.optionsAchievementCriteriaTypeOptionsValue8,
    9: FoxyGameAchievementMessages.optionsAchievementCriteriaTypeOptionsValue9,
    10: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue10,
    11: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue11,
    13: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue13,
    14: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue14,
    15: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue15,
    16: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue16,
    17: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue17,
    18: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue18,
    19: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue19,
    20: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue20,
    23: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue23,
    24: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue24,
    26: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue26,
    27: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue27,
    28: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue6,
    29: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue5,
    30: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue30,
    31: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue31,
    32: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue32,
    33: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue33,
    34: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue34,
    35: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue35,
    36: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue36,
    37: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue37,
    38: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue38,
    39: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue39,
    40: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue40,
    41: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue9,
    42: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue42,
    43: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue43,
    44: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue44,
    45: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue45,
    46: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue46,
    47: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue47,
    48: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue48,
    49: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue49,
    50: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue50,
    51: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue51,
    52: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue52,
    53: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue53,
    54: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue54,
    55: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue55,
    56: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue56,
    57: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue57,
    59: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue59,
    60: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue60,
    61: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue61,
    62: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue62,
    63: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue63,
    65: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue65,
    66: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue66,
    67: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue67,
    68: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue68,
    69: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue69,
    70: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue70,
    72: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue72,
    74: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue74,
    75: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue75,
    76: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue76,
    77: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue77,
    78: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue78,
    80: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue80,
    82: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue82,
    83: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue83,
    84: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue84,
    85: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue85,
    86: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue86,
    87: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue87,
    88: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue88,
    89: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue89,
    90: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue90,
    91: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue91,
    93: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue93,
    94: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue94,
    95: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue95,
    96: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue96,
    97: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue97,
    98: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue98,
    99: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue99,
    100: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue100,
    101: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue101,
    102: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue102,
    103: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue103,
    104: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue104,
    105: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue105,
    106: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue106,
    107: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue107,
    108: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue108,
    109: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue109,
    110: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue110,
    112: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue112,
    113: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue113,
    114: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue114,
    115: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue115,
    117: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue117,
    119: FoxyGameAchievementMessages
        .optionsAchievementCriteriaTypeOptionsValue119,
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
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000002,
      FoxyGameAchievementMessages.optionsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameAchievementMessages.optionsAchievementCriteriaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameAchievementMessages.optionsAchievementCriteriaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameAchievementMessages.optionsAchievementCriteriaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameAchievementMessages.optionsAchievementCriteriaFlagOptionsValue32,
    ),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditionOptions = {
    0: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue0,
    1: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue1,
    2: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue2,
    3: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue3,
    4: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue4,
    9: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue9,
    10: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue10,
    13: FoxyGameAchievementMessages
        .optionsAchievementCriteriaConditionOptionsValue13,
  };
}
