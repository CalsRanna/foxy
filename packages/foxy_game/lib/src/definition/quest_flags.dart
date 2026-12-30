import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class QuestFlags {
  static const questSpecialFlagsAllowedMask = 0x000001FF;

  /// Only the bits included in AzerothCore `QUEST_SPECIAL_FLAGS_DB_ALLOWED`.
  static const questSpecialFlagOptions = [
    FlagItem(
      0x0001,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue1,
    ),
    FlagItem(
      0x0002,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue2,
    ),
    FlagItem(
      0x0004,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue4,
    ),
    FlagItem(
      0x0008,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue8,
    ),
    FlagItem(
      0x0010,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue16,
    ),
    FlagItem(
      0x0020,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue32,
    ),
    FlagItem(
      0x0040,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue64,
    ),
    FlagItem(
      0x0080,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue128,
    ),
    FlagItem(
      0x0100,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue256,
    ),
  ];

  static const questFlagsAllowedMask = 0x000FFFFF;

  /// AzerothCore `QuestFlags` for the 3.3.5a client.
  static const questFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameQuestFlagsQuestFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameQuestFlagsQuestSpecialFlagOptionsValue4,
    ),
  ];
}
