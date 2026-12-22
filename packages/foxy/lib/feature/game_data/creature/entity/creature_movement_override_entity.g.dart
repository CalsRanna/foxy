// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_movement_override_entity.dart';

final class BriefCreatureMovementOverrideEntity {
  final int spawnId;
  final int? ground;
  final int? swim;
  final int? flight;
  final int? rooted;
  final int? chase;
  final int? random;
  final int? interactionPauseTimer;

  const BriefCreatureMovementOverrideEntity({
    this.spawnId = 0,
    this.ground,
    this.swim,
    this.flight,
    this.rooted,
    this.chase,
    this.random,
    this.interactionPauseTimer,
  });

  factory BriefCreatureMovementOverrideEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefCreatureMovementOverrideEntity(
      spawnId: json['SpawnId'] == true
          ? 1
          : json['SpawnId'] == false
          ? 0
          : (json['SpawnId'] as num?)?.toInt() ?? 0,
      ground: json['Ground'] == true
          ? 1
          : json['Ground'] == false
          ? 0
          : (json['Ground'] as num?)?.toInt(),
      swim: json['Swim'] == true
          ? 1
          : json['Swim'] == false
          ? 0
          : (json['Swim'] as num?)?.toInt(),
      flight: json['Flight'] == true
          ? 1
          : json['Flight'] == false
          ? 0
          : (json['Flight'] as num?)?.toInt(),
      rooted: json['Rooted'] == true
          ? 1
          : json['Rooted'] == false
          ? 0
          : (json['Rooted'] as num?)?.toInt(),
      chase: json['Chase'] == true
          ? 1
          : json['Chase'] == false
          ? 0
          : (json['Chase'] as num?)?.toInt(),
      random: json['Random'] == true
          ? 1
          : json['Random'] == false
          ? 0
          : (json['Random'] as num?)?.toInt(),
      interactionPauseTimer: json['InteractionPauseTimer'] == true
          ? 1
          : json['InteractionPauseTimer'] == false
          ? 0
          : (json['InteractionPauseTimer'] as num?)?.toInt(),
    );
  }

  @override
  int get hashCode => Object.hashAll([
    spawnId,
    ground,
    swim,
    flight,
    rooted,
    chase,
    random,
    interactionPauseTimer,
  ]);

  int get key => spawnId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureMovementOverrideEntity &&
            spawnId == other.spawnId &&
            ground == other.ground &&
            swim == other.swim &&
            flight == other.flight &&
            rooted == other.rooted &&
            chase == other.chase &&
            random == other.random &&
            interactionPauseTimer == other.interactionPauseTimer;
  }

  @override
  String toString() {
    return 'BriefCreatureMovementOverrideEntity('
        'spawnId: $spawnId, '
        'ground: $ground, '
        'swim: $swim, '
        'flight: $flight, '
        'rooted: $rooted, '
        'chase: $chase, '
        'random: $random, '
        'interactionPauseTimer: $interactionPauseTimer'
        ')';
  }
}

mixin _CreatureMovementOverrideEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureMovementOverrideEntity;
    return Object.hashAll([
      self.runtimeType,
      self.spawnId,
      self.ground,
      self.swim,
      self.flight,
      self.rooted,
      self.chase,
      self.random,
      self.interactionPauseTimer,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureMovementOverrideEntity;
    return identical(self, other) ||
        other is CreatureMovementOverrideEntity &&
            self.runtimeType == other.runtimeType &&
            self.spawnId == other.spawnId &&
            self.ground == other.ground &&
            self.swim == other.swim &&
            self.flight == other.flight &&
            self.rooted == other.rooted &&
            self.chase == other.chase &&
            self.random == other.random &&
            self.interactionPauseTimer == other.interactionPauseTimer;
  }

  CreatureMovementOverrideEntity copyWith({
    int? spawnId,
    int? ground,
    int? swim,
    int? flight,
    int? rooted,
    int? chase,
    int? random,
    int? interactionPauseTimer,
  }) {
    final self = this as CreatureMovementOverrideEntity;
    return CreatureMovementOverrideEntity(
      spawnId: spawnId ?? self.spawnId,
      ground: ground ?? self.ground,
      swim: swim ?? self.swim,
      flight: flight ?? self.flight,
      rooted: rooted ?? self.rooted,
      chase: chase ?? self.chase,
      random: random ?? self.random,
      interactionPauseTimer:
          interactionPauseTimer ?? self.interactionPauseTimer,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureMovementOverrideEntity;
    return {
      'SpawnId': self.spawnId,
      'Ground': self.ground,
      'Swim': self.swim,
      'Flight': self.flight,
      'Rooted': self.rooted,
      'Chase': self.chase,
      'Random': self.random,
      'InteractionPauseTimer': self.interactionPauseTimer,
    };
  }

  @override
  String toString() {
    final self = this as CreatureMovementOverrideEntity;
    return 'CreatureMovementOverrideEntity('
        'spawnId: ${self.spawnId}, '
        'ground: ${self.ground}, '
        'swim: ${self.swim}, '
        'flight: ${self.flight}, '
        'rooted: ${self.rooted}, '
        'chase: ${self.chase}, '
        'random: ${self.random}, '
        'interactionPauseTimer: ${self.interactionPauseTimer}'
        ')';
  }

  static CreatureMovementOverrideEntity fromJson(Map<String, dynamic> json) {
    return CreatureMovementOverrideEntity(
      spawnId: json['SpawnId'] == true
          ? 1
          : json['SpawnId'] == false
          ? 0
          : (json['SpawnId'] as num?)?.toInt() ?? 0,
      ground: json['Ground'] == true
          ? 1
          : json['Ground'] == false
          ? 0
          : (json['Ground'] as num?)?.toInt(),
      swim: json['Swim'] == true
          ? 1
          : json['Swim'] == false
          ? 0
          : (json['Swim'] as num?)?.toInt(),
      flight: json['Flight'] == true
          ? 1
          : json['Flight'] == false
          ? 0
          : (json['Flight'] as num?)?.toInt(),
      rooted: json['Rooted'] == true
          ? 1
          : json['Rooted'] == false
          ? 0
          : (json['Rooted'] as num?)?.toInt(),
      chase: json['Chase'] == true
          ? 1
          : json['Chase'] == false
          ? 0
          : (json['Chase'] as num?)?.toInt(),
      random: json['Random'] == true
          ? 1
          : json['Random'] == false
          ? 0
          : (json['Random'] as num?)?.toInt(),
      interactionPauseTimer: json['InteractionPauseTimer'] == true
          ? 1
          : json['InteractionPauseTimer'] == false
          ? 0
          : (json['InteractionPauseTimer'] as num?)?.toInt(),
    );
  }
}
