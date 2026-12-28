import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      GameDefaults
          .definitionsAchievementConstantsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      GameDefaults
          .definitionsAchievementConstantsAchievementFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      GameDefaults
          .definitionsAchievementConstantsAchievementFlagOptionsValue512,
    ),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {
    -1: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsMinus1,
    0: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue0,
    1: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue1,
  };

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypeOptions = {
    0: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue0,
    1: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue1,
    2: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue2,
    5: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue5,
    6: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue6,
    7: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue7,
    9: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue9,
  };

  /// Named AchievementCriteriaTypes in AzerothCore DBCEnums.h (excluding TOTAL).
  static const achievementCriteriaTypeOptions = {
    0: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue7,
    1: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue1,
    5: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue5,
    7: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue7,
    8: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue8,
    9: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue9,
    10: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue10,
    11: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue11,
    13: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue13,
    14: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue14,
    15: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue15,
    16: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue16,
    17: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue17,
    18: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue18,
    19: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue19,
    20: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue20,
    23: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue23,
    24: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue24,
    26: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue26,
    27: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue27,
    28: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue6,
    29: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue5,
    30: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue30,
    31: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue31,
    32: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue32,
    33: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue33,
    34: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue34,
    35: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue35,
    36: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue36,
    37: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue37,
    38: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue38,
    39: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue39,
    40: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue40,
    41: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue9,
    42: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue42,
    43: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue43,
    44: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue44,
    45: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue45,
    46: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue46,
    47: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue47,
    48: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue48,
    49: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue49,
    50: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue50,
    51: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue51,
    52: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue52,
    53: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue53,
    54: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue54,
    55: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue55,
    56: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue56,
    57: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue57,
    59: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue59,
    60: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue60,
    61: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue61,
    62: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue62,
    63: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue63,
    65: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue65,
    66: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue66,
    67: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue67,
    68: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue68,
    69: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue69,
    70: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue70,
    72: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue72,
    74: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue74,
    75: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue75,
    76: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue76,
    77: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue77,
    78: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue78,
    80: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue80,
    82: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue82,
    83: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue83,
    84: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue84,
    85: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue85,
    86: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue86,
    87: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue87,
    88: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue88,
    89: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue89,
    90: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue90,
    91: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue91,
    93: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue93,
    94: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue94,
    95: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue95,
    96: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue96,
    97: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue97,
    98: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue98,
    99: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue99,
    100: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue100,
    101: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue101,
    102: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue102,
    103: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue103,
    104: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue104,
    105: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue105,
    106: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue106,
    107: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue107,
    108: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue108,
    109: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue109,
    110: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue110,
    112: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue112,
    113: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue113,
    114: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue114,
    115: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue115,
    117: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue117,
    119: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue119,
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
      GameDefaults
          .definitionsAchievementConstantsAchievementFlagOptionsValue128,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaFlagOptionsValue32,
    ),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditionOptions = {
    0: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue0,
    1: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue1,
    2: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue2,
    3: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue3,
    4: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue4,
    9: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue9,
    10: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue10,
    13: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaConditionOptionsValue13,
  };
}
