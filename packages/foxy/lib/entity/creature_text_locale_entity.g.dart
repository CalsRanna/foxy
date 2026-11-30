// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_locale_entity.dart';

final class BriefCreatureTextLocaleEntity {
  final int creatureId;
  final int groupId;
  final int id;
  final String locale;
  final String text;

  const BriefCreatureTextLocaleEntity({
    this.creatureId = 0,
    this.groupId = 0,
    this.id = 0,
    this.locale = '',
    this.text = '',
  });

  factory BriefCreatureTextLocaleEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureTextLocaleEntity(
      creatureId: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      groupId: json['GroupID'] == true
          ? 1
          : json['GroupID'] == false
          ? 0
          : (json['GroupID'] as num?)?.toInt() ?? 0,
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['Locale']?.toString() ?? '',
      text: json['Text']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([creatureId, groupId, id, locale, text]);

  CreatureTextLocaleKey get key {
    return CreatureTextLocaleKey(
      creatureId: creatureId,
      groupId: groupId,
      id: id,
      locale: locale,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureTextLocaleEntity &&
            creatureId == other.creatureId &&
            groupId == other.groupId &&
            id == other.id &&
            locale == other.locale &&
            text == other.text;
  }

  @override
  String toString() {
    return 'BriefCreatureTextLocaleEntity('
        'creatureId: $creatureId, '
        'groupId: $groupId, '
        'id: $id, '
        'locale: $locale, '
        'text: $text'
        ')';
  }
}

final class CreatureTextLocaleKey {
  final int creatureId;
  final int groupId;
  final int id;
  final String locale;

  const CreatureTextLocaleKey({
    required this.creatureId,
    required this.groupId,
    required this.id,
    required this.locale,
  });

  factory CreatureTextLocaleKey.fromEntity(CreatureTextLocaleEntity entity) {
    return CreatureTextLocaleKey(
      creatureId: entity.creatureId,
      groupId: entity.groupId,
      id: entity.id,
      locale: entity.locale,
    );
  }

  @override
  int get hashCode => Object.hashAll([creatureId, groupId, id, locale]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreatureTextLocaleKey &&
            creatureId == other.creatureId &&
            groupId == other.groupId &&
            id == other.id &&
            locale == other.locale;
  }

  @override
  String toString() {
    return 'CreatureTextLocaleKey('
        'creatureId: $creatureId, '
        'groupId: $groupId, '
        'id: $id, '
        'locale: $locale'
        ')';
  }
}

mixin _CreatureTextLocaleEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureTextLocaleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.creatureId,
      self.groupId,
      self.id,
      self.locale,
      self.text,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureTextLocaleEntity;
    return identical(self, other) ||
        other is CreatureTextLocaleEntity &&
            self.runtimeType == other.runtimeType &&
            self.creatureId == other.creatureId &&
            self.groupId == other.groupId &&
            self.id == other.id &&
            self.locale == other.locale &&
            self.text == other.text;
  }

  CreatureTextLocaleEntity copyWith({
    int? creatureId,
    int? groupId,
    int? id,
    String? locale,
    String? text,
  }) {
    final self = this as CreatureTextLocaleEntity;
    return CreatureTextLocaleEntity(
      creatureId: creatureId ?? self.creatureId,
      groupId: groupId ?? self.groupId,
      id: id ?? self.id,
      locale: locale ?? self.locale,
      text: text ?? self.text,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureTextLocaleEntity;
    return {
      'CreatureID': self.creatureId,
      'GroupID': self.groupId,
      'ID': self.id,
      'Locale': self.locale,
      'Text': self.text,
    };
  }

  @override
  String toString() {
    final self = this as CreatureTextLocaleEntity;
    return 'CreatureTextLocaleEntity('
        'creatureId: ${self.creatureId}, '
        'groupId: ${self.groupId}, '
        'id: ${self.id}, '
        'locale: ${self.locale}, '
        'text: ${self.text}'
        ')';
  }

  static CreatureTextLocaleEntity fromJson(Map<String, dynamic> json) {
    return CreatureTextLocaleEntity(
      creatureId: json['CreatureID'] == true
          ? 1
          : json['CreatureID'] == false
          ? 0
          : (json['CreatureID'] as num?)?.toInt() ?? 0,
      groupId: json['GroupID'] == true
          ? 1
          : json['GroupID'] == false
          ? 0
          : (json['GroupID'] as num?)?.toInt() ?? 0,
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['Locale']?.toString() ?? '',
      text: json['Text']?.toString() ?? '',
    );
  }
}
