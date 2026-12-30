import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class QuestFlags {
  static const questSpecialFlagsAllowedMask = 0x000001FF;

  /// Only the bits included in AzerothCore `QUEST_SPECIAL_FLAGS_DB_ALLOWED`.
  static const questSpecialFlagOptions = [
    FlagItem(0x0001, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue1),
    FlagItem(0x0002, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue2),
    FlagItem(0x0004, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue4),
    FlagItem(0x0008, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue8),
    FlagItem(0x0010, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue16),
    FlagItem(0x0020, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue32),
    FlagItem(0x0040, FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue64),
    FlagItem(
      0x0080,
      FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue128,
    ),
    FlagItem(
      0x0100,
      FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue256,
    ),
  ];

  static const questFlagsAllowedMask = 0x000FFFFF;

  /// AzerothCore `QuestFlags` for the 3.3.5a client.
  static const questFlagOptions = [
    FlagItem(0x00000001, FoxyGameQuestMessages.flagsQuestFlagOptionsValue1),
    FlagItem(0x00000002, FoxyGameQuestMessages.flagsQuestFlagOptionsValue2),
    FlagItem(0x00000004, FoxyGameQuestMessages.flagsQuestFlagOptionsValue4),
    FlagItem(0x00000008, FoxyGameQuestMessages.flagsQuestFlagOptionsValue8),
    FlagItem(0x00000010, FoxyGameQuestMessages.flagsQuestFlagOptionsValue16),
    FlagItem(0x00000020, FoxyGameQuestMessages.flagsQuestFlagOptionsValue32),
    FlagItem(0x00000040, FoxyGameQuestMessages.flagsQuestFlagOptionsValue64),
    FlagItem(0x00000080, FoxyGameQuestMessages.flagsQuestFlagOptionsValue128),
    FlagItem(0x00000100, FoxyGameQuestMessages.flagsQuestFlagOptionsValue256),
    FlagItem(0x00000200, FoxyGameQuestMessages.flagsQuestFlagOptionsValue512),
    FlagItem(0x00000400, FoxyGameQuestMessages.flagsQuestFlagOptionsValue1024),
    FlagItem(0x00000800, FoxyGameQuestMessages.flagsQuestFlagOptionsValue2048),
    FlagItem(0x00001000, FoxyGameQuestMessages.flagsQuestFlagOptionsValue4096),
    FlagItem(0x00002000, FoxyGameQuestMessages.flagsQuestFlagOptionsValue8192),
    FlagItem(0x00004000, FoxyGameQuestMessages.flagsQuestFlagOptionsValue16384),
    FlagItem(0x00008000, FoxyGameQuestMessages.flagsQuestFlagOptionsValue32768),
    FlagItem(0x00010000, FoxyGameQuestMessages.flagsQuestFlagOptionsValue65536),
    FlagItem(
      0x00020000,
      FoxyGameQuestMessages.flagsQuestFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameQuestMessages.flagsQuestFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameQuestMessages.flagsQuestSpecialFlagOptionsValue4,
    ),
  ];
}
