import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

abstract final class DungeonAccessFieldSemantics {
  static List<ColumnSemanticBranch> requirementId(List<String> dependsOn) => [
    for (final entry in DungeonAccessConstants.requirementTypes.entries)
      ColumnSemanticBranch(
        label: entry.value,
        when: [ColumnSemanticCondition.equals(dependsOn.single, entry.key)],
        semantics: ColumnSemantics.reference(
          label: entry.value,
          reference: switch (entry.key) {
            0 => const ColumnReference(
              table: 'foxy.dbc_achievement',
              column: 'ID',
            ),
            1 => const ColumnReference(table: 'quest_template', column: 'ID'),
            2 => const ColumnReference(table: 'item_template', column: 'entry'),
            _ => throw StateError('Unknown dungeon access requirement type'),
          },
        ),
      ),
  ];
}
