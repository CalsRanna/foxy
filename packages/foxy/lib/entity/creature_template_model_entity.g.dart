// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_model_entity.dart';

final class BriefCreatureTemplateModelEntity {
  final int creatureID;
  final int idx;
  final int creatureDisplayID;
  final double displayScale;
  final double probability;
  final int verifiedBuild;
  final String modelName;

  const BriefCreatureTemplateModelEntity({
    this.creatureID = 0,
    this.idx = 0,
    this.creatureDisplayID = 0,
    this.displayScale = 1.0,
    this.probability = 1.0,
    this.verifiedBuild = 0,
    this.modelName = '',
  });

  factory BriefCreatureTemplateModelEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureTemplateModelEntity(
      creatureID: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      idx: json['Idx'] == true
          ? 1
          : json['Idx'] == false
          ? 0
          : (json['Idx'] as num?)?.toInt() ?? 0,
      creatureDisplayID: json['CreatureDisplayID'] == true
          ? 1
          : json['CreatureDisplayID'] == false
          ? 0
          : (json['CreatureDisplayID'] as num?)?.toInt() ?? 0,
      displayScale: (json['DisplayScale'] as num?)?.toDouble() ?? 1.0,
      probability: (json['Probability'] as num?)?.toDouble() ?? 1.0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
      modelName: json['modelName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    creatureID,
    idx,
    creatureDisplayID,
    displayScale,
    probability,
    verifiedBuild,
    modelName,
  ]);

  CreatureTemplateModelKey get key {
    return CreatureTemplateModelKey(creatureID: creatureID, idx: idx);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureTemplateModelEntity &&
            creatureID == other.creatureID &&
            idx == other.idx &&
            creatureDisplayID == other.creatureDisplayID &&
            displayScale == other.displayScale &&
            probability == other.probability &&
            verifiedBuild == other.verifiedBuild &&
            modelName == other.modelName;
  }

  @override
  String toString() {
    return 'BriefCreatureTemplateModelEntity('
        'creatureID: $creatureID, '
        'idx: $idx, '
        'creatureDisplayID: $creatureDisplayID, '
        'displayScale: $displayScale, '
        'probability: $probability, '
        'verifiedBuild: $verifiedBuild, '
        'modelName: $modelName'
        ')';
  }
}

final class CreatureTemplateModelKey {
  final int creatureID;
  final int idx;

  const CreatureTemplateModelKey({required this.creatureID, required this.idx});

  factory CreatureTemplateModelKey.fromEntity(
    CreatureTemplateModelEntity entity,
  ) {
    return CreatureTemplateModelKey(
      creatureID: entity.creatureID,
      idx: entity.idx,
    );
  }

  @override
  int get hashCode => Object.hashAll([creatureID, idx]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreatureTemplateModelKey &&
            creatureID == other.creatureID &&
            idx == other.idx;
  }

  @override
  String toString() {
    return 'CreatureTemplateModelKey('
        'creatureID: $creatureID, '
        'idx: $idx'
        ')';
  }
}

mixin _CreatureTemplateModelEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureTemplateModelEntity;
    return Object.hashAll([
      self.runtimeType,
      self.creatureID,
      self.idx,
      self.creatureDisplayID,
      self.displayScale,
      self.probability,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureTemplateModelEntity;
    return identical(self, other) ||
        other is CreatureTemplateModelEntity &&
            self.runtimeType == other.runtimeType &&
            self.creatureID == other.creatureID &&
            self.idx == other.idx &&
            self.creatureDisplayID == other.creatureDisplayID &&
            self.displayScale == other.displayScale &&
            self.probability == other.probability &&
            self.verifiedBuild == other.verifiedBuild;
  }

  CreatureTemplateModelEntity copyWith({
    int? creatureID,
    int? idx,
    int? creatureDisplayID,
    double? displayScale,
    double? probability,
    int? verifiedBuild,
  }) {
    final self = this as CreatureTemplateModelEntity;
    return CreatureTemplateModelEntity(
      creatureID: creatureID ?? self.creatureID,
      idx: idx ?? self.idx,
      creatureDisplayID: creatureDisplayID ?? self.creatureDisplayID,
      displayScale: displayScale ?? self.displayScale,
      probability: probability ?? self.probability,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureTemplateModelEntity;
    return {
      'CreatureID': self.creatureID,
      'Idx': self.idx,
      'CreatureDisplayID': self.creatureDisplayID,
      'DisplayScale': self.displayScale,
      'Probability': self.probability,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as CreatureTemplateModelEntity;
    return 'CreatureTemplateModelEntity('
        'creatureID: ${self.creatureID}, '
        'idx: ${self.idx}, '
        'creatureDisplayID: ${self.creatureDisplayID}, '
        'displayScale: ${self.displayScale}, '
        'probability: ${self.probability}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static CreatureTemplateModelEntity fromJson(Map<String, dynamic> json) {
    return CreatureTemplateModelEntity(
      creatureID: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      idx: json['Idx'] == true
          ? 1
          : json['Idx'] == false
          ? 0
          : (json['Idx'] as num?)?.toInt() ?? 0,
      creatureDisplayID: json['CreatureDisplayID'] == true
          ? 1
          : json['CreatureDisplayID'] == false
          ? 0
          : (json['CreatureDisplayID'] as num?)?.toInt() ?? 0,
      displayScale: (json['DisplayScale'] as num?)?.toDouble() ?? 1.0,
      probability: (json['Probability'] as num?)?.toDouble() ?? 1.0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
