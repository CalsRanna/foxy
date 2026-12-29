import 'package:foxy_i18n/message.dart';

/// AzerothCore SharedDefines.h: LockKeyType, LockType and SkillByLockType.
abstract final class LockConstants {
  static const keyTypes = {
    0: FoxyMsg.gameLockOptionsUnused,
    1: FoxyMsg.gameLockOptionsKeyTypesValue1,
    2: FoxyMsg.gameLockOptionsKeyTypesValue2,
    3: FoxyMsg.gameLockOptionsKeyTypesValue3,
  };

  static const lockTypes = {
    1: FoxyMsg.gameLockOptionsLockTypesValue1,
    2: FoxyMsg.gameLockOptionsLockTypesValue2,
    3: FoxyMsg.gameLockOptionsLockTypesValue3,
    4: FoxyMsg.gameLockOptionsLockTypesValue4,
    5: FoxyMsg.gameLockOptionsLockTypesValue5,
    6: FoxyMsg.gameLockOptionsLockTypesValue6,
    7: FoxyMsg.gameLockOptionsLockTypesValue7,
    8: FoxyMsg.gameLockOptionsLockTypesValue8,
    9: FoxyMsg.gameLockOptionsLockTypesValue9,
    10: FoxyMsg.gameLockOptionsLockTypesValue10,
    11: FoxyMsg.gameLockOptionsLockTypesValue11,
    12: FoxyMsg.gameLockOptionsLockTypesValue12,
    13: FoxyMsg.gameLockOptionsLockTypesValue13,
    14: FoxyMsg.gameLockOptionsLockTypesValue14,
    15: FoxyMsg.gameLockOptionsLockTypesValue15,
    16: FoxyMsg.gameLockOptionsLockTypesValue16,
    17: FoxyMsg.gameLockOptionsLockTypesValue17,
    18: FoxyMsg.gameLockOptionsLockTypesValue18,
    19: FoxyMsg.gameLockOptionsFishing,
    20: FoxyMsg.gameLockOptionsLockTypesValue20,
    21: FoxyMsg.gameLockOptionsLockTypesValue21,
  };

  static const skillLockTypes = {1, 2, 3, 19, 20};
}
