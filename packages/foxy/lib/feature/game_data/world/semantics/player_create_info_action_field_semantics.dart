import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class PlayerCreateInfoActionFieldSemantics {
  static List<ColumnSemanticBranch> action(List<String> dependsOn) {
    final type = dependsOn.single;
    return [
      for (final entry
          in PlayerCreateInfoConstants.playerActionButtonTypeOptions.entries)
        ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(type, entry.key)],
          semantics: switch (entry.key) {
            0 => const ColumnSemantics.reference(
              label: FoxyConstMessages.metadataMenuSpellTitle,
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
            128 => const ColumnSemantics.reference(
              label: FoxyConstMessages.metadataCreatureQuestItemItemId,
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
            _ => ColumnSemantics.number(label: entry.value),
          },
        ),
    ];
  }
}
