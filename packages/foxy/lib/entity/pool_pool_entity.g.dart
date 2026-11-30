// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_pool_entity.dart';

final class BriefPoolPoolEntity {
  final int poolId;
  final int motherPool;
  final double chance;
  final String description;
  final String childPoolDescription;

  const BriefPoolPoolEntity({
    this.poolId = 0,
    this.motherPool = 0,
    this.chance = 0.0,
    this.description = '',
    this.childPoolDescription = '',
  });

  factory BriefPoolPoolEntity.fromJson(Map<String, dynamic> json) {
    return BriefPoolPoolEntity(
      poolId: json['pool_id'] == true
          ? 1
          : json['pool_id'] == false
          ? 0
          : (json['pool_id'] as num?)?.toInt() ?? 0,
      motherPool: json['mother_pool'] == true
          ? 1
          : json['mother_pool'] == false
          ? 0
          : (json['mother_pool'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
      childPoolDescription: json['childPoolDescription']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    poolId,
    motherPool,
    chance,
    description,
    childPoolDescription,
  ]);

  PoolPoolKey get key {
    return PoolPoolKey(poolId: poolId, motherPool: motherPool);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefPoolPoolEntity &&
            poolId == other.poolId &&
            motherPool == other.motherPool &&
            chance == other.chance &&
            description == other.description &&
            childPoolDescription == other.childPoolDescription;
  }

  @override
  String toString() {
    return 'BriefPoolPoolEntity('
        'poolId: $poolId, '
        'motherPool: $motherPool, '
        'chance: $chance, '
        'description: $description, '
        'childPoolDescription: $childPoolDescription'
        ')';
  }
}

final class PoolPoolKey {
  final int poolId;
  final int motherPool;

  const PoolPoolKey({required this.poolId, required this.motherPool});

  factory PoolPoolKey.fromEntity(PoolPoolEntity entity) {
    return PoolPoolKey(poolId: entity.poolId, motherPool: entity.motherPool);
  }

  @override
  int get hashCode => Object.hashAll([poolId, motherPool]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PoolPoolKey &&
            poolId == other.poolId &&
            motherPool == other.motherPool;
  }

  @override
  String toString() {
    return 'PoolPoolKey('
        'poolId: $poolId, '
        'motherPool: $motherPool'
        ')';
  }
}

mixin _PoolPoolEntityMixin {
  @override
  int get hashCode {
    final self = this as PoolPoolEntity;
    return Object.hashAll([
      self.runtimeType,
      self.poolId,
      self.motherPool,
      self.chance,
      self.description,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as PoolPoolEntity;
    return identical(self, other) ||
        other is PoolPoolEntity &&
            self.runtimeType == other.runtimeType &&
            self.poolId == other.poolId &&
            self.motherPool == other.motherPool &&
            self.chance == other.chance &&
            self.description == other.description;
  }

  PoolPoolEntity copyWith({
    int? poolId,
    int? motherPool,
    double? chance,
    String? description,
  }) {
    final self = this as PoolPoolEntity;
    return PoolPoolEntity(
      poolId: poolId ?? self.poolId,
      motherPool: motherPool ?? self.motherPool,
      chance: chance ?? self.chance,
      description: description ?? self.description,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as PoolPoolEntity;
    return {
      'pool_id': self.poolId,
      'mother_pool': self.motherPool,
      'chance': self.chance,
      'description': self.description,
    };
  }

  @override
  String toString() {
    final self = this as PoolPoolEntity;
    return 'PoolPoolEntity('
        'poolId: ${self.poolId}, '
        'motherPool: ${self.motherPool}, '
        'chance: ${self.chance}, '
        'description: ${self.description}'
        ')';
  }

  static PoolPoolEntity fromJson(Map<String, dynamic> json) {
    return PoolPoolEntity(
      poolId: json['pool_id'] == true
          ? 1
          : json['pool_id'] == false
          ? 0
          : (json['pool_id'] as num?)?.toInt() ?? 0,
      motherPool: json['mother_pool'] == true
          ? 1
          : json['mother_pool'] == false
          ? 0
          : (json['mother_pool'] as num?)?.toInt() ?? 0,
      chance: (json['chance'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
    );
  }
}
