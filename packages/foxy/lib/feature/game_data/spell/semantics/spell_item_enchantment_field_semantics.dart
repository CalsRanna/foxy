import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

/// An effect argument belongs only to the effect in its own slot.
abstract final class SpellItemEnchantmentFieldSemantics {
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
}
