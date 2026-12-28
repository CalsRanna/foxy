import 'package:foxy_game/game_defaults.dart';

abstract final class SkillLineConstants {
  /// SkillLineAbility.dbc `AcquireMethod` values (DBCEnums.h `AbilytyLearnType`).
  static const skillAcquireMethodOptions = <int, String>{
    0: GameDefaults
        .definitionsSkillLineConstantsSkillAcquireMethodOptionsValue0,
    1: GameDefaults
        .definitionsSkillLineConstantsSkillAcquireMethodOptionsValue1,
    2: GameDefaults
        .definitionsSkillLineConstantsSkillAcquireMethodOptionsValue2,
  };
}
