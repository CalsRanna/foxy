import 'package:foxy_i18n/message.dart';

abstract final class ScalingStatDistributionConstants {
  /// Attribute types used by `ScalingStatDistributionEntry::StatMod`.
  ///
  /// AzerothCore treats non-negative values directly as `ItemModType`;
  /// `-1` means an empty slot.
  /// 40 is not declared in the server's `ItemModType`, but exists in the
  /// 3.3.5a client DBC.
  static const scalingStatDistributionStatOptions = {
    -1: FoxyConstMessages
        .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
    0: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue0,
    1: FoxyConstMessages
        .gameScalingStatDistributionOptionsConditionTypeOptionsValue37,
    3: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue3,
    4: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue4,
    5: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue5,
    6: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue6,
    7: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue7,
    12: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue12,
    13: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue13,
    14: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue14,
    15: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue15,
    16: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue16,
    17: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue17,
    18: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue18,
    19: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue19,
    20: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue20,
    21: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue21,
    22: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue22,
    23: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue23,
    24: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue24,
    25: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue25,
    26: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue26,
    27: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue27,
    28: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue28,
    29: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue29,
    30: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue30,
    31: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue31,
    32: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue32,
    33: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue33,
    34: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue34,
    35: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue35,
    36: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue36,
    37: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue37,
    38: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue38,
    39: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue39,
    40: FoxyConstMessages
        .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
    41: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue41,
    42: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue42,
    43: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue43,
    44: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue44,
    45: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue45,
    46: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue46,
    47: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue47,
    48: FoxyConstMessages
        .gameScalingStatDistributionOptionsItemStatTypeOptionsValue48,
  };
}
