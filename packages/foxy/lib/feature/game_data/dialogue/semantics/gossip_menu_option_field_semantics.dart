import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

abstract final class GossipMenuOptionFieldSemantics {
  static List<ColumnSemanticBranch> actionMenuId(List<String> dependsOn) {
    final [type, menu] = dependsOn;
    return [
      ColumnSemanticBranch(
        label: '未指定目标',
        when: [ColumnSemanticCondition.equals(menu, 0)],
        semantics: const ColumnSemantics.number(label: '未指定目标'),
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
              label: '目标菜单',
              reference: ColumnReference(
                table: 'gossip_menu',
                column: 'MenuID',
              ),
            ),
            GossipActionTarget.vendorList => const ColumnSemantics.reference(
              label: '商品列表',
              reference: ColumnReference(table: 'npc_vendor', column: 'entry'),
            ),
            GossipActionTarget.parameter => const ColumnSemantics.number(
              label: '动作参数',
            ),
          },
        ),
    ];
  }

  static List<ColumnSemanticBranch> menuId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '默认选项组',
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(label: '默认选项组'),
      ),
      ColumnSemanticBranch(
        label: '所属菜单组',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '所属菜单组',
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
    ];
  }
}
