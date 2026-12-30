import 'package:foxy_i18n/message.dart';

abstract final class QuestEnums {
  /// Both reward difficulty fields index fixed arrays with ten slots.
  static const questRewardDifficultyOptions = <int, FoxyMessage>{
    0: FoxyMessage.literal('0'),
    1: FoxyMessage.literal('1'),
    2: FoxyMessage.literal('2'),
    3: FoxyMessage.literal('3'),
    4: FoxyMessage.literal('4'),
    5: FoxyMessage.literal('5'),
    6: FoxyMessage.literal('6'),
    7: FoxyMessage.literal('7'),
    8: FoxyMessage.literal('8'),
    9: FoxyMessage.literal('9'),
  };

  /// `quest_template.QuestType` maps to AzerothCore `Quest::Method`.
  /// It is not the `QuestTypes` enum used by `QuestInfoID`.
  static const questMethodOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameQuestEnumsQuestMethodOptionsValue0,
    1: FoxyMessage.literal('1'),
    2: FoxyConstMessages.gameQuestEnumsQuestMethodOptionsValue2,
  };
}
