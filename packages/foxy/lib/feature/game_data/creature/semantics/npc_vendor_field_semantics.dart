import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Negative items include another vendor's list by its negated entry.
abstract final class NpcVendorFieldSemantics {
  static List<ColumnSemanticBranch> item(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyMsg.metadataNpcVendorFieldSemanticsSaleOfItems,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMsg.metadataCreatureQuestItemItemId,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMsg.metadataNpcVendorFieldSemanticsListOfQuotedCommodities,
        when: [ColumnSemanticCondition.lessThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMsg.metadataCreaturePickerListOfCommodities,
          reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
        ),
      ),
    ];
  }
}
