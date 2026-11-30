// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_creature_quest_entity.dart';

final class BriefGameEventCreatureQuestEntity {
  final int eventEntry;
  final int id;
  final int quest;
  final String creatureName;
  final String questTitle;

  const BriefGameEventCreatureQuestEntity({
    this.eventEntry = 0,
    this.id = 0,
    this.quest = 0,
    this.creatureName = '',
    this.questTitle = '',
  });

  factory BriefGameEventCreatureQuestEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefGameEventCreatureQuestEntity(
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
      creatureName: json['creatureName']?.toString() ?? '',
      questTitle: json['questTitle']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([eventEntry, id, quest, creatureName, questTitle]);

  GameEventCreatureQuestKey get key {
    return GameEventCreatureQuestKey(
      eventEntry: eventEntry,
      id: id,
      quest: quest,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventCreatureQuestEntity &&
            eventEntry == other.eventEntry &&
            id == other.id &&
            quest == other.quest &&
            creatureName == other.creatureName &&
            questTitle == other.questTitle;
  }

  @override
  String toString() {
    return 'BriefGameEventCreatureQuestEntity('
        'eventEntry: $eventEntry, '
        'id: $id, '
        'quest: $quest, '
        'creatureName: $creatureName, '
        'questTitle: $questTitle'
        ')';
  }
}

final class GameEventCreatureQuestKey {
  final int eventEntry;
  final int id;
  final int quest;

  const GameEventCreatureQuestKey({
    required this.eventEntry,
    required this.id,
    required this.quest,
  });

  factory GameEventCreatureQuestKey.fromEntity(
    GameEventCreatureQuestEntity entity,
  ) {
    return GameEventCreatureQuestKey(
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
        other is GameEventCreatureQuestKey &&
            eventEntry == other.eventEntry &&
            id == other.id &&
            quest == other.quest;
  }

  @override
  String toString() {
    return 'GameEventCreatureQuestKey('
        'eventEntry: $eventEntry, '
        'id: $id, '
        'quest: $quest'
        ')';
  }
}

mixin _GameEventCreatureQuestEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventCreatureQuestEntity;
    return Object.hashAll([
      self.runtimeType,
      self.eventEntry,
      self.id,
      self.quest,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventCreatureQuestEntity;
    return identical(self, other) ||
        other is GameEventCreatureQuestEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.id == other.id &&
            self.quest == other.quest;
  }

  GameEventCreatureQuestEntity copyWith({
    int? eventEntry,
    int? id,
    int? quest,
  }) {
    final self = this as GameEventCreatureQuestEntity;
    return GameEventCreatureQuestEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      id: id ?? self.id,
      quest: quest ?? self.quest,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventCreatureQuestEntity;
    return {'eventEntry': self.eventEntry, 'id': self.id, 'quest': self.quest};
  }

  @override
  String toString() {
    final self = this as GameEventCreatureQuestEntity;
    return 'GameEventCreatureQuestEntity('
        'eventEntry: ${self.eventEntry}, '
        'id: ${self.id}, '
        'quest: ${self.quest}'
        ')';
  }

  static GameEventCreatureQuestEntity fromJson(Map<String, dynamic> json) {
    return GameEventCreatureQuestEntity(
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
