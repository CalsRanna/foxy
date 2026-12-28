import 'package:foxy_game/game_defaults.dart';

abstract final class ScalingStatDistributionConstants {
  /// Attribute types used by `ScalingStatDistributionEntry::StatMod`.
  ///
  /// AzerothCore treats non-negative values directly as `ItemModType`;
  /// `-1` means an empty slot.
  /// 40 is not declared in the server's `ItemModType`, but exists in the
  /// 3.3.5a client DBC.
  static const scalingStatDistributionStatOptions = {
    -1: GameDefaults
        .definitionsScalingStatDistributionConstantsScalingStatDistributionStatOptionsMinus1,
    0: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue0,
    1: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue37,
    3: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue3,
    4: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue4,
    5: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue5,
    6: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue6,
    7: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue7,
    12: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue12,
    13: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue13,
    14: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue14,
    15: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue15,
    16: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue16,
    17: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue17,
    18: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue18,
    19: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue19,
    20: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue20,
    21: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue21,
    22: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue22,
    23: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue23,
    24: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue24,
    25: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue25,
    26: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue26,
    27: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue27,
    28: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue28,
    29: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue29,
    30: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue30,
    31: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue31,
    32: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue32,
    33: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue33,
    34: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue34,
    35: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue35,
    36: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue36,
    37: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue37,
    38: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue38,
    39: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue39,
    40: GameDefaults
        .definitionsScalingStatDistributionConstantsScalingStatDistributionStatOptionsValue40,
    41: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue41,
    42: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue42,
    43: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue43,
    44: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue44,
    45: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue45,
    46: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue46,
    47: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue47,
    48: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue48,
  };
}
