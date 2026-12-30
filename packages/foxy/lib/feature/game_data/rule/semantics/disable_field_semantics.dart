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
                label: FoxyConstMessages.metadataItemSetItemId10SpecialValues,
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
          label: FoxyConstMessages.metadataReferencePickerSpellId,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
        1 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsQuestId,
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
        2 || 6 || 8 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsMapId,
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
        3 => const ColumnSemantics.number(
          label: FoxyConstMessages.metadataDisableFieldSemanticsFieldId,
        ),
        4 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsCriterionId,
          reference: ColumnReference(
            table: 'foxy.dbc_achievement_criteria',
            column: 'ID',
          ),
        ),
        5 => const ColumnSemantics.number(
          label: FoxyConstMessages.metadataDisableFieldSemanticsOutdoorPvpId,
        ),
        7 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsPlaylistEntry,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
        9 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsGameEventId,
          reference: ColumnReference(table: 'game_event', column: 'eventEntry'),
        ),
        10 => const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataDisableFieldSemanticsEntry,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
        _ => const ColumnSemantics.number(
          label: FoxyConstMessages.metadataDisableFieldSemanticsObjectiveId,
        ),
      };
}
