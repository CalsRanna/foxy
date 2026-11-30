// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_game_object_quest_entity.dart';

final class BriefGameEventGameObjectQuestEntity {
  final int eventEntry;
  final int id;
  final int quest;
  final String gameObjectName;
  final String questTitle;

  const BriefGameEventGameObjectQuestEntity({
    this.eventEntry = 0,
    this.id = 0,
    this.quest = 0,
    this.gameObjectName = '',
    this.questTitle = '',
  });

  factory BriefGameEventGameObjectQuestEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefGameEventGameObjectQuestEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      quest: json['quest'] == true
          ? 1
          : json['quest'] == false
          ? 0
          : (json['quest'] as num?)?.toInt() ?? 0,
      gameObjectName: json['gameObjectName']?.toString() ?? '',
      questTitle: json['questTitle']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([eventEntry, id, quest, gameObjectName, questTitle]);

  GameEventGameObjectQuestKey get key {
    return GameEventGameObjectQuestKey(
      eventEntry: eventEntry,
      id: id,
      quest: quest,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventGameObjectQuestEntity &&
            eventEntry == other.eventEntry &&
            id == other.id &&
            quest == other.quest &&
            gameObjectName == other.gameObjectName &&
            questTitle == other.questTitle;
  }

  @override
  String toString() {
    return 'BriefGameEventGameObjectQuestEntity('
        'eventEntry: $eventEntry, '
        'id: $id, '
        'quest: $quest, '
        'gameObjectName: $gameObjectName, '
        'questTitle: $questTitle'
        ')';
  }
}

final class GameEventGameObjectQuestKey {
  final int eventEntry;
  final int id;
  final int quest;

  const GameEventGameObjectQuestKey({
    required this.eventEntry,
    required this.id,
    required this.quest,
  });

  factory GameEventGameObjectQuestKey.fromEntity(
    GameEventGameObjectQuestEntity entity,
  ) {
    return GameEventGameObjectQuestKey(
      eventEntry: entity.eventEntry,
      id: entity.id,
      quest: entity.quest,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, id, quest]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventGameObjectQuestKey &&
            eventEntry == other.eventEntry &&
            id == other.id &&
            quest == other.quest;
  }

  @override
  String toString() {
    return 'GameEventGameObjectQuestKey('
        'eventEntry: $eventEntry, '
        'id: $id, '
        'quest: $quest'
        ')';
  }
}

mixin _GameEventGameObjectQuestEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventGameObjectQuestEntity;
    return Object.hashAll([
      self.runtimeType,
      self.eventEntry,
      self.id,
      self.quest,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventGameObjectQuestEntity;
    return identical(self, other) ||
        other is GameEventGameObjectQuestEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.id == other.id &&
            self.quest == other.quest;
  }

  GameEventGameObjectQuestEntity copyWith({
    int? eventEntry,
    int? id,
    int? quest,
  }) {
    final self = this as GameEventGameObjectQuestEntity;
    return GameEventGameObjectQuestEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      id: id ?? self.id,
      quest: quest ?? self.quest,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventGameObjectQuestEntity;
    return {'eventEntry': self.eventEntry, 'id': self.id, 'quest': self.quest};
  }

  @override
  String toString() {
    final self = this as GameEventGameObjectQuestEntity;
    return 'GameEventGameObjectQuestEntity('
        'eventEntry: ${self.eventEntry}, '
        'id: ${self.id}, '
        'quest: ${self.quest}'
        ')';
  }

  static GameEventGameObjectQuestEntity fromJson(Map<String, dynamic> json) {
    return GameEventGameObjectQuestEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      quest: json['quest'] == true
          ? 1
          : json['quest'] == false
          ? 0
          : (json['quest'] as num?)?.toInt() ?? 0,
    );
  }
}
