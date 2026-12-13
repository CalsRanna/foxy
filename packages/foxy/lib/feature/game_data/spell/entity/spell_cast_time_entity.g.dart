// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_cast_time_entity.dart';

final class BriefSpellCastTimeEntity {
  final int id;
  final int base;
  final int perLevel;
  final int minimum;

  const BriefSpellCastTimeEntity({
    this.id = 0,
    this.base = 0,
    this.perLevel = 0,
    this.minimum = 0,
  });

  factory BriefSpellCastTimeEntity.fromJson(Map<String, dynamic> json) {
    return BriefSpellCastTimeEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      base: json['Base'] == true
          ? 1
          : json['Base'] == false
          ? 0
          : (json['Base'] as num?)?.toInt() ?? 0,
      perLevel: json['PerLevel'] == true
          ? 1
          : json['PerLevel'] == false
          ? 0
          : (json['PerLevel'] as num?)?.toInt() ?? 0,
      minimum: json['Minimum'] == true
          ? 1
          : json['Minimum'] == false
          ? 0
          : (json['Minimum'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([id, base, perLevel, minimum]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefSpellCastTimeEntity &&
            id == other.id &&
            base == other.base &&
            perLevel == other.perLevel &&
            minimum == other.minimum;
  }

  @override
  String toString() {
    return 'BriefSpellCastTimeEntity('
        'id: $id, '
        'base: $base, '
        'perLevel: $perLevel, '
        'minimum: $minimum'
        ')';
  }
}

mixin _SpellCastTimeEntityMixin {
  @override
  int get hashCode {
    final self = this as SpellCastTimeEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.base,
      self.perLevel,
      self.minimum,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as SpellCastTimeEntity;
    return identical(self, other) ||
        other is SpellCastTimeEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.base == other.base &&
            self.perLevel == other.perLevel &&
            self.minimum == other.minimum;
  }

  SpellCastTimeEntity copyWith({
    int? id,
    int? base,
    int? perLevel,
    int? minimum,
  }) {
    final self = this as SpellCastTimeEntity;
    return SpellCastTimeEntity(
      id: id ?? self.id,
      base: base ?? self.base,
      perLevel: perLevel ?? self.perLevel,
      minimum: minimum ?? self.minimum,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as SpellCastTimeEntity;
    return {
      'ID': self.id,
      'Base': self.base,
      'PerLevel': self.perLevel,
      'Minimum': self.minimum,
    };
  }

  @override
  String toString() {
    final self = this as SpellCastTimeEntity;
    return 'SpellCastTimeEntity('
        'id: ${self.id}, '
        'base: ${self.base}, '
        'perLevel: ${self.perLevel}, '
        'minimum: ${self.minimum}'
        ')';
  }

  static SpellCastTimeEntity fromJson(Map<String, dynamic> json) {
    return SpellCastTimeEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      base: json['Base'] == true
          ? 1
          : json['Base'] == false
          ? 0
          : (json['Base'] as num?)?.toInt() ?? 0,
      perLevel: json['PerLevel'] == true
          ? 1
          : json['PerLevel'] == false
          ? 0
          : (json['PerLevel'] as num?)?.toInt() ?? 0,
      minimum: json['Minimum'] == true
          ? 1
          : json['Minimum'] == false
          ? 0
          : (json['Minimum'] as num?)?.toInt() ?? 0,
    );
  }
}
