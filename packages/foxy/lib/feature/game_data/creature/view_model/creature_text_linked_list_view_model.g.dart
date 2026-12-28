// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_linked_list_view_model.dart';

mixin _CreatureTextLinkedListViewModelMixin on FieldControllerMixin {
  late final creatureIdController = registerController(IntFieldController());
  late final groupIdController = registerController(IntFieldController());
  late final idController = registerController(IntFieldController());
  late final textController = registerController(StringFieldController());
  late final typeController = registerController(
    EnumFieldController<int>(fallback: 12),
  );
  late final languageController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probabilityController = registerController(
    DoubleFieldController(),
  );
  late final emoteController = registerController(IntFieldController());
  late final durationController = registerController(IntFieldController());
  late final soundController = registerController(IntFieldController());
  late final broadcastTextIdController = registerController(
    IntFieldController(),
  );
  late final textRangeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final commentController = registerController(StringFieldController());

  @override
  String get formTableName => 'creature_text';

  void _afterApplyCandidate(CreatureTextEntity creatureText) {}

  void _applyCandidate(CreatureTextEntity creatureText) {
    creatureIdController.init(creatureText.creatureId);
    groupIdController.init(creatureText.groupId);
    idController.init(creatureText.id);
    textController.init(creatureText.text);
    typeController.init(creatureText.type);
    languageController.init(creatureText.language);
    probabilityController.init(creatureText.probability);
    emoteController.init(creatureText.emote);
    durationController.init(creatureText.duration);
    soundController.init(creatureText.sound);
    broadcastTextIdController.init(creatureText.broadcastTextId);
    textRangeController.init(creatureText.textRange);
    commentController.init(creatureText.comment);
    _afterApplyCandidate(creatureText);
  }

  CreatureTextEntity _collectCandidate() {
    return CreatureTextEntity(
      creatureId: creatureIdController.collect(),
      groupId: groupIdController.collect(),
      id: idController.collect(),
      text: textController.collect(),
      type: typeController.collect(),
      language: languageController.collect(),
      probability: probabilityController.collect(),
      emote: emoteController.collect(),
      duration: durationController.collect(),
      sound: soundController.collect(),
      broadcastTextId: broadcastTextIdController.collect(),
      textRange: textRangeController.collect(),
      comment: commentController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    CreatureTextEntity creatureText,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature_text',
        actionType: action,
        entityName: 'CreatureText',
        createdAt: DateTime.now(),
      ),
    );
  }
}
