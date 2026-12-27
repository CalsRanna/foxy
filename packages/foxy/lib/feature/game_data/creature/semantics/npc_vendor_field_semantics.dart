import 'package:foxy_agent/foxy_agent.dart';

/// Negative items include another vendor's list by its negated entry.
abstract final class NpcVendorFieldSemantics {
  static List<ColumnSemanticBranch> item(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '出售物品',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '物品',
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: '引用商品列表',
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '商品列表',
          reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
        ),
      ),
    ];
  }
}
