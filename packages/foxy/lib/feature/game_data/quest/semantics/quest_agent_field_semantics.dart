import 'package:foxy_agent/foxy_agent.dart';

/// Conditional semantics for signed polymorphic columns on `quest_template`.
abstract final class QuestAgentFieldSemantics {
  /// Positive `QuestSortID` references `foxy.dbc_area_table.ID`; negative values
  /// reference `-foxy.dbc_quest_sort.ID`.
  static List<ColumnSemanticBranch> questSortId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '正数：区域',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '所属区域',
          reference: ColumnReference(
            table: 'foxy.dbc_area_table',
            column: 'ID',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: '负数：任务排序分类',
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '任务分类',
          reference: ColumnReference(
            table: 'foxy.dbc_quest_sort',
            column: 'ID',
          ),
        ),
      ),
    ];
  }

  /// Positive `RequiredNpcOrGo1..4` references `creature_template.entry`;
  /// negative values reference `-gameobject_template.entry`.
  static List<ColumnSemanticBranch> requiredNpcOrGo(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '正数：击杀/交互生物',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '需求生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: '负数：交互游戏对象',
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '需求游戏对象',
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
    ];
  }
}
