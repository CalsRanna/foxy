import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

abstract final class AchievementFieldSemantics {
  /// Asset_ID is the first member of the AchievementCriteriaEntry union.
  static List<ColumnSemanticBranch> asset(List<String> dependsOn) => [
    for (final type
        in AchievementConstants.achievementCriteriaTypeOptions.entries)
      if (_assetMeaning(type.key) case final meaning?)
        ColumnSemanticBranch(
          label: type.value,
          when: [ColumnSemanticCondition.equals(dependsOn.single, type.key)],
          semantics: meaning,
        ),
  ];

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

  static ColumnSemantics? _assetMeaning(int type) => switch (type) {
    0 || 20 => const ColumnSemantics.reference(
      label: '生物模板',
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    1 || 15 || 16 || 32 || 33 => const ColumnSemantics.reference(
      label: '地图',
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    7 || 40 || 75 || 112 => const ColumnSemantics.reference(
      label: '技能系',
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    8 => const ColumnSemantics.reference(
      label: '关联成就',
      reference: ColumnReference(table: 'foxy.dbc_achievement', column: 'ID'),
    ),
    11 || 31 => const ColumnSemantics.reference(
      label: '区域',
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    27 => const ColumnSemantics.reference(
      label: '任务',
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    28 || 29 || 34 || 69 || 110 => const ColumnSemantics.reference(
      label: '法术',
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    36 || 41 || 42 || 57 => const ColumnSemantics.reference(
      label: '物品',
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    46 => const ColumnSemantics.reference(
      label: '阵营',
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    68 || 72 => const ColumnSemantics.reference(
      label: '游戏对象模板',
      reference: ColumnReference(table: 'gameobject_template', column: 'entry'),
    ),
    5 ||
    9 ||
    10 ||
    14 ||
    24 ||
    37 ||
    45 ||
    47 ||
    48 ||
    55 ||
    62 ||
    67 ||
    70 ||
    76 ||
    113 => const ColumnSemantics.unused(label: '未使用'),
    18 => const ColumnSemantics.number(label: '副本人数限制'),
    30 => const ColumnSemantics.number(label: '战场目标 ID'),
    38 || 39 => const ColumnSemantics.number(label: '竞技场队伍人数'),
    49 => const ColumnSemantics.number(label: '装备栏位'),
    50 || 51 => const ColumnSemantics.number(label: '掷骰点数'),
    _ => null,
  };
}
