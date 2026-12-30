import 'package:foxy_i18n/message.dart';

abstract final class SkillLineConstants {
  /// SkillLineAbility.dbc `AcquireMethod` values (DBCEnums.h `AbilytyLearnType`).
  static const skillAcquireMethodOptions = <int, FoxyMessage>{
    0: FoxyGameSkillLineMessages.optionsSkillAcquireMethodOptionsValue0,
    1: FoxyGameSkillLineMessages.optionsSkillAcquireMethodOptionsValue1,
    2: FoxyGameSkillLineMessages.optionsSkillAcquireMethodOptionsValue2,
  };
}
