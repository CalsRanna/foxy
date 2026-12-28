import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class QuestFlags {
  static const questSpecialFlagsAllowedMask = 0x000001FF;

  /// Only the bits included in AzerothCore `QUEST_SPECIAL_FLAGS_DB_ALLOWED`.
  static const questSpecialFlagOptions = [
    FlagItem(
      0x0001,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue1,
    ),
    FlagItem(
      0x0002,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue2,
    ),
    FlagItem(
      0x0004,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue4,
    ),
    FlagItem(
      0x0008,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue8,
    ),
    FlagItem(
      0x0010,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue16,
    ),
    FlagItem(
      0x0020,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue32,
    ),
    FlagItem(
      0x0040,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue64,
    ),
    FlagItem(
      0x0080,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue128,
    ),
    FlagItem(
      0x0100,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue256,
    ),
  ];

  static const questFlagsAllowedMask = 0x000FFFFF;

  /// AzerothCore `QuestFlags` for the 3.3.5a client.
  static const questFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      GameDefaults.definitionsQuestFlagsQuestFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      GameDefaults.definitionsQuestFlagsQuestSpecialFlagOptionsValue4,
    ),
  ];
}
