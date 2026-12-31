import 'package:foxy_i18n/message.dart';

/// ObjectMgr::LoadAccessRequirements and TeamId in SharedDefines.h.
abstract final class DungeonAccessConstants {
  static const requirementTypes = {
    0: FoxyGameDungeonAccessMessages.optionsRequirementTypesValue0,
    1: FoxyGameDungeonAccessMessages.optionsRequirementTypesValue1,
    2: FoxyGameDungeonAccessMessages.optionsRequirementTypesValue2,
  };
  static const factions = {
    0: FoxyGameGlossaryMessages.factionsAlliance,
    1: FoxyGameGlossaryMessages.factionsHorde,
    2: FoxyGameGlossaryMessages.factionsBoth,
  };
}
