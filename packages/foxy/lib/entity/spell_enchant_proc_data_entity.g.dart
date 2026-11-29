// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_enchant_proc_data_entity.dart';

final class BriefSpellEnchantProcDataEntity {
  final int entry;
  final int customChance;
  final double ppmChance;

  const BriefSpellEnchantProcDataEntity({
    this.entry = 0,
    this.customChance = 0,
    this.ppmChance = 0.0,
  });

  factory BriefSpellEnchantProcDataEntity.fromJson(Map<String, dynamic> json) {
    return BriefSpellEnchantProcDataEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      customChance: json['customChance'] == true
          ? 1
          : json['customChance'] == false
          ? 0
          : (json['customChance'] as num?)?.toInt() ?? 0,
      ppmChance: (json['PPMChance'] as num?)?.toDouble() ?? 0.0,
    );
  }

  @override
  int get hashCode => Object.hashAll([entry, customChance, ppmChance]);

  int get key => entry;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefSpellEnchantProcDataEntity &&
            entry == other.entry &&
            customChance == other.customChance &&
            ppmChance == other.ppmChance;
  }

  @override
  String toString() {
    return 'BriefSpellEnchantProcDataEntity('
        'entry: $entry, '
        'customChance: $customChance, '
        'ppmChance: $ppmChance'
        ')';
  }
}

mixin _SpellEnchantProcDataEntityMixin {
  @override
  int get hashCode {
    final self = this as SpellEnchantProcDataEntity;
    return Object.hashAll([
      self.runtimeType,
      self.entry,
      self.customChance,
      self.ppmChance,
      self.procEx,
      self.attributeMask,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as SpellEnchantProcDataEntity;
    return identical(self, other) ||
        other is SpellEnchantProcDataEntity &&
            self.runtimeType == other.runtimeType &&
            self.entry == other.entry &&
            self.customChance == other.customChance &&
            self.ppmChance == other.ppmChance &&
            self.procEx == other.procEx &&
            self.attributeMask == other.attributeMask;
  }

  SpellEnchantProcDataEntity copyWith({
    int? entry,
    int? customChance,
    double? ppmChance,
    int? procEx,
    int? attributeMask,
  }) {
    final self = this as SpellEnchantProcDataEntity;
    return SpellEnchantProcDataEntity(
      entry: entry ?? self.entry,
      customChance: customChance ?? self.customChance,
      ppmChance: ppmChance ?? self.ppmChance,
      procEx: procEx ?? self.procEx,
      attributeMask: attributeMask ?? self.attributeMask,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as SpellEnchantProcDataEntity;
    return {
      'entry': self.entry,
      'customChance': self.customChance,
      'PPMChance': self.ppmChance,
      'procEx': self.procEx,
      'attributeMask': self.attributeMask,
    };
  }

  @override
  String toString() {
    final self = this as SpellEnchantProcDataEntity;
    return 'SpellEnchantProcDataEntity('
        'entry: ${self.entry}, '
        'customChance: ${self.customChance}, '
        'ppmChance: ${self.ppmChance}, '
        'procEx: ${self.procEx}, '
        'attributeMask: ${self.attributeMask}'
        ')';
  }

  static SpellEnchantProcDataEntity fromJson(Map<String, dynamic> json) {
    return SpellEnchantProcDataEntity(
      entry: json['entry'] == true
          ? 1
          : json['entry'] == false
          ? 0
          : (json['entry'] as num?)?.toInt() ?? 0,
      customChance: json['customChance'] == true
          ? 1
          : json['customChance'] == false
          ? 0
          : (json['customChance'] as num?)?.toInt() ?? 0,
      ppmChance: (json['PPMChance'] as num?)?.toDouble() ?? 0.0,
      procEx: json['procEx'] == true
          ? 1
          : json['procEx'] == false
          ? 0
          : (json['procEx'] as num?)?.toInt() ?? 0,
      attributeMask: json['attributeMask'] == true
          ? 1
          : json['attributeMask'] == false
          ? 0
          : (json['attributeMask'] as num?)?.toInt() ?? 0,
    );
  }
}
