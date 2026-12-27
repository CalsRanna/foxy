import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

/// An effect argument belongs only to the effect in its own slot.
abstract final class SpellItemEnchantmentFieldSemantics {
  static const _unused = ColumnSemantics.unused(label: '未使用');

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
              label: '法术',
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
            IntegerFieldEditor.enumValue when entry.key == 4 =>
              const ColumnSemantics.enumValues(
                label: '抗性系别',
                values: SpellItemEnchantmentConstants
                    .spellItemEnchantmentSchoolOptions,
              ),
            IntegerFieldEditor.enumValue when entry.key == 5 =>
              const ColumnSemantics.enumValues(
                label: '附魔属性',
                values: SpellItemEnchantmentConstants
                    .spellItemEnchantmentStatOptions,
              ),
            _ => const ColumnSemantics.number(label: '附魔参数'),
          },
        ),
    ];
  }

  static List<ColumnSemanticBranch> comparator(List<String> dependsOn) =>
      _forColor(
        dependsOn.single,
        const ColumnSemantics.enumValues(
          label: '比较运算',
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
              ? const ColumnSemantics.number(label: '固定宝石数量')
              : _unused,
        ),
    ];
  }

  static List<ColumnSemanticBranch> rightOperand(List<String> dependsOn) =>
      _forColor(
        dependsOn.single,
        const ColumnSemantics.enumValues(
          label: '右侧比较项',
          values: SpellItemEnchantmentConstants.rightOperands,
        ),
      );

  static List<ColumnSemanticCondition> _active(String left) => [
    ColumnSemanticCondition.greaterThan(left, 0),
    ColumnSemanticCondition.lessThan(left, 5),
  ];

  static ColumnSemanticBranch _disabled(String left) => ColumnSemanticBranch(
    label: '未使用',
    when: [ColumnSemanticCondition.equals(left, 0)],
    semantics: _unused,
  );

  static List<ColumnSemanticBranch> _forColor(
    String left,
    ColumnSemantics meaning,
  ) => [
    _disabled(left),
    ColumnSemanticBranch(
      label: '比较宝石数量',
      when: _active(left),
      semantics: meaning,
    ),
  ];
}
