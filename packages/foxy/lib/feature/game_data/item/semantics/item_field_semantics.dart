import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

abstract final class ItemFieldSemantics {
  static List<ColumnSemanticBranch> mapId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '不限地图',
        when: [ColumnSemanticCondition.equals(column, 0)],
        semantics: const ColumnSemantics.number(
          label: '限定地图',
          specialValues: {0: '不限地图'},
        ),
      ),
      ColumnSemanticBranch(
        label: '指定地图',
        when: [ColumnSemanticCondition.greaterThan(column, 0)],
        semantics: const ColumnSemantics.reference(
          label: '限定地图',
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> subclass(List<String> dependsOn) {
    final classColumn = dependsOn.single;
    return [
      for (final entry in ItemEnums.itemClassOptions.entries)
        ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(classColumn, entry.key)],
          semantics: ColumnSemantics.enumValues(
            label: '${entry.value}子类别',
            values: ItemConstants.itemSubclassOptions(entry.key),
          ),
        ),
    ];
  }
}
