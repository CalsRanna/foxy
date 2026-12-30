import 'package:foxy_i18n/message.dart';

/// AzerothCore SharedDefines.h: LockKeyType, LockType and SkillByLockType.
abstract final class LockConstants {
  static const keyTypes = {
    0: FoxyConstMessages.gameLockOptionsUnused,
    1: FoxyConstMessages.gameLockOptionsKeyTypesValue1,
    2: FoxyConstMessages.gameLockOptionsKeyTypesValue2,
    3: FoxyConstMessages.gameLockOptionsKeyTypesValue3,
  };

  static const lockTypes = {
    1: FoxyConstMessages.gameLockOptionsLockTypesValue1,
    2: FoxyConstMessages.gameLockOptionsLockTypesValue2,
    3: FoxyConstMessages.gameLockOptionsLockTypesValue3,
    4: FoxyConstMessages.gameLockOptionsLockTypesValue4,
    5: FoxyConstMessages.gameLockOptionsLockTypesValue5,
    6: FoxyConstMessages.gameLockOptionsLockTypesValue6,
    7: FoxyConstMessages.gameLockOptionsLockTypesValue7,
    8: FoxyConstMessages.gameLockOptionsLockTypesValue8,
    9: FoxyConstMessages.gameLockOptionsLockTypesValue9,
    10: FoxyConstMessages.gameLockOptionsLockTypesValue10,
    11: FoxyConstMessages.gameLockOptionsLockTypesValue11,
    12: FoxyConstMessages.gameLockOptionsLockTypesValue12,
    13: FoxyConstMessages.gameLockOptionsLockTypesValue13,
    14: FoxyConstMessages.gameLockOptionsLockTypesValue14,
    15: FoxyConstMessages.gameLockOptionsLockTypesValue15,
    16: FoxyConstMessages.gameLockOptionsLockTypesValue16,
    17: FoxyConstMessages.gameLockOptionsLockTypesValue17,
    18: FoxyConstMessages.gameLockOptionsLockTypesValue18,
    19: FoxyConstMessages.gameLockOptionsFishing,
    20: FoxyConstMessages.gameLockOptionsLockTypesValue20,
    21: FoxyConstMessages.gameLockOptionsLockTypesValue21,
  };

  static const skillLockTypes = {1, 2, 3, 19, 20};
}
