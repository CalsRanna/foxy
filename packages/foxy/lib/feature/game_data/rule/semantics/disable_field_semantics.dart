import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Adapts `DisableConstants` per-`sourceType` `entry` and `flags` meanings to
/// conditional column semantics.
abstract final class DisableFieldSemantics {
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
            ? const ColumnSemantics.unused(
                label: FoxyMetadataItemMessages.itemSetItemId10SpecialValues,
              )
            : ColumnSemantics.flags(
                label: FoxyTexts.msg.shared.disableFieldSemantics.disableSign(
                  entry.value,
                ),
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
          label: FoxyMetadataReferenceMessages.pickerSpellId,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
        1 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsQuestId,
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
        2 || 6 || 8 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsMapId,
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
        3 => const ColumnSemantics.number(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsFieldId,
        ),
        4 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsCriterionId,
          reference: ColumnReference(
            table: 'foxy.dbc_achievement_criteria',
            column: 'ID',
          ),
        ),
        5 => const ColumnSemantics.number(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsOutdoorPvpId,
        ),
        7 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsPlaylistEntry,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
        9 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsGameEventId,
          reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
        ),
        10 => const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsEntry,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
        _ => const ColumnSemantics.number(
          label: FoxyMetadataRuleMessages.disableFieldSemanticsObjectiveId,
        ),
      };
}
