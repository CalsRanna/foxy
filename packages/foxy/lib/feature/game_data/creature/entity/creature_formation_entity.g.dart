// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_formation_entity.dart';

final class BriefCreatureFormationEntity {
  final int leaderGuid;
  final int memberGuid;

  const BriefCreatureFormationEntity({
    this.leaderGuid = 0,
    this.memberGuid = 0,
  });

  factory BriefCreatureFormationEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureFormationEntity(
      leaderGuid: json['leaderGUID'] == true
          ? 1
          : json['leaderGUID'] == false
          ? 0
          : (json['leaderGUID'] as num?)?.toInt() ?? 0,
      memberGuid: json['memberGUID'] == true
          ? 1
          : json['memberGUID'] == false
          ? 0
          : (json['memberGUID'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([leaderGuid, memberGuid]);

  int get key => memberGuid;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureFormationEntity &&
            leaderGuid == other.leaderGuid &&
            memberGuid == other.memberGuid;
  }

  @override
  String toString() {
    return 'BriefCreatureFormationEntity('
        'leaderGuid: $leaderGuid, '
        'memberGuid: $memberGuid'
        ')';
  }
}

mixin _CreatureFormationEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureFormationEntity;
    return Object.hashAll([
      self.runtimeType,
      self.leaderGuid,
      self.memberGuid,
      self.dist,
      self.angle,
      self.groupAI,
      self.point1,
      self.point2,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureFormationEntity;
    return identical(self, other) ||
        other is CreatureFormationEntity &&
            self.runtimeType == other.runtimeType &&
            self.leaderGuid == other.leaderGuid &&
            self.memberGuid == other.memberGuid &&
            self.dist == other.dist &&
            self.angle == other.angle &&
            self.groupAI == other.groupAI &&
            self.point1 == other.point1 &&
            self.point2 == other.point2;
  }

  CreatureFormationEntity copyWith({
    int? leaderGuid,
    int? memberGuid,
    double? dist,
    double? angle,
    int? groupAI,
    int? point1,
    int? point2,
  }) {
    final self = this as CreatureFormationEntity;
    return CreatureFormationEntity(
      leaderGuid: leaderGuid ?? self.leaderGuid,
      memberGuid: memberGuid ?? self.memberGuid,
      dist: dist ?? self.dist,
      angle: angle ?? self.angle,
      groupAI: groupAI ?? self.groupAI,
      point1: point1 ?? self.point1,
      point2: point2 ?? self.point2,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureFormationEntity;
    return {
      'leaderGUID': self.leaderGuid,
      'memberGUID': self.memberGuid,
      'dist': self.dist,
      'angle': self.angle,
      'groupAI': self.groupAI,
      'point_1': self.point1,
      'point_2': self.point2,
    };
  }

  @override
  String toString() {
    final self = this as CreatureFormationEntity;
    return 'CreatureFormationEntity('
        'leaderGuid: ${self.leaderGuid}, '
        'memberGuid: ${self.memberGuid}, '
        'dist: ${self.dist}, '
        'angle: ${self.angle}, '
        'groupAI: ${self.groupAI}, '
        'point1: ${self.point1}, '
        'point2: ${self.point2}'
        ')';
  }

  static CreatureFormationEntity fromJson(Map<String, dynamic> json) {
    return CreatureFormationEntity(
      leaderGuid: json['leaderGUID'] == true
          ? 1
          : json['leaderGUID'] == false
          ? 0
          : (json['leaderGUID'] as num?)?.toInt() ?? 0,
      memberGuid: json['memberGUID'] == true
          ? 1
          : json['memberGUID'] == false
          ? 0
          : (json['memberGUID'] as num?)?.toInt() ?? 0,
      dist: (json['dist'] as num?)?.toDouble() ?? 0.0,
      angle: (json['angle'] as num?)?.toDouble() ?? 0.0,
      groupAI: json['groupAI'] == true
          ? 1
          : json['groupAI'] == false
          ? 0
          : (json['groupAI'] as num?)?.toInt() ?? 0,
      point1: json['point_1'] == true
          ? 1
          : json['point_1'] == false
          ? 0
          : (json['point_1'] as num?)?.toInt() ?? 0,
      point2: json['point_2'] == true
          ? 1
          : json['point_2'] == false
          ? 0
          : (json['point_2'] as num?)?.toInt() ?? 0,
    );
  }
}
