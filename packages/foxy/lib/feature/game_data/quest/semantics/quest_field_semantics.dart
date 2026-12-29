import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Conditional semantics for signed polymorphic columns on `quest_template`.
abstract final class QuestFieldSemantics {
  /// Positive `QuestSortID` references `foxy.dbc_area_table.ID`; negative values
  /// reference `-foxy.dbc_quest_sort.ID`.
  static List<ColumnSemanticBranch> questSortId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataQuestFieldSemanticsPositiveRegional,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataQuestFieldSemanticsOrganisation,
          reference: ColumnReference(
            table: 'foxy.dbc_area_table',
            column: 'ID',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyDefaults.metadataQuestFieldSemanticsNegativeTaskClassification,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataMenuQuestSortTitle,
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
        label: FoxyDefaults
            .metadataQuestFieldSemanticsPositiveKillInteractiveOrganisms,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataQuestFieldSemanticsNeedingOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataQuestFieldSemanticsNegativeNumberInteractiveGameObject,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataQuestFieldSemanticsDemandGameObjects,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
    ];
  }
}
