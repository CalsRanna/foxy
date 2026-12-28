// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_formation_linked_list_view_model.dart';

mixin _CreatureFormationLinkedListViewModelMixin on FieldControllerMixin {
  late final leaderGuidController = registerController(IntFieldController());
  late final memberGuidController = registerController(IntFieldController());
  late final distController = registerController(DoubleFieldController());
  late final angleController = registerController(DoubleFieldController());
  late final groupAIController = registerController(FlagFieldController());
  late final point1Controller = registerController(IntFieldController());
  late final point2Controller = registerController(IntFieldController());

  @override
  String get formTableName => 'creature_formations';

  void _afterApplyCandidate(CreatureFormationEntity creatureFormation) {}

  void _applyCandidate(CreatureFormationEntity creatureFormation) {
    leaderGuidController.init(creatureFormation.leaderGuid);
    memberGuidController.init(creatureFormation.memberGuid);
    distController.init(creatureFormation.dist);
    angleController.init(creatureFormation.angle);
    groupAIController.init(creatureFormation.groupAI);
    point1Controller.init(creatureFormation.point1);
    point2Controller.init(creatureFormation.point2);
    _afterApplyCandidate(creatureFormation);
  }

  CreatureFormationEntity _collectCandidate() {
    return CreatureFormationEntity(
      leaderGuid: leaderGuidController.collect(),
      memberGuid: memberGuidController.collect(),
      dist: distController.collect(),
      angle: angleController.collect(),
      groupAI: groupAIController.collect(),
      point1: point1Controller.collect(),
      point2: point2Controller.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    CreatureFormationEntity creatureFormation,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature_formations',
        actionType: action,
        entityName: 'CreatureFormation',
        createdAt: DateTime.now(),
      ),
    );
  }
}
