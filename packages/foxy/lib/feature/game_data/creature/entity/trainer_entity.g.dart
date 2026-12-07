// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_entity.dart';

final class BriefTrainerEntity {
  final int id;
  final int type;
  final int requirement;
  final String greeting;
  final String localeGreeting;
  final String requirementSpellName;

  const BriefTrainerEntity({
    this.id = 0,
    this.type = 2,
    this.requirement = 0,
    this.greeting = '',
    this.localeGreeting = '',
    this.requirementSpellName = '',
  });

  factory BriefTrainerEntity.fromJson(Map<String, dynamic> json) {
    return BriefTrainerEntity(
      id: json['Id'] == true
          ? 1
          : json['Id'] == false
          ? 0
          : (json['Id'] as num?)?.toInt() ?? 0,
      type: json['Type'] == true
          ? 1
          : json['Type'] == false
          ? 0
          : (json['Type'] as num?)?.toInt() ?? 2,
      requirement: json['Requirement'] == true
          ? 1
          : json['Requirement'] == false
          ? 0
          : (json['Requirement'] as num?)?.toInt() ?? 0,
      greeting: json['Greeting']?.toString() ?? '',
      localeGreeting: json['localeGreeting']?.toString() ?? '',
      requirementSpellName: json['requirementSpellName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    type,
    requirement,
    greeting,
    localeGreeting,
    requirementSpellName,
  ]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefTrainerEntity &&
            id == other.id &&
            type == other.type &&
            requirement == other.requirement &&
            greeting == other.greeting &&
            localeGreeting == other.localeGreeting &&
            requirementSpellName == other.requirementSpellName;
  }

  @override
  String toString() {
    return 'BriefTrainerEntity('
        'id: $id, '
        'type: $type, '
        'requirement: $requirement, '
        'greeting: $greeting, '
        'localeGreeting: $localeGreeting, '
        'requirementSpellName: $requirementSpellName'
        ')';
  }
}

mixin _TrainerEntityMixin {
  @override
  int get hashCode {
    final self = this as TrainerEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.type,
      self.requirement,
      self.greeting,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as TrainerEntity;
    return identical(self, other) ||
        other is TrainerEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.type == other.type &&
            self.requirement == other.requirement &&
            self.greeting == other.greeting &&
            self.verifiedBuild == other.verifiedBuild;
  }

  TrainerEntity copyWith({
    int? id,
    int? type,
    int? requirement,
    String? greeting,
    int? verifiedBuild,
  }) {
    final self = this as TrainerEntity;
    return TrainerEntity(
      id: id ?? self.id,
      type: type ?? self.type,
      requirement: requirement ?? self.requirement,
      greeting: greeting ?? self.greeting,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as TrainerEntity;
    return {
      'Id': self.id,
      'Type': self.type,
      'Requirement': self.requirement,
      'Greeting': self.greeting,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as TrainerEntity;
    return 'TrainerEntity('
        'id: ${self.id}, '
        'type: ${self.type}, '
        'requirement: ${self.requirement}, '
        'greeting: ${self.greeting}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static TrainerEntity fromJson(Map<String, dynamic> json) {
    return TrainerEntity(
      id: json['Id'] == true
          ? 1
          : json['Id'] == false
          ? 0
          : (json['Id'] as num?)?.toInt() ?? 0,
      type: json['Type'] == true
          ? 1
          : json['Type'] == false
          ? 0
          : (json['Type'] as num?)?.toInt() ?? 2,
      requirement: json['Requirement'] == true
          ? 1
          : json['Requirement'] == false
          ? 0
          : (json['Requirement'] as num?)?.toInt() ?? 0,
      greeting: json['Greeting']?.toString() ?? '',
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
