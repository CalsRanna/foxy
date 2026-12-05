import 'package:foxy/constant/integer_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

/// Adapts `GameObjectConstants` per-type `Data0..Data23` field specs to
/// conditional agent semantics.
abstract final class GameObjectAgentFieldSemantics {
  static List<ColumnSemanticBranch> data0(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 0);

  static List<ColumnSemanticBranch> data1(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 1);

  static List<ColumnSemanticBranch> data10(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 10);

  static List<ColumnSemanticBranch> data11(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 11);

  static List<ColumnSemanticBranch> data12(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 12);

  static List<ColumnSemanticBranch> data13(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 13);

  static List<ColumnSemanticBranch> data14(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 14);

  static List<ColumnSemanticBranch> data15(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 15);

  static List<ColumnSemanticBranch> data16(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 16);

  static List<ColumnSemanticBranch> data17(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 17);

  static List<ColumnSemanticBranch> data18(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 18);

  static List<ColumnSemanticBranch> data19(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 19);

  static List<ColumnSemanticBranch> data2(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 2);

  static List<ColumnSemanticBranch> data20(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 20);

  static List<ColumnSemanticBranch> data21(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 21);

  static List<ColumnSemanticBranch> data22(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 22);

  static List<ColumnSemanticBranch> data23(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 23);

  static List<ColumnSemanticBranch> data3(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 3);

  static List<ColumnSemanticBranch> data4(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 4);

  static List<ColumnSemanticBranch> data5(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 5);

  static List<ColumnSemanticBranch> data6(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 6);

  static List<ColumnSemanticBranch> data7(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 7);

  static List<ColumnSemanticBranch> data8(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 8);

  static List<ColumnSemanticBranch> data9(List<String> dependsOn) =>
      _dataSlot(dependsOn.single, 9);

  static List<ColumnSemanticBranch> _dataSlot(String typeColumn, int index) =>
      GameObjectConstants.gameObjectTypeOptions.entries
          .map(
            (entry) => ColumnSemanticBranch(
              label: entry.value,
              when: [ColumnSemanticCondition.equals(typeColumn, entry.key)],
              semantics: IntegerFieldSemantics.fromSpec(
                GameObjectConstants.dataFieldSpec(entry.key, index),
                resolveReference: _resolveReference,
                isUnused: (spec) => identical(
                  spec,
                  GameObjectConstants.unusedGameObjectDataField,
                ),
              ),
            ),
          )
          .toList();

  static ColumnReference? _resolveReference(
    GameObjectDataReference reference,
  ) => switch (reference) {
    GameObjectDataReference.none => null,
    GameObjectDataReference.area => const ColumnReference(
      table: 'foxy.dbc_area_table',
      column: 'ID',
    ),
    GameObjectDataReference.cinematicSequence => const ColumnReference(
      table: 'foxy.dbc_cinematic_sequences',
      column: 'ID',
    ),
    GameObjectDataReference.creatureTemplate => const ColumnReference(
      table: 'creature_template',
      column: 'entry',
    ),
    GameObjectDataReference.destructibleModelData => const ColumnReference(
      table: 'foxy.dbc_destructible_model_data',
      column: 'ID',
    ),
    GameObjectDataReference.gameObjectLoot => const ColumnReference(
      table: 'gameobject_loot_template',
      column: 'Entry',
    ),
    GameObjectDataReference.gameObjectDisplayInfo => const ColumnReference(
      table: 'foxy.dbc_game_object_display_info',
      column: 'ID',
    ),
    GameObjectDataReference.gameObjectTemplate => const ColumnReference(
      table: 'gameobject_template',
      column: 'entry',
    ),
    GameObjectDataReference.gossipMenu => const ColumnReference(
      table: 'gossip_menu',
      column: 'MenuID',
    ),
    GameObjectDataReference.lock => const ColumnReference(
      table: 'foxy.dbc_lock',
      column: 'ID',
    ),
    GameObjectDataReference.map => const ColumnReference(
      table: 'foxy.dbc_map',
      column: 'ID',
    ),
    GameObjectDataReference.pageText => const ColumnReference(
      table: 'page_text',
      column: 'ID',
    ),
    GameObjectDataReference.questTemplate => const ColumnReference(
      table: 'quest_template',
      column: 'ID',
    ),
    GameObjectDataReference.spell => const ColumnReference(
      table: 'foxy.dbc_spell',
      column: 'ID',
    ),
    GameObjectDataReference.spellFocusObject => const ColumnReference(
      table: 'foxy.dbc_spell_focus_object',
      column: 'ID',
    ),
    GameObjectDataReference.taxiPath => const ColumnReference(
      table: 'foxy.dbc_taxi_path',
      column: 'ID',
    ),
  };
}
