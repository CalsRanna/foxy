import 'package:foxy_agent/foxy_agent.dart';

/// Conditional semantics for `spell_group.spell_id`.
///
/// Positive values reference `foxy.dbc_spell.ID`; negative values reference a
/// nested subgroup (`-spell_group_stack_rules.group_id`).
abstract final class SpellGroupAgentFieldSemantics {
  static List<ColumnSemanticBranch> spellId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '正数：法术成员',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '负数：嵌套子组',
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '子法术组',
          reference: ColumnReference(
            table: 'spell_group_stack_rules',
            column: 'group_id',
          ),
        ),
      ),
    ];
  }
}
