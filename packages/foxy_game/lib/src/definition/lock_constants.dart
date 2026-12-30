import 'package:foxy_i18n/message.dart';

/// AzerothCore SharedDefines.h: LockKeyType, LockType and SkillByLockType.
abstract final class LockConstants {
  static const keyTypes = {
    0: FoxyGameLockMessages.optionsUnused,
    1: FoxyGameLockMessages.optionsKeyTypesValue1,
    2: FoxyGameLockMessages.optionsKeyTypesValue2,
    3: FoxyGameLockMessages.optionsKeyTypesValue3,
  };

  static const lockTypes = {
    1: FoxyGameLockMessages.optionsLockTypesValue1,
    2: FoxyGameLockMessages.optionsLockTypesValue2,
    3: FoxyGameLockMessages.optionsLockTypesValue3,
    4: FoxyGameLockMessages.optionsLockTypesValue4,
    5: FoxyGameLockMessages.optionsLockTypesValue5,
    6: FoxyGameLockMessages.optionsLockTypesValue6,
    7: FoxyGameLockMessages.optionsLockTypesValue7,
    8: FoxyGameLockMessages.optionsLockTypesValue8,
    9: FoxyGameLockMessages.optionsLockTypesValue9,
    10: FoxyGameLockMessages.optionsLockTypesValue10,
    11: FoxyGameLockMessages.optionsLockTypesValue11,
    12: FoxyGameLockMessages.optionsLockTypesValue12,
    13: FoxyGameLockMessages.optionsLockTypesValue13,
    14: FoxyGameLockMessages.optionsLockTypesValue14,
    15: FoxyGameLockMessages.optionsLockTypesValue15,
    16: FoxyGameLockMessages.optionsLockTypesValue16,
    17: FoxyGameLockMessages.optionsLockTypesValue17,
    18: FoxyGameLockMessages.optionsLockTypesValue18,
    19: FoxyGameLockMessages.optionsFishing,
    20: FoxyGameLockMessages.optionsLockTypesValue20,
    21: FoxyGameLockMessages.optionsLockTypesValue21,
  };

  static const skillLockTypes = {1, 2, 3, 19, 20};
}
