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

  static const _lootSourceTables = <(int, String, String)>[
    (
      1,
      FoxyDefaults
          .metadataConditionFieldSemanticsConditionSourceTypeCreatureLootTemplate,
      'creature_loot_template',
    ),
    (
      2,
      FoxyDefaults.metadataMenuDisenchantLootTemplateTitle,
      'disenchant_loot_template',
    ),
    (
      3,
      FoxyDefaults.metadataMenuFishingLootTemplateTitle,
      'fishing_loot_template',
    ),
    (
      4,
      FoxyDefaults.metadataMenuGameObjectLootTemplateTitle,
      'gameobject_loot_template',
    ),
    (
      5,
      FoxyDefaults
          .metadataConditionFieldSemanticsConditionSourceTypeItemLootTemplate,
      'item_loot_template',
    ),
    (6, FoxyDefaults.metadataMenuMailLootTemplateTitle, 'mail_loot_template'),
    (
      7,
      FoxyDefaults.metadataTableDisplayNamesMillingLoot,
      'milling_loot_template',
    ),
    (
      8,
      FoxyDefaults.metadataMenuPickpocketingLootTemplateTitle,
      'pickpocketing_loot_template',
    ),
    (
      9,
      FoxyDefaults.metadataTableDisplayNamesProspectingLoot,
      'prospecting_loot_template',
    ),
    (
      10,
      FoxyDefaults.metadataMenuReferenceLootTemplateTitle,
      'reference_loot_template',
    ),
    (
      11,
      FoxyDefaults.metadataMenuSkinningLootTemplateTitle,
      'skinning_loot_template',
    ),
    (
      12,
      FoxyDefaults.metadataTableDisplayNamesSpellLoot,
      'spell_loot_template',
    ),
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
            label:
                FoxyDefaults.metadataConditionFieldSemanticsDroppedFromSource,
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeSpellImplicitTarget,
        when: [ColumnSemanticCondition.equals(typeColumn, 13)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuGossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceNpcText,
          reference: ColumnReference(table: 'npc_text', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeCreatureTemplateVehicle,
        when: [ColumnSemanticCondition.equals(typeColumn, 16)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults
              .metadataConditionFieldSemanticsSourceCarrierOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuSpellTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 17)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataConditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeQuestAvailable,
        when: [ColumnSemanticCondition.equals(typeColumn, 19)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTasks,
          reference: ColumnReference(table: 'quest_template', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyDefaults.metadataConditionFieldSemanticsSmartaiEventBiological,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 0),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults
              .metadataConditionFieldSemanticsSourceBiologicalTemplate,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataConditionFieldSemanticsSmartaiEventPlayer,
        when: [
          ColumnSemanticCondition.equals(typeColumn, 22),
          ColumnSemanticCondition.equals(sourceIdColumn, 1),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyDefaults.metadataConditionFieldSemanticsSourceObjectTemplate,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuNpcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSalesFromSources,
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      ),
      ColumnSemanticBranch(
        label:
            FoxyDefaults.metadataTableDisplayNamesConditionSourceTypeSpellProc,
        when: [ColumnSemanticCondition.equals(typeColumn, 24)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceTechnique,
          reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeCreatureRespawn,
        when: [ColumnSemanticCondition.equals(typeColumn, 29)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeObjectVisibility,
        when: [ColumnSemanticCondition.equals(typeColumn, 30)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceGameObject,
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
            label:
                label.endsWith(
                  FoxyDefaults.metadataConditionFieldSemanticsIdTemplateId,
                )
                ? FoxyTexts.chinese.shared.conditionFieldSemantics.source(label)
                : FoxyTexts.chinese.shared.conditionFieldSemantics
                      .sourceTemplate(label),
            reference: ColumnReference(table: table, column: 'Entry'),
          ),
        ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuGossipMenuTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 14)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuGossipMenuOptionTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 15)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceDialogueMenu,
          reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataConditionFieldSemanticsSpellclick,
        when: [ColumnSemanticCondition.equals(typeColumn, 18)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults.metadataConditionFieldSemanticsSourceOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults
            .metadataConditionFieldSemanticsConditionSourceTypeVehicleSpell,
        when: [ColumnSemanticCondition.equals(typeColumn, 21)],
        semantics: const ColumnSemantics.reference(
          label: FoxyDefaults
              .metadataConditionFieldSemanticsSourceCarrierOrganisms,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyDefaults.metadataMenuNpcVendorTitle,
        when: [ColumnSemanticCondition.equals(typeColumn, 23)],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyDefaults.metadataConditionFieldSemanticsSourceMerchantBiology,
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
                  0: FoxyDefaults
                      .metadataConditionFieldSemanticsNoObjectEntriesRestrictedNoList,
                }
              : const {},
        ),
      );
    }),
    ColumnSemanticBranch(
      label: FoxyDefaults.metadataConditionFieldSemanticsQuoteConditionTemplate,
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
