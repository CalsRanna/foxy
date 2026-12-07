import 'package:foxy_agent/foxy_agent.dart';

/// Conditional semantics for `*_loot_template.Item`.
///
/// When `Reference == 0`, `Item` references `item_template.entry`.
/// When `Reference > 0`, `Item` is only a slot/placeholder identifier while
/// `Reference` points to `reference_loot_template.Entry`.
abstract final class LootAgentFieldSemantics {
  static List<ColumnSemanticBranch> item(List<String> dependsOn) {
    final referenceColumn = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '直接掉落物品（Reference = 0）',
        when: [ColumnSemanticCondition.equals(referenceColumn, 0)],
        semantics: const ColumnSemantics.reference(
          label: '物品',
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: '引用掉落槽位（Reference > 0，非物品 ID）',
        when: [ColumnSemanticCondition.greaterThan(referenceColumn, 0)],
        semantics: const ColumnSemantics.number(
          label: '引用掉落槽位标识（实际物品来自 reference_loot_template）',
        ),
      ),
    ];
  }
}
