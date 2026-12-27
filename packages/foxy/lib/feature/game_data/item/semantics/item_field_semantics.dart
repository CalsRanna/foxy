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

  static List<ColumnSemanticBranch> secondTrigger(List<String> dependsOn) =>
      _triggers(dependsOn.single, secondSlot: true);

  /// The learning format reserves slots 3..5. Zero and -1 are not spell IDs.
  static List<ColumnSemanticBranch> spell(List<String> dependsOn) {
    final id = dependsOn.last;
    final first = dependsOn.length == 2 ? dependsOn.first : null;
    final active = first == null
        ? const <ColumnSemanticCondition>[]
        : _ordinary(first);
    return [
      if (first != null)
        for (final spell in ItemEnums.learningSpellIds)
          ColumnSemanticBranch(
            label: '学习格式',
            when: [ColumnSemanticCondition.equals(first, spell)],
            semantics: const ColumnSemantics.unused(label: '未使用'),
          ),
      ColumnSemanticBranch(
        label: '无引用',
        when: [...active, ColumnSemanticCondition.lessThan(id, 1)],
        semantics: const ColumnSemantics.number(
          label: '法术编号',
          specialValues: {0: '无', -1: '跳过法术查找'},
        ),
      ),
      ColumnSemanticBranch(
        label: '附带法术',
        when: [...active, ColumnSemanticCondition.greaterThan(id, 0)],
        semantics: const ColumnSemantics.reference(
          label: '法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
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

  static List<ColumnSemanticBranch> trigger(List<String> dependsOn) =>
      _triggers(dependsOn.single, secondSlot: false);

  static List<ColumnSemanticCondition> _ordinary(String column) => [
    for (final id in ItemEnums.learningSpellIds)
      ColumnSemanticCondition.notEquals(column, id),
  ];

  static List<ColumnSemanticBranch> _triggers(
    String first, {
    required bool secondSlot,
  }) {
    ColumnSemantics options(bool learning) => ColumnSemantics.enumValues(
      label: '触发类型',
      values: ItemEnums.spellTriggers(
        learning: learning,
        secondSlot: secondSlot,
      ),
    );
    return [
      ColumnSemanticBranch(
        label: '普通格式',
        when: _ordinary(first),
        semantics: options(false),
      ),
      for (final id in ItemEnums.learningSpellIds)
        ColumnSemanticBranch(
          label: '学习格式',
          when: [ColumnSemanticCondition.equals(first, id)],
          semantics: options(true),
        ),
    ];
  }
}
