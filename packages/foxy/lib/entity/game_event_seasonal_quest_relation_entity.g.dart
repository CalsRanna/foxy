// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_seasonal_quest_relation_entity.dart';

final class BriefGameEventSeasonalQuestRelationEntity {
  final int questId;
  final int eventEntry;
  final String questTitle;

  const BriefGameEventSeasonalQuestRelationEntity({
    this.questId = 0,
    this.eventEntry = 0,
    this.questTitle = '',
  });

  factory BriefGameEventSeasonalQuestRelationEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefGameEventSeasonalQuestRelationEntity(
      questId: json['questId'] == true
          ? 1
          : json['questId'] == false
          ? 0
          : (json['questId'] as num?)?.toInt() ?? 0,
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      questTitle: json['questTitle']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([questId, eventEntry, questTitle]);

  GameEventSeasonalQuestRelationKey get key {
    return GameEventSeasonalQuestRelationKey(
      questId: questId,
      eventEntry: eventEntry,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventSeasonalQuestRelationEntity &&
            questId == other.questId &&
            eventEntry == other.eventEntry &&
            questTitle == other.questTitle;
  }

  @override
  String toString() {
    return 'BriefGameEventSeasonalQuestRelationEntity('
        'questId: $questId, '
        'eventEntry: $eventEntry, '
        'questTitle: $questTitle'
        ')';
  }
}

final class GameEventSeasonalQuestRelationKey {
  final int questId;
  final int eventEntry;

  const GameEventSeasonalQuestRelationKey({
    required this.questId,
    required this.eventEntry,
  });

  factory GameEventSeasonalQuestRelationKey.fromEntity(
    GameEventSeasonalQuestRelationEntity entity,
  ) {
    return GameEventSeasonalQuestRelationKey(
      questId: entity.questId,
      eventEntry: entity.eventEntry,
    );
  }

  @override
  int get hashCode => Object.hashAll([questId, eventEntry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventSeasonalQuestRelationKey &&
            questId == other.questId &&
            eventEntry == other.eventEntry;
  }

  @override
  String toString() {
    return 'GameEventSeasonalQuestRelationKey('
        'questId: $questId, '
        'eventEntry: $eventEntry'
        ')';
  }
}

mixin _GameEventSeasonalQuestRelationEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventSeasonalQuestRelationEntity;
    return Object.hashAll([self.runtimeType, self.questId, self.eventEntry]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventSeasonalQuestRelationEntity;
    return identical(self, other) ||
        other is GameEventSeasonalQuestRelationEntity &&
            self.runtimeType == other.runtimeType &&
            self.questId == other.questId &&
            self.eventEntry == other.eventEntry;
  }

  GameEventSeasonalQuestRelationEntity copyWith({
    int? questId,
    int? eventEntry,
  }) {
    final self = this as GameEventSeasonalQuestRelationEntity;
    return GameEventSeasonalQuestRelationEntity(
      questId: questId ?? self.questId,
      eventEntry: eventEntry ?? self.eventEntry,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventSeasonalQuestRelationEntity;
    return {'questId': self.questId, 'eventEntry': self.eventEntry};
  }

  @override
  String toString() {
    final self = this as GameEventSeasonalQuestRelationEntity;
    return 'GameEventSeasonalQuestRelationEntity('
        'questId: ${self.questId}, '
        'eventEntry: ${self.eventEntry}'
        ')';
  }

  static GameEventSeasonalQuestRelationEntity fromJson(
    Map<String, dynamic> json,
  ) {
    return GameEventSeasonalQuestRelationEntity(
      questId: json['questId'] == true
          ? 1
          : json['questId'] == false
          ? 0
          : (json['questId'] as num?)?.toInt() ?? 0,
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
    );
  }
}
