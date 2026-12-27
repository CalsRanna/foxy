import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

/// Trainer::IsTrainerValidForPlayer checks a zero requirement before the type.
abstract final class TrainerFieldSemantics {
  static List<ColumnSemanticBranch> requirement(List<String> dependsOn) {
    final [type, requirement] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: '无学习要求',
        when: [ColumnSemanticCondition.equals(requirement, 0)],
        semantics: const ColumnSemantics.number(
          label: '学习要求',
          specialValues: {0: '无'},
        ),
      ),
      for (final entry in TrainerConstants.trainerTypeOptions.entries)
        ColumnSemanticBranch(
          label: entry.value,
          when: [
            ColumnSemanticCondition.equals(type, entry.key),
            ColumnSemanticCondition.greaterThan(requirement, 0),
          ],
          semantics: switch (entry.key) {
            0 || 3 => const ColumnSemantics.enumValues(
              label: '职业要求',
              values: TrainerConstants.trainerClassRequirementOptions,
            ),
            1 => const ColumnSemantics.enumValues(
              label: '种族要求',
              values: TrainerConstants.trainerRaceRequirementOptions,
            ),
            2 => const ColumnSemantics.reference(
              label: '前置法术',
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
            _ => const ColumnSemantics.number(label: '学习要求'),
          },
        ),
    ];
  }
}
