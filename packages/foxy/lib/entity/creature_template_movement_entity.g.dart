// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_movement_entity.dart';

final class BriefCreatureTemplateMovementEntity {
  final int creatureId;
  final int ground;
  final int swim;
  final int flight;
  final int rooted;
  final int chase;
  final int random;
  final int interactionPauseTimer;

  const BriefCreatureTemplateMovementEntity({
    this.creatureId = 0,
    this.ground = 1,
    this.swim = 1,
    this.flight = 0,
    this.rooted = 0,
    this.chase = 0,
    this.random = 0,
    this.interactionPauseTimer = 0,
  });

  factory BriefCreatureTemplateMovementEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefCreatureTemplateMovementEntity(
      creatureId: json['CreatureId'] == true
          ? 1
          : json['CreatureId'] == false
          ? 0
          : (json['CreatureId'] as num?)?.toInt() ?? 0,
      ground: json['Ground'] == true
          ? 1
          : json['Ground'] == false
          ? 0
          : (json['Ground'] as num?)?.toInt() ?? 1,
      swim: json['Swim'] == true
          ? 1
          : json['Swim'] == false
          ? 0
          : (json['Swim'] as num?)?.toInt() ?? 1,
      flight: json['Flight'] == true
          ? 1
          : json['Flight'] == false
          ? 0
          : (json['Flight'] as num?)?.toInt() ?? 0,
      rooted: json['Rooted'] == true
          ? 1
          : json['Rooted'] == false
          ? 0
          : (json['Rooted'] as num?)?.toInt() ?? 0,
      chase: json['Chase'] == true
          ? 1
          : json['Chase'] == false
          ? 0
          : (json['Chase'] as num?)?.toInt() ?? 0,
      random: json['Random'] == true
          ? 1
          : json['Random'] == false
          ? 0
          : (json['Random'] as num?)?.toInt() ?? 0,
      interactionPauseTimer: json['InteractionPauseTimer'] == true
          ? 1
          : json['InteractionPauseTimer'] == false
          ? 0
          : (json['InteractionPauseTimer'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([
    creatureId,
    ground,
    swim,
    flight,
    rooted,
    chase,
    random,
    interactionPauseTimer,
  ]);

  int get key => creatureId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureTemplateMovementEntity &&
            creatureId == other.creatureId &&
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
    return 'BriefCreatureTemplateMovementEntity('
        'creatureId: $creatureId, '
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

mixin _CreatureTemplateMovementEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureTemplateMovementEntity;
    return Object.hashAll([
      self.runtimeType,
      self.creatureId,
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
    final self = this as CreatureTemplateMovementEntity;
    return identical(self, other) ||
        other is CreatureTemplateMovementEntity &&
            self.runtimeType == other.runtimeType &&
            self.creatureId == other.creatureId &&
            self.ground == other.ground &&
            self.swim == other.swim &&
            self.flight == other.flight &&
            self.rooted == other.rooted &&
            self.chase == other.chase &&
            self.random == other.random &&
            self.interactionPauseTimer == other.interactionPauseTimer;
  }

  CreatureTemplateMovementEntity copyWith({
    int? creatureId,
    int? ground,
    int? swim,
    int? flight,
    int? rooted,
    int? chase,
    int? random,
    int? interactionPauseTimer,
  }) {
    final self = this as CreatureTemplateMovementEntity;
    return CreatureTemplateMovementEntity(
      creatureId: creatureId ?? self.creatureId,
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
    final self = this as CreatureTemplateMovementEntity;
    return {
      'CreatureId': self.creatureId,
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
    final self = this as CreatureTemplateMovementEntity;
    return 'CreatureTemplateMovementEntity('
        'creatureId: ${self.creatureId}, '
        'ground: ${self.ground}, '
        'swim: ${self.swim}, '
        'flight: ${self.flight}, '
        'rooted: ${self.rooted}, '
        'chase: ${self.chase}, '
        'random: ${self.random}, '
        'interactionPauseTimer: ${self.interactionPauseTimer}'
        ')';
  }

  static CreatureTemplateMovementEntity fromJson(Map<String, dynamic> json) {
    return CreatureTemplateMovementEntity(
      creatureId: json['CreatureId'] == true
          ? 1
          : json['CreatureId'] == false
          ? 0
          : (json['CreatureId'] as num?)?.toInt() ?? 0,
      ground: json['Ground'] == true
          ? 1
          : json['Ground'] == false
          ? 0
          : (json['Ground'] as num?)?.toInt() ?? 1,
      swim: json['Swim'] == true
          ? 1
          : json['Swim'] == false
          ? 0
          : (json['Swim'] as num?)?.toInt() ?? 1,
      flight: json['Flight'] == true
          ? 1
          : json['Flight'] == false
          ? 0
          : (json['Flight'] as num?)?.toInt() ?? 0,
      rooted: json['Rooted'] == true
          ? 1
          : json['Rooted'] == false
          ? 0
          : (json['Rooted'] as num?)?.toInt() ?? 0,
      chase: json['Chase'] == true
          ? 1
          : json['Chase'] == false
          ? 0
          : (json['Chase'] as num?)?.toInt() ?? 0,
      random: json['Random'] == true
          ? 1
          : json['Random'] == false
          ? 0
          : (json['Random'] as num?)?.toInt() ?? 0,
      interactionPauseTimer: json['InteractionPauseTimer'] == true
          ? 1
          : json['InteractionPauseTimer'] == false
          ? 0
          : (json['InteractionPauseTimer'] as num?)?.toInt() ?? 0,
    );
  }
}
