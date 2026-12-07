import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

/// Adapts `DisableConstants` per-`sourceType` `entry` and `flags` meanings to
/// conditional agent semantics.
abstract final class DisableAgentFieldSemantics {
  static List<ColumnSemanticBranch> entry(List<String> dependsOn) {
    final typeColumn = dependsOn.single;
    return DisableConstants.sourceTypes.entries
        .map(
          (entry) => ColumnSemanticBranch(
            label: entry.value,
            when: [ColumnSemanticCondition.equals(typeColumn, entry.key)],
            semantics: _entrySemantics(entry.key),
          ),
        )
        .toList();
  }

  static List<ColumnSemanticBranch> flags(List<String> dependsOn) {
    final typeColumn = dependsOn.single;
    return DisableConstants.sourceTypes.entries.map((entry) {
      final items = DisableConstants.flagsForSourceType(entry.key);
      return ColumnSemanticBranch(
        label: entry.value,
        when: [ColumnSemanticCondition.equals(typeColumn, entry.key)],
        semantics: items.isEmpty
            ? const ColumnSemantics.unused(label: '未使用')
            : ColumnSemantics.flags(
                label: '${entry.value}禁用标志',
                flags: items
                    .map(
                      (flag) =>
                          ColumnFlag(value: flag.value, label: flag.label),
                    )
                    .toList(),
              ),
      );
    }).toList();
  }

  static ColumnSemantics _entrySemantics(int sourceType) =>
      switch (sourceType) {
        0 => const ColumnSemantics.reference(
          label: '法术 ID',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
        1 => const ColumnSemantics.reference(
          label: '任务 ID',
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
        2 || 6 || 8 => const ColumnSemantics.reference(
          label: '地图 ID',
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
        3 => const ColumnSemantics.number(label: '战场 ID'),
        4 => const ColumnSemantics.reference(
          label: '成就条件 ID',
          reference: ColumnReference(
            table: 'foxy.dbc_achievement_criteria',
            column: 'ID',
          ),
        ),
        5 => const ColumnSemantics.number(label: '户外 PVP ID'),
        7 => const ColumnSemantics.reference(
          label: '游戏对象 Entry',
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
        9 => const ColumnSemantics.reference(
          label: '游戏事件 ID',
          reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
        ),
        10 => const ColumnSemantics.reference(
          label: '物品 Entry',
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
        _ => const ColumnSemantics.number(label: '目标 ID'),
      };
}
