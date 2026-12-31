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
    0: FoxyGameGlossaryMessages.statsMana,
    1: FoxyGameGlossaryMessages.statsHealth,
    3: FoxyGameGlossaryMessages.statsAgility,
    4: FoxyGameGlossaryMessages.statsStrength,
    5: FoxyGameGlossaryMessages.statsIntellect,
    6: FoxyGameGlossaryMessages.statsSpirit,
    7: FoxyGameGlossaryMessages.statsStamina,
    12: FoxyGameGlossaryMessages.statsDefenseSkillRating,
    13: FoxyGameGlossaryMessages.statsDodgeRating,
    14: FoxyGameGlossaryMessages.statsParryRating,
    15: FoxyGameGlossaryMessages.statsBlockRating,
    16: FoxyGameGlossaryMessages.statsMeleeHitRating,
    17: FoxyGameGlossaryMessages.statsRangedHitRating,
    18: FoxyGameGlossaryMessages.statsSpellHitRating,
    19: FoxyGameGlossaryMessages.statsMeleeCritRating,
    20: FoxyGameGlossaryMessages.statsRangedCritRating,
    21: FoxyGameGlossaryMessages.statsSpellCritRating,
    22: FoxyGameGlossaryMessages.statsMeleeHitTakenRating,
    23: FoxyGameGlossaryMessages.statsRangedHitTakenRating,
    24: FoxyGameGlossaryMessages.statsSpellHitTakenRating,
    25: FoxyGameGlossaryMessages.statsMeleeCritTakenRating,
    26: FoxyGameGlossaryMessages.statsRangedCritTakenRating,
    27: FoxyGameGlossaryMessages.statsSpellCritTakenRating,
    28: FoxyGameGlossaryMessages.statsMeleeHasteRating,
    29: FoxyGameGlossaryMessages.statsRangedHasteRating,
    30: FoxyGameGlossaryMessages.statsSpellHasteRating,
    31: FoxyGameGlossaryMessages.statsHitRating,
    32: FoxyGameGlossaryMessages.statsCritRating,
    33: FoxyGameGlossaryMessages.statsHitTakenRating,
    34: FoxyGameGlossaryMessages.statsCritTakenRating,
    35: FoxyGameGlossaryMessages.statsResilienceRating,
    36: FoxyGameGlossaryMessages.statsHasteRating,
    37: FoxyGameGlossaryMessages.statsExpertise,
    38: FoxyGameGlossaryMessages.statsAttackPower,
    39: FoxyGameGlossaryMessages.statsRangedAttackPower,
    40: FoxyGameScalingStatDistributionMessages
        .optionsScalingStatDistributionStatOptionsValue40,
    41: FoxyGameGlossaryMessages.statsBonusHealingDeprecated,
    42: FoxyGameGlossaryMessages.statsBonusSpellDamageDeprecated,
    43: FoxyGameGlossaryMessages.statsManaRegeneration,
    44: FoxyGameGlossaryMessages.statsArmorPenetration,
    45: FoxyGameGlossaryMessages.statsSpellPower,
    46: FoxyGameGlossaryMessages.statsHealthRegeneration,
    47: FoxyGameGlossaryMessages.statsSpellPenetration,
    48: FoxyGameGlossaryMessages.statsBlockValue,
  };
}
