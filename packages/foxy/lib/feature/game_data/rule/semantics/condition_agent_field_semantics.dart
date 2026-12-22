import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

/// Adapts the condition editor's shared parameter specs to the agent catalog.
abstract final class ConditionAgentFieldSemantics {
  static const _references = {
    ConditionValueReference.achievement: ColumnReference(
      table: 'foxy.dbc_achievement',
      column: 'ID',
    ),
    ConditionValueReference.area: ColumnReference(
      table: 'foxy.dbc_area_table',
      column: 'ID',
    ),
    ConditionValueReference.creature: ColumnReference(
      table: 'creature_template',
      column: 'entry',
    ),
    ConditionValueReference.faction: ColumnReference(
      table: 'foxy.dbc_faction',
      column: 'ID',
    ),
    ConditionValueReference.gameObject: ColumnReference(
      table: 'gameobject_template',
      column: 'entry',
    ),
    ConditionValueReference.item: ColumnReference(
      table: 'item_template',
      column: 'entry',
    ),
    ConditionValueReference.map: ColumnReference(
      table: 'foxy.dbc_map',
      column: 'ID',
    ),
    ConditionValueReference.quest: ColumnReference(
      table: 'quest_template',
      column: 'ID',
    ),
    ConditionValueReference.skill: ColumnReference(
      table: 'foxy.dbc_skill_line',
      column: 'ID',
    ),
    ConditionValueReference.spell: ColumnReference(
      table: 'foxy.dbc_spell',
      column: 'ID',
    ),
    ConditionValueReference.title: ColumnReference(
      table: 'foxy.dbc_char_titles',
      column: 'ID',
    ),
  };

  static const _lootSourceTables = <(int, String, String)>[
    (1, '生物掉落', 'creature_loot_template'),
    (2, '分解掉落', 'disenchant_loot_template'),
    (3, '钓鱼掉落', 'fishing_loot_template'),
    (4, '游戏对象掉落', 'gameobject_loot_template'),
    (5, '物品掉落', 'item_loot_template'),
    (6, '邮件掉落', 'mail_loot_template'),
    (7, '研磨掉落', 'milling_loot_template'),
    (8, '偷窃掉落', 'pickpocketing_loot_template'),
    (9, '选矿掉落', 'prospecting_loot_template'),
    (10, '引用掉落模板', 'reference_loot_template'),
    (11, '剥皮掉落', 'skinning_loot_template'),
    (12, '法术掉落', 'spell_loot_template'),
  ];

  static List<ColumnSemanticBranch> sourceEntry(List<String> dependsOn) {
    final typeColumn = dependsOn[0];
    final sourceIdColumn = dependsOn[1];
    final entryColumn = dependsOn[2];
    return [
      for (final (type, label, _) in _lootSourceTables)
        ColumnSemanticBranch(
          label: label,
          when: [ColumnSemanticCondition.equals(typeColumn, type)],
          semantics: const ColumnSemantics.reference(
            label: '来源掉落物品',
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: '法术隐式目标',
        when: [ColumnSemanticCondition.equals(typeColumn, 13)],
        semantics: const ColumnSemantics.reference(
          label: '来源法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '对话菜单',
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: '来源 NPC 文本',
          reference: ColumnReference(table: 'npc_text', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '生物载具',
        when: [ColumnSemanticCondition.equals(typeColumn, 16)],
        semantics: const ColumnSemantics.reference(
          label: '来源载具生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: '法术',
        when: [ColumnSemanticCondition.equals(typeColumn, 17)],
        semantics: const ColumnSemantics.reference(
          label: '来源法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '法术点击',
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label: '来源法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '任务可用',
        when: [ColumnSemanticCondition.equals(typeColumn, 19)],
        semantics: const ColumnSemantics.reference(
          label: '来源任务',
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '载具法术',
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: '来源法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: 'SmartAI 事件（生物）',
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 0),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: '来源生物模板',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: 'SmartAI 事件（游戏对象）',
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 1),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: '来源游戏对象模板',
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: 'NPC 商人',
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label: '来源出售物品',
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: '法术触发',
        when: [ColumnSemanticCondition.equals(typeColumn, 24)],
        semantics: const ColumnSemantics.reference(
          label: '来源法术',
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '生物重生',
        when: [ColumnSemanticCondition.equals(typeColumn, 29)],
        semantics: const ColumnSemantics.reference(
          label: '来源生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: '对象可见性',
        when: [ColumnSemanticCondition.equals(typeColumn, 30)],
        semantics: const ColumnSemantics.reference(
          label: '来源游戏对象',
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> sourceGroup(List<String> dependsOn) {
    final typeColumn = dependsOn.single;
    return [
      for (final (type, label, table) in _lootSourceTables)
        ColumnSemanticBranch(
          label: label,
          when: [ColumnSemanticCondition.equals(typeColumn, type)],
          semantics: ColumnSemantics.reference(
            label: label.endsWith('模板') ? '来源$label' : '来源$label模板',
            reference: ColumnReference(table: table, column: 'Entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: '对话菜单',
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: '来源对话菜单',
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '对话选项',
        when: [ColumnSemanticCondition.equals(typeColumn, 15)],
        semantics: const ColumnSemantics.reference(
          label: '来源对话菜单',
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: '法术点击',
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label: '来源生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: '载具法术',
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: '来源载具生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: 'NPC 商人',
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label: '来源商人生物',
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> value1(List<String> dependsOn) =>
      _branches(dependsOn.single, (config) => config.value1);

  static List<ColumnSemanticBranch> value2(List<String> dependsOn) => _branches(
    dependsOn.first,
    (config) => config.value2,
    value1Column: dependsOn[1],
  );

  static List<ColumnSemanticBranch> value3(List<String> dependsOn) =>
      _branches(dependsOn.single, (config) => config.value3);

  static List<ColumnSemanticBranch> _branches(
    String typeColumn,
    IntegerFieldSpec<ConditionValueReference> Function(ConditionValueConfig)
    specFor, {
    String? value1Column,
  }) => [
    ...ConditionValueConfig.parameterContexts(
      forValue2: value1Column != null,
    ).map((context) {
      final (:type, :value1) = context;
      final config = ConditionValueConfig.forType(type, value1: value1 ?? 0);
      return ColumnSemanticBranch(
        label: ConditionTypes.conditionTypeOptions[type]!,
        when: [
          ColumnSemanticCondition.equals(typeColumn, type),
          if (value1 != null)
            ColumnSemanticCondition.equals(value1Column!, value1),
        ],
        semantics: _meaning(
          specFor(config),
          specialValues: type == 31 && value1Column != null
              ? const {0: '不限制对象条目，无需联表'}
              : const {},
        ),
      );
    }),
    ColumnSemanticBranch(
      label: '引用条件模板',
      when: [ColumnSemanticCondition.lessThan(typeColumn, 0)],
      semantics: _meaning(specFor(ConditionValueConfig.forType(-1))),
    ),
  ];

  static ColumnSemantics _meaning(
    IntegerFieldSpec<ConditionValueReference> spec, {
    Map<int, String> specialValues = const {},
  }) => IntegerFieldSemantics.fromSpec(
    spec,
    resolveReference: (reference) => _references[reference],
    isUnused: ConditionValueConfig.isUnused,
    specialValues: specialValues,
  );
}
