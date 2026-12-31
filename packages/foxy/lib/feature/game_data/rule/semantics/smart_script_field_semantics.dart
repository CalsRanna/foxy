import 'package:foxy/feature/game_data/semantics/integer_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Adapts `SmartScriptConstants` dynamic event/action/target parameter specs
/// to conditional column semantics.
abstract final class SmartScriptFieldSemantics {
  static List<ColumnSemanticBranch> actionParam1(List<String> dependsOn) {
    final typeColumn = dependsOn[0];
    final param2Column = dependsOn[1];
    final branches = <ColumnSemanticBranch>[];
    for (final entry in SmartScriptConstants.actionTypes.entries) {
      if (entry.key == 18 || entry.key == 19) {
        for (final param2 in const [0, 1]) {
          branches.add(
            ColumnSemanticBranch(
              label: FoxyTexts.msg.shared.smartScriptFieldSemantics.flagAction(
                action: entry.value,
                flag: param2 == 0 ? 'UNIT_FIELD_FLAGS' : 'UNIT_FIELD_FLAGS_2',
              ),
              when: [
                ColumnSemanticCondition.equals(typeColumn, entry.key),
                ColumnSemanticCondition.equals(param2Column, param2),
              ],
              semantics: IntegerFieldSemantics.fromSpec(
                SmartScriptConstants.actionParameterConfig(
                  entry.key,
                  param2: param2,
                ).param1,
                resolveReference: _resolveReference,
                isUnused: SmartScriptConstants.isUnused,
              ),
            ),
          );
        }
        continue;
      }
      branches.add(
        ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(typeColumn, entry.key)],
          semantics: IntegerFieldSemantics.fromSpec(
            SmartScriptConstants.actionParameterConfig(entry.key).param1,
            resolveReference: _resolveReference,
            isUnused: SmartScriptConstants.isUnused,
          ),
        ),
      );
    }
    return branches;
  }

  static List<ColumnSemanticBranch> actionParam2(List<String> dependsOn) =>
      _actionParam(dependsOn.single, 2);

  static List<ColumnSemanticBranch> actionParam3(List<String> dependsOn) =>
      _actionParam(dependsOn.single, 3);

  static List<ColumnSemanticBranch> actionParam4(List<String> dependsOn) =>
      _actionParam(dependsOn.single, 4);

  static List<ColumnSemanticBranch> actionParam5(List<String> dependsOn) =>
      _actionParam(dependsOn.single, 5);

  static List<ColumnSemanticBranch> actionParam6(List<String> dependsOn) =>
      _actionParam(dependsOn.single, 6);

  /// For creatures and game objects, positive keys identify templates and
  /// negative keys identify spawns by their negated GUID.
  static List<ColumnSemanticBranch> entryOrGuid(List<String> dependsOn) {
    final sourceTypeColumn = dependsOn[0];
    final entryColumn = dependsOn[1];
    return [
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages
            .smartScriptFieldSemanticsCreatureTemplateScript,
        when: [
          ColumnSemanticCondition.equals(sourceTypeColumn, 0),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .smartScriptFieldSemanticsCreatureTemplate,
          reference: ColumnReference(
            table: 'creature_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages
            .smartScriptFieldSemanticsGameobjectTemplateScript,
        when: [
          ColumnSemanticCondition.equals(sourceTypeColumn, 1),
          ColumnSemanticCondition.greaterThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label: FoxyMetadataRuleMessages
              .smartScriptFieldSemanticsGameObjectTemplate,
          reference: ColumnReference(
            table: 'gameobject_template',
            column: 'entry',
          ),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages
            .smartScriptFieldSemanticsCreatureInstanceScript,
        when: [
          ColumnSemanticCondition.equals(sourceTypeColumn, 0),
          ColumnSemanticCondition.lessThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.smartScriptFieldSemanticsCreatureSpawn,
          reference: ColumnReference(table: 'creature', column: 'guid'),
        ),
      ),
      ColumnSemanticBranch(
        label: FoxyMetadataRuleMessages
            .smartScriptFieldSemanticsGameobjectInstanceScript,
        when: [
          ColumnSemanticCondition.equals(sourceTypeColumn, 1),
          ColumnSemanticCondition.lessThan(entryColumn, 0),
        ],
        semantics: const ColumnSemantics.reference(
          label:
              FoxyMetadataRuleMessages.smartScriptFieldSemanticsGameObjectSpawn,
          reference: ColumnReference(table: 'gameobject', column: 'guid'),
        ),
      ),
    ];
  }

  static List<ColumnSemanticBranch> eventParam1(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 1);

  static List<ColumnSemanticBranch> eventParam2(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 2);

  static List<ColumnSemanticBranch> eventParam3(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 3);

  static List<ColumnSemanticBranch> eventParam4(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 4);

  static List<ColumnSemanticBranch> eventParam5(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 5);

  static List<ColumnSemanticBranch> eventParam6(List<String> dependsOn) =>
      _eventParam(dependsOn.single, 6);

  static List<ColumnSemanticBranch> targetParam1(List<String> dependsOn) =>
      _targetParam(dependsOn.single, 1);

  static List<ColumnSemanticBranch> targetParam2(List<String> dependsOn) =>
      _targetParam(dependsOn.single, 2);

  static List<ColumnSemanticBranch> targetParam3(List<String> dependsOn) =>
      _targetParam(dependsOn.single, 3);

  static List<ColumnSemanticBranch> targetParam4(List<String> dependsOn) =>
      _targetParam(dependsOn.single, 4);

  static List<ColumnSemanticBranch> _actionParam(
    String typeColumn,
    int index,
  ) => _branches(
    typeColumn: typeColumn,
    types: SmartScriptConstants.actionTypes,
    configFor: SmartScriptConstants.actionParameterConfig,
    index: index,
  );

  static List<ColumnSemanticBranch> _branches({
    required String typeColumn,
    required Map<int, FoxyMessage> types,
    required SmartParameterGroupConfig Function(int type) configFor,
    required int index,
  }) => types.entries
      .map(
        (entry) => ColumnSemanticBranch(
          label: entry.value,
          when: [ColumnSemanticCondition.equals(typeColumn, entry.key)],
          semantics: IntegerFieldSemantics.fromSpec(
            configFor(entry.key).field(index),
            resolveReference: _resolveReference,
            isUnused: SmartScriptConstants.isUnused,
          ),
        ),
      )
      .toList();

  static List<ColumnSemanticBranch> _eventParam(String typeColumn, int index) =>
      _branches(
        typeColumn: typeColumn,
        types: SmartScriptConstants.eventTypes,
        configFor: SmartScriptConstants.eventParameterConfig,
        index: index,
      );

  static ColumnReference _resolveReference(SmartParameterReference reference) =>
      switch (reference) {
        SmartParameterReference.area => const ColumnReference(
          table: 'foxy.dbc_area_table',
          column: 'ID',
        ),
        SmartParameterReference.cinematicSequence => const ColumnReference(
          table: 'foxy.dbc_cinematic_sequences',
          column: 'ID',
        ),
        SmartParameterReference.creature => const ColumnReference(
          table: 'creature_template',
          column: 'entry',
        ),
        SmartParameterReference.creatureDisplay => const ColumnReference(
          table: 'foxy.dbc_creature_display_info',
          column: 'ID',
        ),
        SmartParameterReference.emote => const ColumnReference(
          table: 'foxy.dbc_emotes',
          column: 'ID',
        ),
        SmartParameterReference.factionTemplate => const ColumnReference(
          table: 'foxy.dbc_faction_template',
          column: 'ID',
        ),
        SmartParameterReference.gameObject => const ColumnReference(
          table: 'gameobject_template',
          column: 'entry',
        ),
        SmartParameterReference.gossipMenu => const ColumnReference(
          table: 'gossip_menu',
          column: 'MenuID',
        ),
        SmartParameterReference.item => const ColumnReference(
          table: 'item_template',
          column: 'entry',
        ),
        SmartParameterReference.map => const ColumnReference(
          table: 'foxy.dbc_map',
          column: 'ID',
        ),
        SmartParameterReference.npcText => const ColumnReference(
          table: 'npc_text',
          column: 'ID',
        ),
        SmartParameterReference.quest => const ColumnReference(
          table: 'quest_template',
          column: 'ID',
        ),
        SmartParameterReference.spell => const ColumnReference(
          table: 'foxy.dbc_spell',
          column: 'ID',
        ),
        SmartParameterReference.taxiPath => const ColumnReference(
          table: 'foxy.dbc_taxi_path',
          column: 'ID',
        ),
        SmartParameterReference.textEmote => const ColumnReference(
          table: 'foxy.dbc_emotes_text',
          column: 'ID',
        ),
        SmartParameterReference.waypointPath => const ColumnReference(
          table: 'waypoint_data',
          column: 'id',
        ),
      };

  static List<ColumnSemanticBranch> _targetParam(
    String typeColumn,
    int index,
  ) => _branches(
    typeColumn: typeColumn,
    types: SmartScriptConstants.targetTypes,
    configFor: SmartScriptConstants.targetParameterConfig,
    index: index,
  );
}
