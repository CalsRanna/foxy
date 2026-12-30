import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Conditional semantics for `*_loot_template.Item`.
///
/// When `Reference == 0`, `Item` references `item_template.entry`.
/// When `Reference > 0`, `Item` is only a slot/placeholder identifier while
/// `Reference` points to `reference_loot_template.Entry`.
abstract final class LootFieldSemantics {
  static List<ColumnSemanticBranch> item(List<String> dependsOn) {
    final referenceColumn = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataLootFieldSemanticsDirectItemDrop,
        when: [ColumnSemanticCondition.equals(referenceColumn, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataCreatureQuestItemItemId,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataLootFieldSemanticsReferenceLootSlot,
        when: [ColumnSemanticCondition.greaterThan(referenceColumn, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyConstMessages.metadataLootFieldSemanticsReferenceLootRow,
        ),
      ),
    ];
  }
}
