import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class GossipMenuOptionFieldSemantics {
  static List<ColumnSemanticBranch> actionMenuId(List<String> dependsOn) {
    final [type, menu] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: FoxyConstMessages
            .metadataGossipMenuOptionFieldSemanticsNoTargetSpecified,
        when: [ColumnSemanticCondition.equals(menu, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyConstMessages
              .metadataGossipMenuOptionFieldSemanticsNoTargetSpecified,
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
              label: FoxyConstMessages
                  .metadataGossipMenuOptionFieldSemanticsTargetMenu,
              reference: ColumnReference(
                table: 'gossip_menu',
                column: 'MenuID',
              ),
            ),
            GossipActionTarget.vendorList => const ColumnSemantics.reference(
              label: FoxyConstMessages.metadataCreaturePickerVendorList,
              reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
            ),
            GossipActionTarget.parameter => const ColumnSemantics.number(
              label: FoxyConstMessages
                  .metadataGossipMenuOptionFieldSemanticsActionParameters,
            ),
          },
        ),
    ];
  }

  static List<ColumnSemanticBranch> menuId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: FoxyConstMessages
            .metadataGossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyConstMessages
              .metadataGossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataGossipMenuOptionMenuId,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataGossipMenuOptionMenuId,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
    ];
  }
}
