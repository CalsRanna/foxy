import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Trainer::IsTrainerValidForPlayer checks a zero requirement before the type.
abstract final class TrainerFieldSemantics {
  static List<ColumnSemanticBranch> requirement(List<String> dependsOn) {
    final [type, requirement] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataCreatureMessages
            .trainerFieldSemanticsNoLearningRequirements,
        when: [ColumnSemanticCondition.equals(requirement, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataCreatureMessages.trainerRequirement,
          specialValues: {
            0: FoxyMetadataCreatureMessages.trainerFieldSemanticsNone,
          },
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
              label: FoxyMetadataCreatureMessages
                  .trainerFieldSemanticsProfessionalRequirements,
              values: TrainerConstants.trainerClassRequirementOptions,
            ),
            1 => const ColumnSemantics.enumValues(
              label: FoxyMetadataCreatureMessages
                  .trainerFieldSemanticsEthnicRequirements,
              values: TrainerConstants.trainerRaceRequirementOptions,
            ),
            2 => const ColumnSemantics.reference(
              label: FoxyMetadataCreatureMessages
                  .trainerFieldSemanticsPremeditation,
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
            _ => const ColumnSemantics.number(
              label: FoxyMetadataCreatureMessages.trainerRequirement,
            ),
          },
        ),
    ];
  }
}
