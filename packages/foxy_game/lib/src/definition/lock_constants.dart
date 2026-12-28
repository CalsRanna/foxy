import 'package:foxy_game/game_defaults.dart';

/// AzerothCore SharedDefines.h: LockKeyType, LockType and SkillByLockType.
abstract final class LockConstants {
  static const keyTypes = {
    0: GameDefaults.definitionsConditionValueConfigUnused,
    1: GameDefaults.definitionsLockConstantsKeyTypesValue1,
    2: GameDefaults.definitionsLockConstantsKeyTypesValue2,
    3: GameDefaults.definitionsLockConstantsKeyTypesValue3,
  };

  static const lockTypes = {
    1: GameDefaults.definitionsLockConstantsLockTypesValue1,
    2: GameDefaults.definitionsLockConstantsLockTypesValue2,
    3: GameDefaults.definitionsLockConstantsLockTypesValue3,
    4: GameDefaults.definitionsLockConstantsLockTypesValue4,
    5: GameDefaults.definitionsLockConstantsLockTypesValue5,
    6: GameDefaults.definitionsLockConstantsLockTypesValue6,
    7: GameDefaults.definitionsLockConstantsLockTypesValue7,
    8: GameDefaults.definitionsLockConstantsLockTypesValue8,
    9: GameDefaults.definitionsLockConstantsLockTypesValue9,
    10: GameDefaults.definitionsLockConstantsLockTypesValue10,
    11: GameDefaults.definitionsLockConstantsLockTypesValue11,
    12: GameDefaults.definitionsLockConstantsLockTypesValue12,
    13: GameDefaults.definitionsLockConstantsLockTypesValue13,
    14: GameDefaults.definitionsLockConstantsLockTypesValue14,
    15: GameDefaults.definitionsLockConstantsLockTypesValue15,
    16: GameDefaults.definitionsLockConstantsLockTypesValue16,
    17: GameDefaults.definitionsLockConstantsLockTypesValue17,
    18: GameDefaults.definitionsLockConstantsLockTypesValue18,
    19: GameDefaults.definitionsItemConstantsFishing,
    20: GameDefaults.definitionsLockConstantsLockTypesValue20,
    21: GameDefaults.definitionsLockConstantsLockTypesValue21,
  };

  static const skillLockTypes = {1, 2, 3, 19, 20};
}
