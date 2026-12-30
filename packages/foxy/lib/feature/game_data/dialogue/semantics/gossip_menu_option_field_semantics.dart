import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

abstract final class GossipMenuOptionFieldSemantics {
  static List<ColumnSemanticBranch> actionMenuId(List<String> dependsOn) {
    final [type, menu] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataMessages
            .gossipMenuOptionFieldSemanticsNoTargetSpecified,
        when: [ColumnSemanticCondition.equals(menu, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataMessages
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
              label:
                  FoxyMetadataMessages.gossipMenuOptionFieldSemanticsTargetMenu,
              reference: ColumnReference(
                table: 'gossip_menu',
                column: 'MenuID',
              ),
            ),
            GossipActionTarget.vendorList => const ColumnSemantics.reference(
              label: FoxyMetadataMessages.creaturePickerVendorList,
              reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
            ),
            GossipActionTarget.parameter => const ColumnSemantics.number(
              label: FoxyMetadataMessages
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
        label: FoxyMetadataMessages
            .gossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: FoxyMetadataMessages
              .gossipMenuOptionFieldSemanticsDefaultOptionsGroup,
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMessages.gossipMenuOptionMenuId,
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataMessages.gossipMenuOptionMenuId,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
    ];
  }
}
