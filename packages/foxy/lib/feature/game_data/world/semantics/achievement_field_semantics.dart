import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

abstract final class AchievementFieldSemantics {
  static const _creature = ColumnSemantics.reference(
    label: FoxyDefaults.metadataMenuCreatureTemplateTitle,
    reference: ColumnReference(table: 'creature_template', column: 'entry'),
  );
  static const _map = ColumnSemantics.reference(
    label: FoxyDefaults.metadataCreatureMapId,
    reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
  );
  static const _quest = ColumnSemantics.reference(
    label: FoxyDefaults.metadataCreatureQuestEnderQuest,
    reference: ColumnReference(table: 'quest_template', column: 'ID'),
  );
  static const _spell = ColumnSemantics.reference(
    label: FoxyDefaults.metadataMenuSpellTitle,
    reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
  );
  static const _item = ColumnSemantics.reference(
    label: FoxyDefaults.metadataCreatureQuestItemItemId,
    reference: ColumnReference(table: 'item_template', column: 'entry'),
  );
  static const _unused = ColumnSemantics.unused(
    label: FoxyDefaults.metadataItemSetItemId10SpecialValues,
  );

  /// Asset_ID is the first member of the AchievementCriteriaEntry union.
  static List<ColumnSemanticBranch> asset(List<String> dependsOn) => [
    for (final type
        in AchievementConstants.achievementCriteriaTypeOptions.entries)
      if (_assetMeaning(type.key) case final meaning?)
        ColumnSemanticBranch(
          label: type.value,
          when: [ColumnSemanticCondition.equals(dependsOn.single, type.key)],
          semantics: meaning,
        ),
  ];

  static List<ColumnSemanticBranch> conditionAsset(List<String> dependsOn) => [
    for (final event
        in AchievementConstants.achievementCriteriaConditionOptions.entries)
      if ((switch (event.key) {
            0 || 1 || 4 || 10 => _unused,
            3 => _map,
            9 => _spell,
            _ => null,
          })
          case final meaning?)
        ColumnSemanticBranch(
          label: event.value,
          when: [ColumnSemanticCondition.equals(dependsOn.single, event.key)],
          semantics: meaning,
        ),
  ];

  static List<ColumnSemanticBranch> instanceId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataItemFieldSemanticsUnlimitedMap,
        when: [ColumnSemanticCondition.equals(column, -1)],
        semantics: const ColumnSemantics.number(
          label: FoxyDefaults.metadataAchievementFieldSemanticsRestrictedMap,
          specialValues: {
            -1: FoxyDefaults.metadataItemFieldSemanticsUnlimitedMap,
          },
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataItemFieldSemanticsSpecifiedMap,
        when: [ColumnSemanticCondition.greaterThan(column, -1)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataAchievementFieldSemanticsRestrictedMap,
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> timerAsset(List<String> dependsOn) {
    final [event, seconds] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataAchievementCriteriaTimerTimeSpecialValues,
        when: [ColumnSemanticCondition.equals(seconds, 0)],
        semantics: _unused,
      ),
      for (final type
          in AchievementConstants.achievementCriteriaTimedTypeOptions.entries)
        ColumnSemanticBranch(
          label: type.value,
          when: [
            ColumnSemanticCondition.greaterThan(seconds, 0),
            ColumnSemanticCondition.equals(event, type.key),
          ],
          semantics: switch (type.key) {
            1 => const ColumnSemantics.number(
              label: FoxyDefaults
                  .metadataAchievementFieldSemanticsInternalEventNumber,
            ),
            2 => _quest,
            5 || 6 => _spell,
            7 => _creature,
            9 => _item,
            _ => _unused,
          },
        ),
    ];
  }

  static ColumnSemantics? _assetMeaning(int type) => switch (type) {
    0 || 20 => _creature,
    1 || 15 || 16 || 32 || 33 => _map,
    7 || 40 || 75 || 112 => const ColumnSemantics.reference(
      label: FoxyDefaults.metadataAchievementFieldSemanticsSkillsDepartment,
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    8 => const ColumnSemantics.reference(
      label: FoxyDefaults.metadataAchievementFieldSemanticsLinkedAchievements,
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
    11 || 31 => const ColumnSemantics.reference(
      label: FoxyDefaults.metadataMenuAreaTableTitle,
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    27 => _quest,
    28 || 29 || 34 || 69 || 110 => _spell,
    36 || 41 || 42 || 57 => _item,
    46 => const ColumnSemantics.reference(
      label: FoxyDefaults.metadataMenuDbcFactionTitle,
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    68 || 72 => const ColumnSemantics.reference(
      label: FoxyDefaults.metadataMenuGameObjectTemplateTitle,
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    5 ||
    9 ||
    10 ||
    14 ||
    24 ||
    37 ||
    45 ||
    47 ||
    48 ||
    55 ||
    62 ||
    67 ||
    70 ||
    76 ||
    113 => const ColumnSemantics.unused(
      label: FoxyDefaults.metadataItemSetItemId10SpecialValues,
    ),
    18 => const ColumnSemantics.number(
      label:
          FoxyDefaults.metadataAchievementFieldSemanticsLimitedNumberOfCopies,
    ),
    30 => const ColumnSemantics.number(
      label: FoxyDefaults.metadataAchievementFieldSemanticsFieldTargetId,
    ),
    38 || 39 => const ColumnSemantics.number(
      label:
          FoxyDefaults.metadataAchievementFieldSemanticsNumberOfTeamsInTheArena,
    ),
    49 => const ColumnSemantics.number(
      label: FoxyDefaults.metadataSpellEquippedItemInvTypes,
    ),
    50 || 51 => const ColumnSemantics.number(
      label: FoxyDefaults.metadataAchievementFieldSemanticsNumberOfDice,
    ),
    _ => null,
  };
}
