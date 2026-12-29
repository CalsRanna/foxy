import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Negative items include another vendor's list by its negated entry.
abstract final class NpcVendorFieldSemantics {
  static List<ColumnSemanticBranch> item(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataNpcVendorFieldSemanticsSaleOfItems,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataCreatureQuestItemItemId,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyDefaults.metadataNpcVendorFieldSemanticsListOfQuotedCommodities,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataCreaturePickerListOfCommodities,
          reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
        ),
      ),
    ];
  }
}
