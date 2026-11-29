import 'package:foxy_game_definition/src/flag_item.dart';

abstract final class AchievementConstants {
  static const achievementKnownFlagMask = 0x000003ff;

  /// AzerothCore DBCEnums.h::AchievementFlags for client build 3.3.5.12340.
  static const achievementFlagOptions = [
    FlagItem(0x00000001, '统计计数'),
    FlagItem(0x00000002, '隐藏'),
    FlagItem(0x00000004, '保存最大值'),
    FlagItem(0x00000008, '条件值求和'),
    FlagItem(0x00000010, '显示最大条件值'),
    FlagItem(0x00000020, '使用条件数量'),
    FlagItem(0x00000040, '显示平均值'),
    FlagItem(0x00000080, '显示进度条'),
    FlagItem(0x00000100, '服务器首次达成'),
    FlagItem(0x00000200, '服务器首次击杀'),
  ];

  /// AzerothCore DBCEnums.h::AchievementFaction.
  static const achievementFactionOptions = {-1: '双方', 0: '部落', 1: '联盟'};

  /// AchievementCriteriaTimedTypes; zero means no timer.
  static const achievementCriteriaTimedTypes = {0, 1, 2, 5, 6, 7, 9};

  /// DBCEnums.h::AchievementCriteriaTypes plus unnamed values physically present
  /// in the 3.3.5.12340 client DBC. The unnamed values are preserved for exact
  /// round-trips but are not exposed as fabricated AzerothCore enum labels.
  static const achievementCriteriaStoredTypes = {
    0,
    1,
    5,
    7,
    8,
    9,
    10,
    11,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    23,
    24,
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
    41,
    42,
    43,
    44,
    45,
    46,
    47,
    48,
    49,
    50,
    51,
    52,
    53,
    54,
    55,
    56,
    57,
    59,
    60,
    61,
    62,
    63,
    65,
    66,
    67,
    68,
    69,
    70,
    72,
    74,
    75,
    76,
    77,
    78,
    80,
    82,
    83,
    84,
    85,
    86,
    87,
    88,
    89,
    90,
    91,
    93,
    94,
    95,
    96,
    97,
    98,
    99,
    100,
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
    112,
    113,
    114,
    115,
    117,
    118,
    119,
    120,
    121,
    122,
    123,
  };

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags.
  static const achievementCriteriaKnownFlagMask = 0x0000003f;

  /// AzerothCore DBCEnums.h::AchievementCriteriaFlags options.
  static const achievementCriteriaFlagOptions = [
    FlagItem(0x00000001, '显示进度条'),
    FlagItem(0x00000002, '隐藏'),
    FlagItem(0x00000004, '不满足即失败'),
    FlagItem(0x00000008, '开始时重置'),
    FlagItem(0x00000010, '日期显示'),
    FlagItem(0x00000020, '金钱格式'),
  ];

  /// AchievementCriteriaCondition values used by Start/Fail event fields.
  static const achievementCriteriaConditions = {0, 1, 2, 3, 4, 9, 10, 13};
}
