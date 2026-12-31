import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class GossipMenuOptionFieldSemantics {
  static List<ColumnSemanticBranch> actionMenuId(List<String> dependsOn) {
    final [type, menu] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataDialogueMessages
            .gossipMenuOptionFieldSemanticsNoTargetSpecified,
        when: [ColumnSemanticCondition.equals(menu, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataDialogueMessages
              .gossipMenuOptionFieldSemanticsNoTargetSpecified,
        ),
      ),
      for (final option in GossipMenuOptionConstants.gossipOptionTypes.entries)
        ColumnSemanticBranch(
          label: option.value,
          when: [
            ColumnSemanticCondition.equals(type, option.key),
            ColumnSemanticCondition.greaterThan(menu, 0),
          ],
          semantics: switch (GossipActionTarget.forOptionType(option.key)) {
            GossipActionTarget.menu => const ColumnSemantics.reference(
              label: FoxyMetadataDialogueMessages
                  .gossipMenuOptionFieldSemanticsTargetMenu,
              reference: ColumnReference(
                table: 'gossip_menu',
                column: 'MenuID',
              ),
            ),
            GossipActionTarget.vendorList => const ColumnSemantics.reference(
              label: FoxyMetadataCreatureMessages.pickerVendorList,
              reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
            ),
            GossipActionTarget.parameter => const ColumnSemantics.number(
              label: FoxyMetadataDialogueMessages
                  .gossipMenuOptionFieldSemanticsActionParameters,
            ),
          },
        ),
    ];
  }

  static List<ColumnSemanticBranch> menuId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataDialogueMessages
            .gossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataDialogueMessages
              .gossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataDialogueMessages.gossipMenuOptionMenuId,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataDialogueMessages.gossipMenuOptionMenuId,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
    ];
  }
}
