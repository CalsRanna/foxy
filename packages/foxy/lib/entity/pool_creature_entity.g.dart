// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_creature_entity.dart';

final class BriefPoolCreatureEntity {
  final int guid;
  final int poolEntry;
  final double chance;
  final String description;
  final int creatureId;
  final String creatureName;

  const BriefPoolCreatureEntity({
    this.guid = 0,
    this.poolEntry = 0,
    this.chance = 0.0,
    this.description = '',
    this.creatureId = 0,
    this.creatureName = '',
  });

  factory BriefPoolCreatureEntity.fromJson(Map<String, dynamic> json) {
    return BriefPoolCreatureEntity(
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
      creatureId: json['creatureId'] == true
          ? 1
          : json['creatureId'] == false
          ? 0
          : (json['creatureId'] as num?)?.toInt() ?? 0,
      creatureName: json['creatureName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    guid,
    poolEntry,
    chance,
    description,
    creatureId,
    creatureName,
  ]);

  PoolCreatureKey get key {
    return PoolCreatureKey(guid: guid, poolEntry: poolEntry);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPoolCreatureEntity &&
            guid == other.guid &&
            poolEntry == other.poolEntry &&
            chance == other.chance &&
            description == other.description &&
            creatureId == other.creatureId &&
            creatureName == other.creatureName;
  }

  @override
  String toString() {
    return 'BriefPoolCreatureEntity('
        'guid: $guid, '
        'poolEntry: $poolEntry, '
        'chance: $chance, '
        'description: $description, '
        'creatureId: $creatureId, '
        'creatureName: $creatureName'
        ')';
  }
}

final class PoolCreatureKey {
  final int guid;
  final int poolEntry;

  const PoolCreatureKey({required this.guid, required this.poolEntry});

  factory PoolCreatureKey.fromEntity(PoolCreatureEntity entity) {
    return PoolCreatureKey(guid: entity.guid, poolEntry: entity.poolEntry);
  }

  @override
  int get hashCode => Object.hashAll([guid, poolEntry]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PoolCreatureKey &&
            guid == other.guid &&
            poolEntry == other.poolEntry;
  }

  @override
  String toString() {
    return 'PoolCreatureKey('
        'guid: $guid, '
        'poolEntry: $poolEntry'
        ')';
  }
}

mixin _PoolCreatureEntityMixin {
  @override
  int get hashCode {
    final self = this as PoolCreatureEntity;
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
    final self = this as PoolCreatureEntity;
    return identical(self, other) ||
        other is PoolCreatureEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.poolEntry == other.poolEntry &&
            self.chance == other.chance &&
            self.description == other.description;
  }

  PoolCreatureEntity copyWith({
    int? guid,
    int? poolEntry,
    double? chance,
    String? description,
  }) {
    final self = this as PoolCreatureEntity;
    return PoolCreatureEntity(
      guid: guid ?? self.guid,
      poolEntry: poolEntry ?? self.poolEntry,
      chance: chance ?? self.chance,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PoolCreatureEntity;
    return {
      'guid': self.guid,
      'pool_entry': self.poolEntry,
      'chance': self.chance,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as PoolCreatureEntity;
    return 'PoolCreatureEntity('
        'guid: ${self.guid}, '
        'poolEntry: ${self.poolEntry}, '
        'chance: ${self.chance}, '
        'description: ${self.description}'
        ')';
  }

  static PoolCreatureEntity fromJson(Map<String, dynamic> json) {
    return PoolCreatureEntity(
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
