// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_creature_entity.dart';

final class BriefGameEventCreatureEntity {
  final int eventEntry;
  final int guid;
  final int creatureId;
  final String creatureName;

  const BriefGameEventCreatureEntity({
    this.eventEntry = 0,
    this.guid = 0,
    this.creatureId = 0,
    this.creatureName = '',
  });

  factory BriefGameEventCreatureEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventCreatureEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      creatureId: json['creatureId'] == true
          ? 1
          : json['creatureId'] == false
          ? 0
          : (json['creatureId'] as num?)?.toInt() ?? 0,
      creatureName: json['creatureName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([eventEntry, guid, creatureId, creatureName]);

  GameEventCreatureKey get key {
    return GameEventCreatureKey(eventEntry: eventEntry, guid: guid);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventCreatureEntity &&
            eventEntry == other.eventEntry &&
            guid == other.guid &&
            creatureId == other.creatureId &&
            creatureName == other.creatureName;
  }

  @override
  String toString() {
    return 'BriefGameEventCreatureEntity('
        'eventEntry: $eventEntry, '
        'guid: $guid, '
        'creatureId: $creatureId, '
        'creatureName: $creatureName'
        ')';
  }
}

final class GameEventCreatureKey {
  final int eventEntry;
  final int guid;

  const GameEventCreatureKey({required this.eventEntry, required this.guid});

  factory GameEventCreatureKey.fromEntity(GameEventCreatureEntity entity) {
    return GameEventCreatureKey(
      eventEntry: entity.eventEntry,
      guid: entity.guid,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, guid]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventCreatureKey &&
            eventEntry == other.eventEntry &&
            guid == other.guid;
  }

  @override
  String toString() {
    return 'GameEventCreatureKey('
        'eventEntry: $eventEntry, '
        'guid: $guid'
        ')';
  }
}

mixin _GameEventCreatureEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventCreatureEntity;
    return Object.hashAll([self.runtimeType, self.eventEntry, self.guid]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventCreatureEntity;
    return identical(self, other) ||
        other is GameEventCreatureEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.guid == other.guid;
  }

  GameEventCreatureEntity copyWith({int? eventEntry, int? guid}) {
    final self = this as GameEventCreatureEntity;
    return GameEventCreatureEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      guid: guid ?? self.guid,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventCreatureEntity;
    return {'eventEntry': self.eventEntry, 'guid': self.guid};
  }

  @override
  String toString() {
    final self = this as GameEventCreatureEntity;
    return 'GameEventCreatureEntity('
        'eventEntry: ${self.eventEntry}, '
        'guid: ${self.guid}'
        ')';
  }

  static GameEventCreatureEntity fromJson(Map<String, dynamic> json) {
    return GameEventCreatureEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
    );
  }
}
