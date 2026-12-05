import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

/// Adapts `item_template.subclass` per-class labels to conditional agent
/// semantics.
abstract final class ItemAgentFieldSemantics {
  static List<ColumnSemanticBranch> subclass(List<String> dependsOn) {
    final classColumn = dependsOn.single;
    return [
      for (
        var classId = 0;
        classId < ItemConstants.itemSubclasses.length;
        classId++
      )
        ColumnSemanticBranch(
          label: ItemConstants.itemClasses[classId],
          when: [ColumnSemanticCondition.equals(classColumn, classId)],
          semantics: ColumnSemantics.enumValues(
            label: '${ItemConstants.itemClasses[classId]}子类别',
            values: ItemConstants.itemSubclasses[classId].asMap(),
          ),
        ),
    ];
  }
}
