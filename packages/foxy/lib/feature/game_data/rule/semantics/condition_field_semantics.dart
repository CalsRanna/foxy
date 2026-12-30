import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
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
      FoxyConstMessages.metadataConditionFieldSemanticsCreatureLoot,
      'creature_loot_template',
      false,
    ),
    (
      2,
      FoxyConstMessages.metadataMenuDisenchantLootTemplateTitle,
      'disenchant_loot_template',
      true,
    ),
    (
      3,
      FoxyConstMessages.metadataMenuFishingLootTemplateTitle,
      'fishing_loot_template',
      true,
    ),
    (
      4,
      FoxyConstMessages.metadataMenuGameObjectLootTemplateTitle,
      'gameobject_loot_template',
      true,
    ),
    (
      5,
      FoxyConstMessages.metadataConditionFieldSemanticsItemLoot,
      'item_loot_template',
      false,
    ),
    (
      6,
      FoxyConstMessages.metadataMenuMailLootTemplateTitle,
      'mail_loot_template',
      true,
    ),
    (
      7,
      FoxyConstMessages.metadataTableDisplayNamesMillingLootTemplate,
      'milling_loot_template',
      false,
    ),
    (
      8,
      FoxyConstMessages.metadataMenuPickpocketingLootTemplateTitle,
      'pickpocketing_loot_template',
      true,
    ),
    (
      9,
      FoxyConstMessages.metadataTableDisplayNamesProspectingLootTemplate,
      'prospecting_loot_template',
      false,
    ),
    (
      10,
      FoxyConstMessages.metadataMenuReferenceLootTemplateTitle,
      'reference_loot_template',
      true,
    ),
    (
      11,
      FoxyConstMessages.metadataMenuSkinningLootTemplateTitle,
      'skinning_loot_template',
      true,
    ),
    (
      12,
      FoxyConstMessages.metadataTableDisplayNamesSpellLootTemplate,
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
                FoxyConstMessages.metadataConditionFieldSemanticsSourceLootItem,
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: FoxyConstMessages
            .metadataConditionFieldSemanticsImplicitSpellTarget,
        when: [ColumnSemanticCondition.equals(typeColumn, 13)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataMenuGossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataConditionFieldSemanticsSourceNpcText,
          reference: ColumnReference(table: 'npc_text', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsCreatureVehicle,
        when: [ColumnSemanticCondition.equals(typeColumn, 16)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceVehicleCreature,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataMenuSpellTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 17)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsQuestAvailable,
        when: [ColumnSemanticCondition.equals(typeColumn, 19)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages.metadataConditionFieldSemanticsSourceTasks,
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages
            .metadataConditionFieldSemanticsSmartaiEventCreature,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 0),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceCreatureTemplate,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyConstMessages.metadataConditionFieldSemanticsSmartaiEventPlayer,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 1),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceObjectTemplate,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataMenuNpcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceVendorItem,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataTableDisplayNamesSpellProc,
        when: [ColumnSemanticCondition.equals(typeColumn, 24)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsCreatureRespawn,
        when: [ColumnSemanticCondition.equals(typeColumn, 29)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyConstMessages.metadataConditionFieldSemanticsObjectVisibility,
        when: [ColumnSemanticCondition.equals(typeColumn, 30)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceGameObject,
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
        label: FoxyConstMessages.metadataMenuGossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataMenuGossipMenuOptionTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 15)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyConstMessages.metadataConditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataConditionFieldSemanticsVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceVehicleCreature,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyConstMessages.metadataMenuNpcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label: FoxyConstMessages
              .metadataConditionFieldSemanticsSourceVendorCreature,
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
                  0: FoxyConstMessages
                      .metadataConditionFieldSemanticsAnyEntryNoJoin,
                }
              : const {},
        ),
      );
    }),
    ColumnSemanticBranch(
      label: FoxyConstMessages
          .metadataConditionFieldSemanticsReferenceConditionTemplate,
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
