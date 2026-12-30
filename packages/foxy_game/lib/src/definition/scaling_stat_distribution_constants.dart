import 'package:foxy_i18n/message.dart';

abstract final class ScalingStatDistributionConstants {
  /// Attribute types used by `ScalingStatDistributionEntry::StatMod`.
  ///
  /// AzerothCore treats non-negative values directly as `ItemModType`;
  /// `-1` means an empty slot.
  /// 40 is not declared in the server's `ItemModType`, but exists in the
  /// 3.3.5a client DBC.
  static const scalingStatDistributionStatOptions = {
    -1: FoxyGameScalingStatDistributionMessages
        .optionsScalingStatDistributionStatOptionsMinus1,
    0: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue0,
    1: FoxyGameScalingStatDistributionMessages
        .optionsConditionTypeOptionsValue37,
    3: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue3,
    4: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue4,
    5: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue5,
    6: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue6,
    7: FoxyGameScalingStatDistributionMessages.optionsItemStatTypeOptionsValue7,
    12: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue12,
    13: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue13,
    14: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue14,
    15: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue15,
    16: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue16,
    17: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue17,
    18: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue18,
    19: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue19,
    20: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue20,
    21: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue21,
    22: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue22,
    23: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue23,
    24: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue24,
    25: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue25,
    26: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue26,
    27: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue27,
    28: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue28,
    29: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue29,
    30: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue30,
    31: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue31,
    32: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue32,
    33: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue33,
    34: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue34,
    35: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue35,
    36: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue36,
    37: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue37,
    38: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue38,
    39: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue39,
    40: FoxyGameScalingStatDistributionMessages
        .optionsScalingStatDistributionStatOptionsValue40,
    41: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue41,
    42: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue42,
    43: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue43,
    44: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue44,
    45: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue45,
    46: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue46,
    47: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue47,
    48: FoxyGameScalingStatDistributionMessages
        .optionsItemStatTypeOptionsValue48,
  };
}
