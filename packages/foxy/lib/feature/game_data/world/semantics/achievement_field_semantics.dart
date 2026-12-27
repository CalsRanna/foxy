import 'package:foxy_agent/foxy_agent.dart';

abstract final class AchievementFieldSemantics {
  static List<ColumnSemanticBranch> instanceId(List<String> dependsOn) {
    final column = dependsOn.single;
    return [
      ColumnSemanticBranch(
        label: '不限地图',
        when: [ColumnSemanticCondition.equals(column, -1)],
        semantics: const ColumnSemantics.number(
          label: '限制地图',
          specialValues: {-1: '不限地图'},
        ),
      ),
      ColumnSemanticBranch(
        label: '指定地图',
        when: [ColumnSemanticCondition.greaterThan(column, -1)],
        semantics: const ColumnSemantics.reference(
          label: '限制地图',
          reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
        ),
      ),
    ];
  }
}
