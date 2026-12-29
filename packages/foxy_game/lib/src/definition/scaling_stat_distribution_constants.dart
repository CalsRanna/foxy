import 'package:foxy_i18n/message.dart';

abstract final class ScalingStatDistributionConstants {
  /// Attribute types used by `ScalingStatDistributionEntry::StatMod`.
  ///
  /// AzerothCore treats non-negative values directly as `ItemModType`;
  /// `-1` means an empty slot.
  /// 40 is not declared in the server's `ItemModType`, but exists in the
  /// 3.3.5a client DBC.
  static const scalingStatDistributionStatOptions = {
    -1: FoxyMsg
        .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
    0: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue0,
    1: FoxyMsg.gameScalingStatDistributionOptionsConditionTypeOptionsValue37,
    3: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue3,
    4: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue4,
    5: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue5,
    6: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue6,
    7: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue7,
    12: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue12,
    13: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue13,
    14: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue14,
    15: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue15,
    16: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue16,
    17: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue17,
    18: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue18,
    19: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue19,
    20: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue20,
    21: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue21,
    22: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue22,
    23: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue23,
    24: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue24,
    25: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue25,
    26: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue26,
    27: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue27,
    28: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue28,
    29: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue29,
    30: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue30,
    31: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue31,
    32: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue32,
    33: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue33,
    34: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue34,
    35: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue35,
    36: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue36,
    37: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue37,
    38: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue38,
    39: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue39,
    40: FoxyMsg
        .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
    41: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue41,
    42: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue42,
    43: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue43,
    44: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue44,
    45: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue45,
    46: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue46,
    47: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue47,
    48: FoxyMsg.gameScalingStatDistributionOptionsItemStatTypeOptionsValue48,
  };
}
