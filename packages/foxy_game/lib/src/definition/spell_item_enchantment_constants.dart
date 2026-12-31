import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class SpellItemEnchantmentConstants {
  /// Player::EnchantmentFitsRequirements indexes gem counts by color - 1.
  static const gemColors = {
    1: FoxyGameGlossaryMessages.gemColorsMeta,
    2: FoxyGameGlossaryMessages.gemColorsRed,
    3: FoxyGameGlossaryMessages.gemColorsYellow,
    4: FoxyGameGlossaryMessages.gemColorsBlue,
  };
  static const leftOperands = {
    0: FoxyGameSpellMessages.enchantmentUnused,
    ...gemColors,
  };
  static const rightOperands = {
    0: FoxyGameSpellMessages.enchantmentRightOperandsValue0,
    ...gemColors,
  };
  static const gemComparators = {
    2: FoxyGameSpellMessages.enchantmentConditionComparisonOptionsValue2,
    3: FoxyGameSpellMessages.enchantmentConditionComparisonOptionsValue1,
    5: FoxyGameSpellMessages.enchantmentConditionComparisonOptionsValue3,
  };

  /// `ItemModType` values handled by Player::ApplyEnchantment for type 5.
  static const spellItemEnchantmentStatOptions = <int, FoxyMessage>{
    0: FoxyGameGlossaryMessages.statsMana,
    1: FoxyGameGlossaryMessages.statsHealth,
    3: FoxyGameGlossaryMessages.statsAgility,
    4: FoxyGameGlossaryMessages.statsStrength,
    5: FoxyGameGlossaryMessages.statsIntellect,
    6: FoxyGameGlossaryMessages.statsSpirit,
    7: FoxyGameGlossaryMessages.statsStamina,
    12: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue12,
    13: FoxyGameGlossaryMessages.statsDodgeRating,
    14: FoxyGameGlossaryMessages.statsParryRating,
    15: FoxyGameGlossaryMessages.statsBlockRating,
    16: FoxyGameGlossaryMessages.statsMeleeHitRating,
    17: FoxyGameGlossaryMessages.statsRangedHitRating,
    18: FoxyGameGlossaryMessages.statsSpellHitRating,
    19: FoxyGameGlossaryMessages.statsMeleeCritRating,
    20: FoxyGameGlossaryMessages.statsRangedCritRating,
    21: FoxyGameGlossaryMessages.statsSpellCritRating,
    29: FoxyGameGlossaryMessages.statsRangedHasteRating,
    30: FoxyGameGlossaryMessages.statsSpellHasteRating,
    31: FoxyGameGlossaryMessages.statsHitRating,
    32: FoxyGameGlossaryMessages.statsCritRating,
    35: FoxyGameGlossaryMessages.statsResilienceRating,
    36: FoxyGameGlossaryMessages.statsHasteRating,
    37: FoxyGameGlossaryMessages.statsExpertise,
    38: FoxyGameGlossaryMessages.statsAttackPower,
    39: FoxyGameGlossaryMessages.statsRangedAttackPower,
    41: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue41,
    42: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue42,
    43: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue43,
    44: FoxyGameGlossaryMessages.statsArmorPenetration,
    45: FoxyGameGlossaryMessages.statsSpellPower,
    46: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue46,
    47: FoxyGameGlossaryMessages.statsSpellPenetration,
    48: FoxyGameGlossaryMessages.statsBlockValue,
  };

  /// `SpellSchools` values consumed by the enchantment resistance branch.
  static const spellItemEnchantmentSchoolOptions = <int, FoxyMessage>{
    0: FoxyGameGlossaryMessages.schoolsPhysical,
    1: FoxyGameGlossaryMessages.schoolsHoly,
    2: FoxyGameGlossaryMessages.schoolsFire,
    3: FoxyGameGlossaryMessages.schoolsNature,
    4: FoxyGameGlossaryMessages.schoolsFrost,
    5: FoxyGameGlossaryMessages.schoolsShadow,
    6: FoxyGameGlossaryMessages.schoolsArcane,
  };

  static const spellItemEnchantmentFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      FoxyGameSpellMessages.enchantmentSpellItemEnchantmentFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameSpellMessages.enchantmentSpellItemEnchantmentFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      FoxyGameSpellMessages.enchantmentSpellItemEnchantmentFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      FoxyGameSpellMessages.enchantmentSpellItemEnchantmentFlagOptionsValue8,
    ),
  ];

  /// AzerothCore `ItemEnchantmentType` used by SpellItemEnchantment.dbc.
  static const spellItemEnchantmentEffectTypeOptions = <int, FoxyMessage>{
    0: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
    1: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
    2: FoxyGameSpellMessages.enchantmentSpellEffectOptionsValue58,
    3: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
    4: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
    5: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
    6: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
    7: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
    8: FoxyGameSpellMessages
        .enchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
  };

  static IntegerFieldEditor effectArgEditor(int effect) => switch (effect) {
    1 || 3 || 7 => IntegerFieldEditor.reference,
    4 || 5 => IntegerFieldEditor.enumValue,
    _ => IntegerFieldEditor.number,
  };
}
