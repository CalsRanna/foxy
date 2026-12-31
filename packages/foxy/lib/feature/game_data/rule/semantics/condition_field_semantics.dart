import 'package:foxy/feature/game_data/semantics/integer_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Adapts the condition editor's shared parameter specs to column semantics.
abstract final class ConditionFieldSemantics {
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

  static const _lootSourceTables = <(int, FoxyMessage, String, bool)>[
    (
      1,
      FoxyMetadataRuleMessages.conditionFieldSemanticsCreatureLoot,
      'creature_loot_template',
      false,
    ),
    (
      2,
      FoxyMetadataMenuMessages.disenchantLootTemplateTitle,
      'disenchant_loot_template',
      true,
    ),
    (
      3,
      FoxyMetadataMenuMessages.fishingLootTemplateTitle,
      'fishing_loot_template',
      true,
    ),
    (
      4,
      FoxyMetadataMenuMessages.gameObjectLootTemplateTitle,
      'gameobject_loot_template',
      true,
    ),
    (
      5,
      FoxyMetadataRuleMessages.conditionFieldSemanticsItemLoot,
      'item_loot_template',
      false,
    ),
    (
      6,
      FoxyMetadataMenuMessages.mailLootTemplateTitle,
      'mail_loot_template',
      true,
    ),
    (
      7,
      FoxyMetadataTableMessages.millingLootTemplate,
      'milling_loot_template',
      false,
    ),
    (
      8,
      FoxyMetadataMenuMessages.pickpocketingLootTemplateTitle,
      'pickpocketing_loot_template',
      true,
    ),
    (
      9,
      FoxyMetadataTableMessages.prospectingLootTemplate,
      'prospecting_loot_template',
      false,
    ),
    (
      10,
      FoxyMetadataMenuMessages.referenceLootTemplateTitle,
      'reference_loot_template',
      true,
    ),
    (
      11,
      FoxyMetadataMenuMessages.skinningLootTemplateTitle,
      'skinning_loot_template',
      true,
    ),
    (
      12,
      FoxyMetadataTableMessages.spellLootTemplate,
      'spell_loot_template',
      false,
    ),
  ];

  static List<ColumnSemanticBranch> sourceEntry(List<String> dependsOn) {
    final typeColumn = dependsOn[0];
    final sourceIdColumn = dependsOn[1];
    final entryColumn = dependsOn[2];
    return [
      for (final (type, label, _, _) in _lootSourceTables)
        ColumnSemanticBranch(
          label: label,
          when: [ColumnSemanticCondition.equals(typeColumn, type)],
          semantics: const ColumnSemantics.reference(
            label:
                FoxyMetadataRuleMessages.conditionFieldSemanticsSourceLootItem,
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        ),
      ColumnSemanticBranch(
        label:
            FoxyMetadataRuleMessages.conditionFieldSemanticsImplicitSpellTarget,
        when: [ColumnSemanticCondition.equals(typeColumn, 13)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.gossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.conditionFieldSemanticsSourceNpcText,
          reference: ColumnReference(table: 'npc_text', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsCreatureVehicle,
        when: [ColumnSemanticCondition.equals(typeColumn, 16)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceVehicleCreature,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.spellTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 17)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsQuestAvailable,
        when: [ColumnSemanticCondition.equals(typeColumn, 19)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTasks,
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages
            .conditionFieldSemanticsSmartaiEventCreature,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 0),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceCreatureTemplate,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyMetadataRuleMessages.conditionFieldSemanticsSmartaiEventPlayer,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 1),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceObjectTemplate,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.npcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceVendorItem,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataTableMessages.spellProc,
        when: [ColumnSemanticCondition.equals(typeColumn, 24)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsCreatureRespawn,
        when: [ColumnSemanticCondition.equals(typeColumn, 29)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsObjectVisibility,
        when: [ColumnSemanticCondition.equals(typeColumn, 30)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceGameObject,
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
      for (final (type, label, table, hasTemplateSuffix) in _lootSourceTables)
        ColumnSemanticBranch(
          label: label,
          when: [ColumnSemanticCondition.equals(typeColumn, type)],
          semantics: ColumnSemantics.reference(
            label: hasTemplateSuffix
                ? FoxyTexts.msg.shared.conditionFieldSemantics.source(label)
                : FoxyTexts.msg.shared.conditionFieldSemantics.sourceTemplate(
                    label,
                  ),
            reference: ColumnReference(table: table, column: 'Entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.gossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.gossipMenuOptionTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 15)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.conditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages.conditionFieldSemanticsVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceVehicleCreature,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataMenuMessages.npcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .conditionFieldSemanticsSourceVendorCreature,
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
              ? const {
                  0: FoxyMetadataRuleMessages
                      .conditionFieldSemanticsAnyEntryNoJoin,
                }
              : const {},
        ),
      );
    }),
    ColumnSemanticBranch(
      label: FoxyMetadataRuleMessages
          .conditionFieldSemanticsReferenceConditionTemplate,
      when: [ColumnSemanticCondition.lessThan(typeColumn, 0)],
      semantics: _meaning(specFor(ConditionValueConfig.forType(-1))),
    ),
  ];

  static ColumnSemantics _meaning(
    IntegerFieldSpec<ConditionValueReference> spec, {
    Map<int, FoxyMessage> specialValues = const {},
  }) => IntegerFieldSemantics.fromSpec(
    spec,
    resolveReference: (reference) => _references[reference],
    isUnused: ConditionValueConfig.isUnused,
    specialValues: specialValues,
  );
}
