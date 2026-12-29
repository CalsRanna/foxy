import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class SpellItemEnchantmentConstants {
  /// Player::EnchantmentFitsRequirements indexes gem counts by color - 1.
  static const gemColors = {
    1: FoxyMsg.gameSpellEnchantmentGemPropertyColorOptionsValue1,
    2: FoxyMsg.gameSpellEnchantmentGemPropertyColorOptionsValue2,
    3: FoxyMsg.gameSpellEnchantmentGemPropertyColorOptionsValue4,
    4: FoxyMsg.gameSpellEnchantmentGemPropertyColorOptionsValue8,
  };
  static const leftOperands = {
    0: FoxyMsg.gameSpellEnchantmentUnused,
    ...gemColors,
  };
  static const rightOperands = {
    0: FoxyMsg.gameSpellEnchantmentRightOperandsValue0,
    ...gemColors,
  };
  static const gemComparators = {
    2: FoxyMsg.gameSpellEnchantmentConditionComparisonOptionsValue2,
    3: FoxyMsg.gameSpellEnchantmentConditionComparisonOptionsValue1,
    5: FoxyMsg.gameSpellEnchantmentConditionComparisonOptionsValue3,
  };

  /// `ItemModType` values handled by Player::ApplyEnchantment for type 5.
  static const spellItemEnchantmentStatOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue0,
    1: FoxyMsg.gameSpellEnchantmentConditionTypeOptionsValue37,
    3: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue3,
    4: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue4,
    5: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue5,
    6: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue6,
    7: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue7,
    12: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue12,
    13: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue13,
    14: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue14,
    15: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue15,
    16: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue16,
    17: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue17,
    18: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue18,
    19: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue19,
    20: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue20,
    21: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue21,
    29: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue29,
    30: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue30,
    31: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue31,
    32: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue32,
    35: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue35,
    36: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue36,
    37: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue37,
    38: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue38,
    39: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue39,
    41: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue41,
    42: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue42,
    43: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue43,
    44: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue44,
    45: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue45,
    46: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue46,
    47: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue47,
    48: FoxyMsg.gameSpellEnchantmentItemStatTypeOptionsValue48,
  };

  /// `SpellSchools` values consumed by the enchantment resistance branch.
  static const spellItemEnchantmentSchoolOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameSpellEnchantmentDamageSchoolOptionsValue0,
    1: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue1,
    2: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue2,
    3: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue3,
    4: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue4,
    5: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue5,
    6: FoxyMsg.gameSpellEnchantmentResistanceSchoolOptionsValue6,
  };

  static const spellItemEnchantmentFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue8,
    ),
  ];

  /// AzerothCore `ItemEnchantmentType` used by SpellItemEnchantment.dbc.
  static const spellItemEnchantmentEffectTypeOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
    1: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
    2: FoxyMsg.gameSpellEnchantmentSpellEffectOptionsValue58,
    3: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
    4: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
    5: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
    6: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
    7: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
    8: FoxyMsg.gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
  };

  static IntegerFieldEditor effectArgEditor(int effect) => switch (effect) {
    1 || 3 || 7 => IntegerFieldEditor.reference,
    4 || 5 => IntegerFieldEditor.enumValue,
    _ => IntegerFieldEditor.number,
  };
}
