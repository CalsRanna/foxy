// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_game_object_entity.dart';

final class BriefGameEventGameObjectEntity {
  final int eventEntry;
  final int guid;
  final int gameObjectId;
  final String gameObjectName;

  const BriefGameEventGameObjectEntity({
    this.eventEntry = 0,
    this.guid = 0,
    this.gameObjectId = 0,
    this.gameObjectName = '',
  });

  factory BriefGameEventGameObjectEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventGameObjectEntity(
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
      gameObjectId: json['gameObjectId'] == true
          ? 1
          : json['gameObjectId'] == false
          ? 0
          : (json['gameObjectId'] as num?)?.toInt() ?? 0,
      gameObjectName: json['gameObjectName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([eventEntry, guid, gameObjectId, gameObjectName]);

  GameEventGameObjectKey get key {
    return GameEventGameObjectKey(eventEntry: eventEntry, guid: guid);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventGameObjectEntity &&
            eventEntry == other.eventEntry &&
            guid == other.guid &&
            gameObjectId == other.gameObjectId &&
            gameObjectName == other.gameObjectName;
  }

  @override
  String toString() {
    return 'BriefGameEventGameObjectEntity('
        'eventEntry: $eventEntry, '
        'guid: $guid, '
        'gameObjectId: $gameObjectId, '
        'gameObjectName: $gameObjectName'
        ')';
  }
}

final class GameEventGameObjectKey {
  final int eventEntry;
  final int guid;

  const GameEventGameObjectKey({required this.eventEntry, required this.guid});

  factory GameEventGameObjectKey.fromEntity(GameEventGameObjectEntity entity) {
    return GameEventGameObjectKey(
      eventEntry: entity.eventEntry,
      guid: entity.guid,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, guid]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventGameObjectKey &&
            eventEntry == other.eventEntry &&
            guid == other.guid;
  }

  @override
  String toString() {
    return 'GameEventGameObjectKey('
        'eventEntry: $eventEntry, '
        'guid: $guid'
        ')';
  }
}

mixin _GameEventGameObjectEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventGameObjectEntity;
    return Object.hashAll([self.runtimeType, self.eventEntry, self.guid]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventGameObjectEntity;
    return identical(self, other) ||
        other is GameEventGameObjectEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.guid == other.guid;
  }

  GameEventGameObjectEntity copyWith({int? eventEntry, int? guid}) {
    final self = this as GameEventGameObjectEntity;
    return GameEventGameObjectEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      guid: guid ?? self.guid,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventGameObjectEntity;
    return {'eventEntry': self.eventEntry, 'guid': self.guid};
  }

  @override
  String toString() {
    final self = this as GameEventGameObjectEntity;
    return 'GameEventGameObjectEntity('
        'eventEntry: ${self.eventEntry}, '
        'guid: ${self.guid}'
        ')';
  }

  static GameEventGameObjectEntity fromJson(Map<String, dynamic> json) {
    return GameEventGameObjectEntity(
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
