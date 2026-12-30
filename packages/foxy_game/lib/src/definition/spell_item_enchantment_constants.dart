import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class SpellItemEnchantmentConstants {
  /// Player::EnchantmentFitsRequirements indexes gem counts by color - 1.
  static const gemColors = {
    1: FoxyConstMessages.gameSpellEnchantmentGemPropertyColorOptionsValue1,
    2: FoxyConstMessages.gameSpellEnchantmentGemPropertyColorOptionsValue2,
    3: FoxyConstMessages.gameSpellEnchantmentGemPropertyColorOptionsValue4,
    4: FoxyConstMessages.gameSpellEnchantmentGemPropertyColorOptionsValue8,
  };
  static const leftOperands = {
    0: FoxyConstMessages.gameSpellEnchantmentUnused,
    ...gemColors,
  };
  static const rightOperands = {
    0: FoxyConstMessages.gameSpellEnchantmentRightOperandsValue0,
    ...gemColors,
  };
  static const gemComparators = {
    2: FoxyConstMessages.gameSpellEnchantmentConditionComparisonOptionsValue2,
    3: FoxyConstMessages.gameSpellEnchantmentConditionComparisonOptionsValue1,
    5: FoxyConstMessages.gameSpellEnchantmentConditionComparisonOptionsValue3,
  };

  /// `ItemModType` values handled by Player::ApplyEnchantment for type 5.
  static const spellItemEnchantmentStatOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue0,
    1: FoxyConstMessages.gameSpellEnchantmentConditionTypeOptionsValue37,
    3: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue3,
    4: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue4,
    5: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue5,
    6: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue6,
    7: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue7,
    12: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue12,
    13: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue13,
    14: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue14,
    15: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue15,
    16: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue16,
    17: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue17,
    18: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue18,
    19: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue19,
    20: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue20,
    21: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue21,
    29: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue29,
    30: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue30,
    31: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue31,
    32: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue32,
    35: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue35,
    36: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue36,
    37: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue37,
    38: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue38,
    39: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue39,
    41: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue41,
    42: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue42,
    43: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue43,
    44: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue44,
    45: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue45,
    46: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentStatOptionsValue46,
    47: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue47,
    48: FoxyConstMessages.gameSpellEnchantmentItemStatTypeOptionsValue48,
  };

  /// `SpellSchools` values consumed by the enchantment resistance branch.
  static const spellItemEnchantmentSchoolOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameSpellEnchantmentDamageSchoolOptionsValue0,
    1: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue1,
    2: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue2,
    3: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue3,
    4: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue4,
    5: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue5,
    6: FoxyConstMessages.gameSpellEnchantmentResistanceSchoolOptionsValue6,
  };

  static const spellItemEnchantmentFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages
          .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages
          .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      FoxyConstMessages
          .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      FoxyConstMessages
          .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue8,
    ),
  ];

  /// AzerothCore `ItemEnchantmentType` used by SpellItemEnchantment.dbc.
  static const spellItemEnchantmentEffectTypeOptions = <int, FoxyMessage>{
    0: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
    1: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
    2: FoxyConstMessages.gameSpellEnchantmentSpellEffectOptionsValue58,
    3: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
    4: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
    5: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
    6: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
    7: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
    8: FoxyConstMessages
        .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
  };

  static IntegerFieldEditor effectArgEditor(int effect) => switch (effect) {
    1 || 3 || 7 => IntegerFieldEditor.reference,
    4 || 5 => IntegerFieldEditor.enumValue,
    _ => IntegerFieldEditor.number,
  };
}
