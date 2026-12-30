import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class SpellItemEnchantmentConstants {
  /// Player::EnchantmentFitsRequirements indexes gem counts by color - 1.
  static const gemColors = {
    1: FoxyGameSpellMessages.enchantmentGemPropertyColorOptionsValue1,
    2: FoxyGameSpellMessages.enchantmentGemPropertyColorOptionsValue2,
    3: FoxyGameSpellMessages.enchantmentGemPropertyColorOptionsValue4,
    4: FoxyGameSpellMessages.enchantmentGemPropertyColorOptionsValue8,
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
    0: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue0,
    1: FoxyGameSpellMessages.enchantmentConditionTypeOptionsValue37,
    3: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue3,
    4: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue4,
    5: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue5,
    6: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue6,
    7: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue7,
    12: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue12,
    13: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue13,
    14: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue14,
    15: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue15,
    16: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue16,
    17: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue17,
    18: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue18,
    19: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue19,
    20: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue20,
    21: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue21,
    29: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue29,
    30: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue30,
    31: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue31,
    32: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue32,
    35: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue35,
    36: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue36,
    37: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue37,
    38: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue38,
    39: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue39,
    41: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue41,
    42: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue42,
    43: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue43,
    44: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue44,
    45: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue45,
    46: FoxyGameSpellMessages.enchantmentSpellItemEnchantmentStatOptionsValue46,
    47: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue47,
    48: FoxyGameSpellMessages.enchantmentItemStatTypeOptionsValue48,
  };

  /// `SpellSchools` values consumed by the enchantment resistance branch.
  static const spellItemEnchantmentSchoolOptions = <int, FoxyMessage>{
    0: FoxyGameSpellMessages.enchantmentDamageSchoolOptionsValue0,
    1: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue1,
    2: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue2,
    3: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue3,
    4: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue4,
    5: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue5,
    6: FoxyGameSpellMessages.enchantmentResistanceSchoolOptionsValue6,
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
