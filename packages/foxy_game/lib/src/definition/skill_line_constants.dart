import 'package:foxy_i18n/message.dart';

abstract final class SkillLineConstants {
  /// SkillLineAbility.dbc `AcquireMethod` values (DBCEnums.h `AbilytyLearnType`).
  static const skillAcquireMethodOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSkillLineOptionsSkillAcquireMethodOptionsValue0,
    1: FoxyConstMessages.gameSkillLineOptionsSkillAcquireMethodOptionsValue1,
    2: FoxyConstMessages.gameSkillLineOptionsSkillAcquireMethodOptionsValue2,
  };
}
