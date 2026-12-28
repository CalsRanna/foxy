import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';

abstract final class SpellItemEnchantmentConstants {
  /// Player::EnchantmentFitsRequirements indexes gem counts by color - 1.
  static const gemColors = {
    1: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue1,
    2: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue2,
    3: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue4,
    4: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue8,
  };
  static const leftOperands = {
    0: GameDefaults.definitionsConditionValueConfigUnused,
    ...gemColors,
  };
  static const rightOperands = {
    0: GameDefaults.definitionsSpellItemEnchantmentConstantsRightOperandsValue0,
    ...gemColors,
  };
  static const gemComparators = {
    2: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue2,
    3: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue1,
    5: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue3,
  };

  /// `ItemModType` values handled by Player::ApplyEnchantment for type 5.
  static const spellItemEnchantmentStatOptions = <int, String>{
    0: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue0,
    1: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue37,
    3: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue3,
    4: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue4,
    5: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue5,
    6: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue6,
    7: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue7,
    12: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentStatOptionsValue12,
    13: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue13,
    14: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue14,
    15: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue15,
    16: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue16,
    17: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue17,
    18: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue18,
    19: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue19,
    20: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue20,
    21: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue21,
    29: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue29,
    30: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue30,
    31: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue31,
    32: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue32,
    35: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue35,
    36: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue36,
    37: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue37,
    38: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue38,
    39: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue39,
    41: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentStatOptionsValue41,
    42: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentStatOptionsValue42,
    43: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentStatOptionsValue43,
    44: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue44,
    45: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue45,
    46: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentStatOptionsValue46,
    47: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue47,
    48: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue48,
  };

  /// `SpellSchools` values consumed by the enchantment resistance branch.
  static const spellItemEnchantmentSchoolOptions = <int, String>{
    0: GameDefaults.definitionsCreatureEnumsDamageSchoolOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue2,
    3: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue3,
    4: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue4,
    5: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue5,
    6: GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue6,
  };

  static const spellItemEnchantmentFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults
          .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults
          .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults
          .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      GameDefaults
          .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentFlagOptionsValue8,
    ),
  ];

  /// AzerothCore `ItemEnchantmentType` used by SpellItemEnchantment.dbc.
  static const spellItemEnchantmentEffectTypeOptions = <int, String>{
    0: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue0,
    1: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue1,
    2: GameDefaults.definitionsSpellEnumsSpellEffectOptionsValue58,
    3: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue3,
    4: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue4,
    5: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue5,
    6: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue6,
    7: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue7,
    8: GameDefaults
        .definitionsSpellItemEnchantmentConstantsSpellItemEnchantmentEffectTypeOptionsValue8,
  };

  static IntegerFieldEditor effectArgEditor(int effect) => switch (effect) {
    1 || 3 || 7 => IntegerFieldEditor.reference,
    4 || 5 => IntegerFieldEditor.enumValue,
    _ => IntegerFieldEditor.number,
  };
}
