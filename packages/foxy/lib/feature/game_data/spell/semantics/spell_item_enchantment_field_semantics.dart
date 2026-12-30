import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// An effect argument belongs only to the effect in its own slot.
abstract final class SpellItemEnchantmentFieldSemantics {
  static const _unused = ColumnSemantics.unused(
    label: FoxyConstMessages.metadataItemSetItemId10SpecialValues,
  );

  static List<ColumnSemanticBranch> argument(List<String> dependsOn) {
    final type = dependsOn.single;
    return [
      for (final entry
          in SpellItemEnchantmentConstants
              .spellItemEnchantmentEffectTypeOptions
              .entries)
        ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(type, entry.key)],
          semantics: switch (SpellItemEnchantmentConstants.effectArgEditor(
            entry.key,
          )) {
            IntegerFieldEditor.reference => const ColumnSemantics.reference(
              label: FoxyConstMessages.metadataMenuSpellTitle,
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
            IntegerFieldEditor.enumValue when entry.key == 4 =>
              const ColumnSemantics.enumValues(
                label: FoxyConstMessages
                    .metadataSpellItemEnchantmentFieldSemanticsResistanceSchool,
                values: SpellItemEnchantmentConstants
                    .spellItemEnchantmentSchoolOptions,
              ),
            IntegerFieldEditor.enumValue when entry.key == 5 =>
              const ColumnSemantics.enumValues(
                label: FoxyConstMessages
                    .metadataSpellItemEnchantmentFieldSemanticsEnchantmentStat,
                values: SpellItemEnchantmentConstants
                    .spellItemEnchantmentStatOptions,
              ),
            _ => const ColumnSemantics.number(
              label: FoxyConstMessages
                  .metadataSpellItemEnchantmentFieldSemanticsEnchantmentParameter,
            ),
          },
        ),
    ];
  }

  static List<ColumnSemanticBranch> comparator(List<String> dependsOn) =>
      _forColor(
        dependsOn.single,
        const ColumnSemantics.enumValues(
          label: FoxyConstMessages
              .metadataSpellItemEnchantmentFieldSemanticsComparisonOperator,
          values: SpellItemEnchantmentConstants.gemComparators,
        ),
      );

  static List<ColumnSemanticBranch> quantity(List<String> dependsOn) {
    final [left, right] = dependsOn;
    return [
      _disabled(left),
      for (final type in SpellItemEnchantmentConstants.rightOperands.entries)
        ColumnSemanticBranch(
          label: type.value,
          when: [
            ..._active(left),
            ColumnSemanticCondition.equals(right, type.key),
          ],
          semantics: type.key == 0
              ? const ColumnSemantics.number(
                  label: FoxyConstMessages
                      .metadataSpellItemEnchantmentFieldSemanticsFixedGemCount,
                )
              : _unused,
        ),
    ];
  }

  static List<ColumnSemanticBranch> rightOperand(List<String> dependsOn) =>
      _forColor(
        dependsOn.single,
        const ColumnSemantics.enumValues(
          label: FoxyConstMessages
              .metadataSpellItemEnchantmentFieldSemanticsRightOperand,
          values: SpellItemEnchantmentConstants.rightOperands,
        ),
      );

  static List<ColumnSemanticCondition> _active(String left) => [
    ColumnSemanticCondition.greaterThan(left, 0),
    ColumnSemanticCondition.lessThan(left, 5),
  ];

  static ColumnSemanticBranch _disabled(String left) => ColumnSemanticBranch(
    label: FoxyConstMessages.metadataItemSetItemId10SpecialValues,
    when: [ColumnSemanticCondition.equals(left, 0)],
    semantics: _unused,
  );

  static List<ColumnSemanticBranch> _forColor(
    String left,
    ColumnSemantics meaning,
  ) => [
    _disabled(left),
    ColumnSemanticBranch(
      label: FoxyConstMessages
          .metadataSpellItemEnchantmentFieldSemanticsCompareGemCounts,
      when: _active(left),
      semantics: meaning,
    ),
  ];
}
