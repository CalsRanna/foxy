// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_group_entity.dart';

final class BriefSpellGroupEntity {
  final int id;
  final int spellId;
  final String spellName;
  final String spellSubtext;
  final String textureFilename;

  const BriefSpellGroupEntity({
    this.id = 0,
    this.spellId = 0,
    this.spellName = '',
    this.spellSubtext = '',
    this.textureFilename = '',
  });

  factory BriefSpellGroupEntity.fromJson(Map<String, dynamic> json) {
    return BriefSpellGroupEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      spellId: json['spell_id'] == true
          ? 1
          : json['spell_id'] == false
          ? 0
          : (json['spell_id'] as num?)?.toInt() ?? 0,
      spellName: json['spellName']?.toString() ?? '',
      spellSubtext: json['spellSubtext']?.toString() ?? '',
      textureFilename: json['textureFilename']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([id, spellId, spellName, spellSubtext, textureFilename]);

  SpellGroupKey get key {
    return SpellGroupKey(id: id, spellId: spellId);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefSpellGroupEntity &&
            id == other.id &&
            spellId == other.spellId &&
            spellName == other.spellName &&
            spellSubtext == other.spellSubtext &&
            textureFilename == other.textureFilename;
  }

  @override
  String toString() {
    return 'BriefSpellGroupEntity('
        'id: $id, '
        'spellId: $spellId, '
        'spellName: $spellName, '
        'spellSubtext: $spellSubtext, '
        'textureFilename: $textureFilename'
        ')';
  }
}

final class SpellGroupKey {
  final int id;
  final int spellId;

  const SpellGroupKey({required this.id, required this.spellId});

  factory SpellGroupKey.fromEntity(SpellGroupEntity entity) {
    return SpellGroupKey(id: entity.id, spellId: entity.spellId);
  }

  @override
  int get hashCode => Object.hashAll([id, spellId]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SpellGroupKey && id == other.id && spellId == other.spellId;
  }

  @override
  String toString() {
    return 'SpellGroupKey('
        'id: $id, '
        'spellId: $spellId'
        ')';
  }
}

mixin _SpellGroupEntityMixin {
  @override
  int get hashCode {
    final self = this as SpellGroupEntity;
    return Object.hashAll([self.runtimeType, self.id, self.spellId]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as SpellGroupEntity;
    return identical(self, other) ||
        other is SpellGroupEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.spellId == other.spellId;
  }

  SpellGroupEntity copyWith({int? id, int? spellId}) {
    final self = this as SpellGroupEntity;
    return SpellGroupEntity(
      id: id ?? self.id,
      spellId: spellId ?? self.spellId,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as SpellGroupEntity;
    return {'id': self.id, 'spell_id': self.spellId};
  }

  @override
  String toString() {
    final self = this as SpellGroupEntity;
    return 'SpellGroupEntity('
        'id: ${self.id}, '
        'spellId: ${self.spellId}'
        ')';
  }

  static SpellGroupEntity fromJson(Map<String, dynamic> json) {
    return SpellGroupEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      spellId: json['spell_id'] == true
          ? 1
          : json['spell_id'] == false
          ? 0
          : (json['spell_id'] as num?)?.toInt() ?? 0,
    );
  }
}
