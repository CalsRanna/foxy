// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_game_object_entity.dart';

final class BriefPoolGameObjectEntity {
  final int guid;
  final int poolEntry;
  final double chance;
  final String description;
  final int gameObjectId;
  final String gameObjectName;

  const BriefPoolGameObjectEntity({
    this.guid = 0,
    this.poolEntry = 0,
    this.chance = 0.0,
    this.description = '',
    this.gameObjectId = 0,
    this.gameObjectName = '',
  });

  factory BriefPoolGameObjectEntity.fromJson(Map<String, dynamic> json) {
    return BriefPoolGameObjectEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
      gameObjectId: json['gameObjectId'] == true
          ? 1
          : json['gameObjectId'] == false
          ? 0
          : (json['gameObjectId'] as num?)?.toInt() ?? 0,
      gameObjectName: json['gameObjectName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    guid,
    poolEntry,
    chance,
    description,
    gameObjectId,
    gameObjectName,
  ]);

  PoolGameObjectKey get key {
    return PoolGameObjectKey(guid: guid, poolEntry: poolEntry);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPoolGameObjectEntity &&
            guid == other.guid &&
            poolEntry == other.poolEntry &&
            chance == other.chance &&
            description == other.description &&
            gameObjectId == other.gameObjectId &&
            gameObjectName == other.gameObjectName;
  }

  @override
  String toString() {
    return 'BriefPoolGameObjectEntity('
        'guid: $guid, '
        'poolEntry: $poolEntry, '
        'chance: $chance, '
        'description: $description, '
        'gameObjectId: $gameObjectId, '
        'gameObjectName: $gameObjectName'
        ')';
  }
}

final class PoolGameObjectKey {
  final int guid;
  final int poolEntry;

  const PoolGameObjectKey({required this.guid, required this.poolEntry});

  factory PoolGameObjectKey.fromEntity(PoolGameObjectEntity entity) {
    return PoolGameObjectKey(guid: entity.guid, poolEntry: entity.poolEntry);
  }

  @override
  int get hashCode => Object.hashAll([guid, poolEntry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PoolGameObjectKey &&
            guid == other.guid &&
            poolEntry == other.poolEntry;
  }

  @override
  String toString() {
    return 'PoolGameObjectKey('
        'guid: $guid, '
        'poolEntry: $poolEntry'
        ')';
  }
}

mixin _PoolGameObjectEntityMixin {
  @override
  int get hashCode {
    final self = this as PoolGameObjectEntity;
    return Object.hashAll([
      self.runtimeType,
      self.guid,
      self.poolEntry,
      self.chance,
      self.description,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as PoolGameObjectEntity;
    return identical(self, other) ||
        other is PoolGameObjectEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.poolEntry == other.poolEntry &&
            self.chance == other.chance &&
            self.description == other.description;
  }

  PoolGameObjectEntity copyWith({
    int? guid,
    int? poolEntry,
    double? chance,
    String? description,
  }) {
    final self = this as PoolGameObjectEntity;
    return PoolGameObjectEntity(
      guid: guid ?? self.guid,
      poolEntry: poolEntry ?? self.poolEntry,
      chance: chance ?? self.chance,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PoolGameObjectEntity;
    return {
      'guid': self.guid,
      'pool_entry': self.poolEntry,
      'chance': self.chance,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as PoolGameObjectEntity;
    return 'PoolGameObjectEntity('
        'guid: ${self.guid}, '
        'poolEntry: ${self.poolEntry}, '
        'chance: ${self.chance}, '
        'description: ${self.description}'
        ')';
  }

  static PoolGameObjectEntity fromJson(Map<String, dynamic> json) {
    return PoolGameObjectEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      poolEntry: json['pool_entry'] == true
          ? 1
          : json['pool_entry'] == false
          ? 0
          : (json['pool_entry'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
    );
  }
}
