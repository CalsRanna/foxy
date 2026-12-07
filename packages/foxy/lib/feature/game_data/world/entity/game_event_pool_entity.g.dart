// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_pool_entity.dart';

final class BriefGameEventPoolEntity {
  final int eventEntry;
  final int poolEntry;
  final String poolDescription;

  const BriefGameEventPoolEntity({
    this.eventEntry = 0,
    this.poolEntry = 0,
    this.poolDescription = '',
  });

  factory BriefGameEventPoolEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameEventPoolEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
      poolDescription: json['poolDescription']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, poolEntry, poolDescription]);

  GameEventPoolKey get key {
    return GameEventPoolKey(eventEntry: eventEntry, poolEntry: poolEntry);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameEventPoolEntity &&
            eventEntry == other.eventEntry &&
            poolEntry == other.poolEntry &&
            poolDescription == other.poolDescription;
  }

  @override
  String toString() {
    return 'BriefGameEventPoolEntity('
        'eventEntry: $eventEntry, '
        'poolEntry: $poolEntry, '
        'poolDescription: $poolDescription'
        ')';
  }
}

final class GameEventPoolKey {
  final int eventEntry;
  final int poolEntry;

  const GameEventPoolKey({required this.eventEntry, required this.poolEntry});

  factory GameEventPoolKey.fromEntity(GameEventPoolEntity entity) {
    return GameEventPoolKey(
      eventEntry: entity.eventEntry,
      poolEntry: entity.poolEntry,
    );
  }

  @override
  int get hashCode => Object.hashAll([eventEntry, poolEntry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is GameEventPoolKey &&
            eventEntry == other.eventEntry &&
            poolEntry == other.poolEntry;
  }

  @override
  String toString() {
    return 'GameEventPoolKey('
        'eventEntry: $eventEntry, '
        'poolEntry: $poolEntry'
        ')';
  }
}

mixin _GameEventPoolEntityMixin {
  @override
  int get hashCode {
    final self = this as GameEventPoolEntity;
    return Object.hashAll([self.runtimeType, self.eventEntry, self.poolEntry]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameEventPoolEntity;
    return identical(self, other) ||
        other is GameEventPoolEntity &&
            self.runtimeType == other.runtimeType &&
            self.eventEntry == other.eventEntry &&
            self.poolEntry == other.poolEntry;
  }

  GameEventPoolEntity copyWith({int? eventEntry, int? poolEntry}) {
    final self = this as GameEventPoolEntity;
    return GameEventPoolEntity(
      eventEntry: eventEntry ?? self.eventEntry,
      poolEntry: poolEntry ?? self.poolEntry,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameEventPoolEntity;
    return {'eventEntry': self.eventEntry, 'pool_entry': self.poolEntry};
  }

  @override
  String toString() {
    final self = this as GameEventPoolEntity;
    return 'GameEventPoolEntity('
        'eventEntry: ${self.eventEntry}, '
        'poolEntry: ${self.poolEntry}'
        ')';
  }

  static GameEventPoolEntity fromJson(Map<String, dynamic> json) {
    return GameEventPoolEntity(
      eventEntry: json['eventEntry'] == true
          ? 1
          : json['eventEntry'] == false
          ? 0
          : (json['eventEntry'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
    );
  }
}
