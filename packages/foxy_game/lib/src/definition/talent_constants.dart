import 'package:foxy_i18n/message.dart';

abstract final class TalentConstants {
  static const talentTierMinimum = 0;

  static const talentTierMaximum = 10;

  static const talentColumnMinimum = 0;

  static const talentColumnMaximum = 3;

  /// Talent.dbc `Flags` / AzerothCore `addToSpellBook` values for 3.3.5a.
  static const talentAddToSpellBookOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameTalentOptionsTalentAddToSpellBookOptionsValue0,
    1: FoxyConstMessages.gameTalentOptionsTalentAddToSpellBookOptionsValue1,
  };
}
