import 'package:foxy/feature/game_data/spell/semantics/spell_item_enchantment_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_item_enchantment_condition_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_spell_item_enchantment_condition')
class SpellItemEnchantmentConditionEntity
    with _SpellItemEnchantmentConditionEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionLtOperandType0,
    values: SpellItemEnchantmentConstants.leftOperands,
  )
  @FoxyFullField('Lt_operandType0')
  final int ltOperandType0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionLtOperandType1,
    values: SpellItemEnchantmentConstants.leftOperands,
  )
  @FoxyFullField('Lt_operandType1')
  final int ltOperandType1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionLtOperandType2,
    values: SpellItemEnchantmentConstants.leftOperands,
  )
  @FoxyFullField('Lt_operandType2')
  final int ltOperandType2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionLtOperandType3,
    values: SpellItemEnchantmentConstants.leftOperands,
  )
  @FoxyFullField('Lt_operandType3')
  final int ltOperandType3;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionLtOperandType4,
    values: SpellItemEnchantmentConstants.leftOperands,
  )
  @FoxyFullField('Lt_operandType4')
  final int ltOperandType4;

  @FoxyFullField('Lt_operand0')
  final int ltOperand0;

  @FoxyFullField('Lt_operand1')
  final int ltOperand1;

  @FoxyFullField('Lt_operand2')
  final int ltOperand2;

  @FoxyFullField('Lt_operand3')
  final int ltOperand3;

  @FoxyFullField('Lt_operand4')
  final int ltOperand4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionOperator0,
    dependsOn: ['ltOperandType0'],
    branches: SpellItemEnchantmentFieldSemantics.comparator,
  )
  @FoxyFullField('Operator0')
  final int operator0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionOperator1,
    dependsOn: ['ltOperandType1'],
    branches: SpellItemEnchantmentFieldSemantics.comparator,
  )
  @FoxyFullField('Operator1')
  final int operator1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionOperator2,
    dependsOn: ['ltOperandType2'],
    branches: SpellItemEnchantmentFieldSemantics.comparator,
  )
  @FoxyFullField('Operator2')
  final int operator2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionOperator3,
    dependsOn: ['ltOperandType3'],
    branches: SpellItemEnchantmentFieldSemantics.comparator,
  )
  @FoxyFullField('Operator3')
  final int operator3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionOperator4,
    dependsOn: ['ltOperandType4'],
    branches: SpellItemEnchantmentFieldSemantics.comparator,
  )
  @FoxyFullField('Operator4')
  final int operator4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperandType0,
    dependsOn: ['ltOperandType0'],
    branches: SpellItemEnchantmentFieldSemantics.rightOperand,
  )
  @FoxyFullField('Rt_operandType0')
  final int rtOperandType0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperandType1,
    dependsOn: ['ltOperandType1'],
    branches: SpellItemEnchantmentFieldSemantics.rightOperand,
  )
  @FoxyFullField('Rt_operandType1')
  final int rtOperandType1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperandType2,
    dependsOn: ['ltOperandType2'],
    branches: SpellItemEnchantmentFieldSemantics.rightOperand,
  )
  @FoxyFullField('Rt_operandType2')
  final int rtOperandType2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperandType3,
    dependsOn: ['ltOperandType3'],
    branches: SpellItemEnchantmentFieldSemantics.rightOperand,
  )
  @FoxyFullField('Rt_operandType3')
  final int rtOperandType3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperandType4,
    dependsOn: ['ltOperandType4'],
    branches: SpellItemEnchantmentFieldSemantics.rightOperand,
  )
  @FoxyFullField('Rt_operandType4')
  final int rtOperandType4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperand0,
    dependsOn: ['ltOperandType0', 'rtOperandType0'],
    branches: SpellItemEnchantmentFieldSemantics.quantity,
  )
  @FoxyFullField('Rt_operand0')
  final int rtOperand0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperand1,
    dependsOn: ['ltOperandType1', 'rtOperandType1'],
    branches: SpellItemEnchantmentFieldSemantics.quantity,
  )
  @FoxyFullField('Rt_operand1')
  final int rtOperand1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperand2,
    dependsOn: ['ltOperandType2', 'rtOperandType2'],
    branches: SpellItemEnchantmentFieldSemantics.quantity,
  )
  @FoxyFullField('Rt_operand2')
  final int rtOperand2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperand3,
    dependsOn: ['ltOperandType3', 'rtOperandType3'],
    branches: SpellItemEnchantmentFieldSemantics.quantity,
  )
  @FoxyFullField('Rt_operand3')
  final int rtOperand3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellItemEnchantmentConditionRtOperand4,
    dependsOn: ['ltOperandType4', 'rtOperandType4'],
    branches: SpellItemEnchantmentFieldSemantics.quantity,
  )
  @FoxyFullField('Rt_operand4')
  final int rtOperand4;

  @FoxyFullField('Logic0')
  final int logic0;

  @FoxyFullField('Logic1')
  final int logic1;

  @FoxyFullField('Logic2')
  final int logic2;

  @FoxyFullField('Logic3')
  final int logic3;

  @FoxyFullField('Logic4')
  final int logic4;

  const SpellItemEnchantmentConditionEntity({
    this.id = 0,
    this.ltOperandType0 = 0,
    this.ltOperandType1 = 0,
    this.ltOperandType2 = 0,
    this.ltOperandType3 = 0,
    this.ltOperandType4 = 0,
    this.ltOperand0 = 0,
    this.ltOperand1 = 0,
    this.ltOperand2 = 0,
    this.ltOperand3 = 0,
    this.ltOperand4 = 0,
    this.operator0 = 0,
    this.operator1 = 0,
    this.operator2 = 0,
    this.operator3 = 0,
    this.operator4 = 0,
    this.rtOperandType0 = 0,
    this.rtOperandType1 = 0,
    this.rtOperandType2 = 0,
    this.rtOperandType3 = 0,
    this.rtOperandType4 = 0,
    this.rtOperand0 = 0,
    this.rtOperand1 = 0,
    this.rtOperand2 = 0,
    this.rtOperand3 = 0,
    this.rtOperand4 = 0,
    this.logic0 = 0,
    this.logic1 = 0,
    this.logic2 = 0,
    this.logic3 = 0,
    this.logic4 = 0,
  });

  factory SpellItemEnchantmentConditionEntity.fromJson(
    Map<String, dynamic> json,
  ) => _SpellItemEnchantmentConditionEntityMixin.fromJson(json);
}
