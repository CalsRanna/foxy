// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_requirement_entity.dart';

final class BriefDungeonAccessRequirementEntity {
  final int dungeonAccessId;
  final int requirementType;
  final int requirementId;
  final int faction;
  final int? priority;
  final int leaderOnly;
  final String? comment;

  const BriefDungeonAccessRequirementEntity({
    this.dungeonAccessId = 0,
    this.requirementType = 0,
    this.requirementId = 0,
    this.faction = 2,
    this.priority,
    this.leaderOnly = 0,
    this.comment,
  });

  factory BriefDungeonAccessRequirementEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefDungeonAccessRequirementEntity(
      dungeonAccessId: json['dungeon_access_id'] == true
          ? 1
          : json['dungeon_access_id'] == false
          ? 0
          : (json['dungeon_access_id'] as num?)?.toInt() ?? 0,
      requirementType: json['requirement_type'] == true
          ? 1
          : json['requirement_type'] == false
          ? 0
          : (json['requirement_type'] as num?)?.toInt() ?? 0,
      requirementId: json['requirement_id'] == true
          ? 1
          : json['requirement_id'] == false
          ? 0
          : (json['requirement_id'] as num?)?.toInt() ?? 0,
      faction: json['faction'] == true
          ? 1
          : json['faction'] == false
          ? 0
          : (json['faction'] as num?)?.toInt() ?? 2,
      priority: json['priority'] == true
          ? 1
          : json['priority'] == false
          ? 0
          : (json['priority'] as num?)?.toInt(),
      leaderOnly: json['leader_only'] == true
          ? 1
          : json['leader_only'] == false
          ? 0
          : (json['leader_only'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString(),
    );
  }

  @override
  int get hashCode => Object.hashAll([
    dungeonAccessId,
    requirementType,
    requirementId,
    faction,
    priority,
    leaderOnly,
    comment,
  ]);

  DungeonAccessRequirementKey get key {
    return DungeonAccessRequirementKey(
      dungeonAccessId: dungeonAccessId,
      requirementType: requirementType,
      requirementId: requirementId,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefDungeonAccessRequirementEntity &&
            dungeonAccessId == other.dungeonAccessId &&
            requirementType == other.requirementType &&
            requirementId == other.requirementId &&
            faction == other.faction &&
            priority == other.priority &&
            leaderOnly == other.leaderOnly &&
            comment == other.comment;
  }

  @override
  String toString() {
    return 'BriefDungeonAccessRequirementEntity('
        'dungeonAccessId: $dungeonAccessId, '
        'requirementType: $requirementType, '
        'requirementId: $requirementId, '
        'faction: $faction, '
        'priority: $priority, '
        'leaderOnly: $leaderOnly, '
        'comment: $comment'
        ')';
  }
}

final class DungeonAccessRequirementKey {
  final int dungeonAccessId;
  final int requirementType;
  final int requirementId;

  const DungeonAccessRequirementKey({
    required this.dungeonAccessId,
    required this.requirementType,
    required this.requirementId,
  });

  factory DungeonAccessRequirementKey.fromEntity(
    DungeonAccessRequirementEntity entity,
  ) {
    return DungeonAccessRequirementKey(
      dungeonAccessId: entity.dungeonAccessId,
      requirementType: entity.requirementType,
      requirementId: entity.requirementId,
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([dungeonAccessId, requirementType, requirementId]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DungeonAccessRequirementKey &&
            dungeonAccessId == other.dungeonAccessId &&
            requirementType == other.requirementType &&
            requirementId == other.requirementId;
  }

  @override
  String toString() {
    return 'DungeonAccessRequirementKey('
        'dungeonAccessId: $dungeonAccessId, '
        'requirementType: $requirementType, '
        'requirementId: $requirementId'
        ')';
  }
}

mixin _DungeonAccessRequirementEntityMixin {
  @override
  int get hashCode {
    final self = this as DungeonAccessRequirementEntity;
    return Object.hashAll([
      self.runtimeType,
      self.dungeonAccessId,
      self.requirementType,
      self.requirementId,
      self.requirementNote,
      self.faction,
      self.priority,
      self.leaderOnly,
      self.comment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as DungeonAccessRequirementEntity;
    return identical(self, other) ||
        other is DungeonAccessRequirementEntity &&
            self.runtimeType == other.runtimeType &&
            self.dungeonAccessId == other.dungeonAccessId &&
            self.requirementType == other.requirementType &&
            self.requirementId == other.requirementId &&
            self.requirementNote == other.requirementNote &&
            self.faction == other.faction &&
            self.priority == other.priority &&
            self.leaderOnly == other.leaderOnly &&
            self.comment == other.comment;
  }

  DungeonAccessRequirementEntity copyWith({
    int? dungeonAccessId,
    int? requirementType,
    int? requirementId,
    String? requirementNote,
    int? faction,
    int? priority,
    int? leaderOnly,
    String? comment,
  }) {
    final self = this as DungeonAccessRequirementEntity;
    return DungeonAccessRequirementEntity(
      dungeonAccessId: dungeonAccessId ?? self.dungeonAccessId,
      requirementType: requirementType ?? self.requirementType,
      requirementId: requirementId ?? self.requirementId,
      requirementNote: requirementNote ?? self.requirementNote,
      faction: faction ?? self.faction,
      priority: priority ?? self.priority,
      leaderOnly: leaderOnly ?? self.leaderOnly,
      comment: comment ?? self.comment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as DungeonAccessRequirementEntity;
    return {
      'dungeon_access_id': self.dungeonAccessId,
      'requirement_type': self.requirementType,
      'requirement_id': self.requirementId,
      'requirement_note': self.requirementNote,
      'faction': self.faction,
      'priority': self.priority,
      'leader_only': self.leaderOnly,
      'comment': self.comment,
    };
  }

  @override
  String toString() {
    final self = this as DungeonAccessRequirementEntity;
    return 'DungeonAccessRequirementEntity('
        'dungeonAccessId: ${self.dungeonAccessId}, '
        'requirementType: ${self.requirementType}, '
        'requirementId: ${self.requirementId}, '
        'requirementNote: ${self.requirementNote}, '
        'faction: ${self.faction}, '
        'priority: ${self.priority}, '
        'leaderOnly: ${self.leaderOnly}, '
        'comment: ${self.comment}'
        ')';
  }

  static DungeonAccessRequirementEntity fromJson(Map<String, dynamic> json) {
    return DungeonAccessRequirementEntity(
      dungeonAccessId: json['dungeon_access_id'] == true
          ? 1
          : json['dungeon_access_id'] == false
          ? 0
          : (json['dungeon_access_id'] as num?)?.toInt() ?? 0,
      requirementType: json['requirement_type'] == true
          ? 1
          : json['requirement_type'] == false
          ? 0
          : (json['requirement_type'] as num?)?.toInt() ?? 0,
      requirementId: json['requirement_id'] == true
          ? 1
          : json['requirement_id'] == false
          ? 0
          : (json['requirement_id'] as num?)?.toInt() ?? 0,
      requirementNote: json['requirement_note']?.toString(),
      faction: json['faction'] == true
          ? 1
          : json['faction'] == false
          ? 0
          : (json['faction'] as num?)?.toInt() ?? 2,
      priority: json['priority'] == true
          ? 1
          : json['priority'] == false
          ? 0
          : (json['priority'] as num?)?.toInt(),
      leaderOnly: json['leader_only'] == true
          ? 1
          : json['leader_only'] == false
          ? 0
          : (json['leader_only'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString(),
    );
  }
}
