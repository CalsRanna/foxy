// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_proc_entity.dart';

final class BriefSpellProcEntity {
  final int spellId;
  final double procsPerMinute;
  final double chance;
  final int cooldown;
  final int charges;

  const BriefSpellProcEntity({
    this.spellId = 0,
    this.procsPerMinute = 0.0,
    this.chance = 0.0,
    this.cooldown = 0,
    this.charges = 0,
  });

  factory BriefSpellProcEntity.fromJson(Map<String, dynamic> json) {
    return BriefSpellProcEntity(
      spellId: json['SpellId'] == true
          ? 1
          : json['SpellId'] == false
          ? 0
          : (json['SpellId'] as num?)?.toInt() ?? 0,
      procsPerMinute: (json['ProcsPerMinute'] as num?)?.toDouble() ?? 0.0,
      chance: (json['Chance'] as num?)?.toDouble() ?? 0.0,
      cooldown: json['Cooldown'] == true
          ? 1
          : json['Cooldown'] == false
          ? 0
          : (json['Cooldown'] as num?)?.toInt() ?? 0,
      charges: json['Charges'] == true
          ? 1
          : json['Charges'] == false
          ? 0
          : (json['Charges'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([spellId, procsPerMinute, chance, cooldown, charges]);

  int get key => spellId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefSpellProcEntity &&
            spellId == other.spellId &&
            procsPerMinute == other.procsPerMinute &&
            chance == other.chance &&
            cooldown == other.cooldown &&
            charges == other.charges;
  }

  @override
  String toString() {
    return 'BriefSpellProcEntity('
        'spellId: $spellId, '
        'procsPerMinute: $procsPerMinute, '
        'chance: $chance, '
        'cooldown: $cooldown, '
        'charges: $charges'
        ')';
  }
}

mixin _SpellProcEntityMixin {
  @override
  int get hashCode {
    final self = this as SpellProcEntity;
    return Object.hashAll([
      self.runtimeType,
      self.spellId,
      self.schoolMask,
      self.spellFamilyName,
      self.spellFamilyMask0,
      self.spellFamilyMask1,
      self.spellFamilyMask2,
      self.procFlags,
      self.spellTypeMask,
      self.spellPhaseMask,
      self.hitMask,
      self.attributesMask,
      self.disableEffectsMask,
      self.procsPerMinute,
      self.chance,
      self.cooldown,
      self.charges,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as SpellProcEntity;
    return identical(self, other) ||
        other is SpellProcEntity &&
            self.runtimeType == other.runtimeType &&
            self.spellId == other.spellId &&
            self.schoolMask == other.schoolMask &&
            self.spellFamilyName == other.spellFamilyName &&
            self.spellFamilyMask0 == other.spellFamilyMask0 &&
            self.spellFamilyMask1 == other.spellFamilyMask1 &&
            self.spellFamilyMask2 == other.spellFamilyMask2 &&
            self.procFlags == other.procFlags &&
            self.spellTypeMask == other.spellTypeMask &&
            self.spellPhaseMask == other.spellPhaseMask &&
            self.hitMask == other.hitMask &&
            self.attributesMask == other.attributesMask &&
            self.disableEffectsMask == other.disableEffectsMask &&
            self.procsPerMinute == other.procsPerMinute &&
            self.chance == other.chance &&
            self.cooldown == other.cooldown &&
            self.charges == other.charges;
  }

  SpellProcEntity copyWith({
    int? spellId,
    int? schoolMask,
    int? spellFamilyName,
    int? spellFamilyMask0,
    int? spellFamilyMask1,
    int? spellFamilyMask2,
    int? procFlags,
    int? spellTypeMask,
    int? spellPhaseMask,
    int? hitMask,
    int? attributesMask,
    int? disableEffectsMask,
    double? procsPerMinute,
    double? chance,
    int? cooldown,
    int? charges,
  }) {
    final self = this as SpellProcEntity;
    return SpellProcEntity(
      spellId: spellId ?? self.spellId,
      schoolMask: schoolMask ?? self.schoolMask,
      spellFamilyName: spellFamilyName ?? self.spellFamilyName,
      spellFamilyMask0: spellFamilyMask0 ?? self.spellFamilyMask0,
      spellFamilyMask1: spellFamilyMask1 ?? self.spellFamilyMask1,
      spellFamilyMask2: spellFamilyMask2 ?? self.spellFamilyMask2,
      procFlags: procFlags ?? self.procFlags,
      spellTypeMask: spellTypeMask ?? self.spellTypeMask,
      spellPhaseMask: spellPhaseMask ?? self.spellPhaseMask,
      hitMask: hitMask ?? self.hitMask,
      attributesMask: attributesMask ?? self.attributesMask,
      disableEffectsMask: disableEffectsMask ?? self.disableEffectsMask,
      procsPerMinute: procsPerMinute ?? self.procsPerMinute,
      chance: chance ?? self.chance,
      cooldown: cooldown ?? self.cooldown,
      charges: charges ?? self.charges,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as SpellProcEntity;
    return {
      'SpellId': self.spellId,
      'SchoolMask': self.schoolMask,
      'SpellFamilyName': self.spellFamilyName,
      'SpellFamilyMask0': self.spellFamilyMask0,
      'SpellFamilyMask1': self.spellFamilyMask1,
      'SpellFamilyMask2': self.spellFamilyMask2,
      'ProcFlags': self.procFlags,
      'SpellTypeMask': self.spellTypeMask,
      'SpellPhaseMask': self.spellPhaseMask,
      'HitMask': self.hitMask,
      'AttributesMask': self.attributesMask,
      'DisableEffectsMask': self.disableEffectsMask,
      'ProcsPerMinute': self.procsPerMinute,
      'Chance': self.chance,
      'Cooldown': self.cooldown,
      'Charges': self.charges,
    };
  }

  @override
  String toString() {
    final self = this as SpellProcEntity;
    return 'SpellProcEntity('
        'spellId: ${self.spellId}, '
        'schoolMask: ${self.schoolMask}, '
        'spellFamilyName: ${self.spellFamilyName}, '
        'spellFamilyMask0: ${self.spellFamilyMask0}, '
        'spellFamilyMask1: ${self.spellFamilyMask1}, '
        'spellFamilyMask2: ${self.spellFamilyMask2}, '
        'procFlags: ${self.procFlags}, '
        'spellTypeMask: ${self.spellTypeMask}, '
        'spellPhaseMask: ${self.spellPhaseMask}, '
        'hitMask: ${self.hitMask}, '
        'attributesMask: ${self.attributesMask}, '
        'disableEffectsMask: ${self.disableEffectsMask}, '
        'procsPerMinute: ${self.procsPerMinute}, '
        'chance: ${self.chance}, '
        'cooldown: ${self.cooldown}, '
        'charges: ${self.charges}'
        ')';
  }

  static SpellProcEntity fromJson(Map<String, dynamic> json) {
    return SpellProcEntity(
      spellId: json['SpellId'] == true
          ? 1
          : json['SpellId'] == false
          ? 0
          : (json['SpellId'] as num?)?.toInt() ?? 0,
      schoolMask: json['SchoolMask'] == true
          ? 1
          : json['SchoolMask'] == false
          ? 0
          : (json['SchoolMask'] as num?)?.toInt() ?? 0,
      spellFamilyName: json['SpellFamilyName'] == true
          ? 1
          : json['SpellFamilyName'] == false
          ? 0
          : (json['SpellFamilyName'] as num?)?.toInt() ?? 0,
      spellFamilyMask0: json['SpellFamilyMask0'] == true
          ? 1
          : json['SpellFamilyMask0'] == false
          ? 0
          : (json['SpellFamilyMask0'] as num?)?.toInt() ?? 0,
      spellFamilyMask1: json['SpellFamilyMask1'] == true
          ? 1
          : json['SpellFamilyMask1'] == false
          ? 0
          : (json['SpellFamilyMask1'] as num?)?.toInt() ?? 0,
      spellFamilyMask2: json['SpellFamilyMask2'] == true
          ? 1
          : json['SpellFamilyMask2'] == false
          ? 0
          : (json['SpellFamilyMask2'] as num?)?.toInt() ?? 0,
      procFlags: json['ProcFlags'] == true
          ? 1
          : json['ProcFlags'] == false
          ? 0
          : (json['ProcFlags'] as num?)?.toInt() ?? 0,
      spellTypeMask: json['SpellTypeMask'] == true
          ? 1
          : json['SpellTypeMask'] == false
          ? 0
          : (json['SpellTypeMask'] as num?)?.toInt() ?? 0,
      spellPhaseMask: json['SpellPhaseMask'] == true
          ? 1
          : json['SpellPhaseMask'] == false
          ? 0
          : (json['SpellPhaseMask'] as num?)?.toInt() ?? 0,
      hitMask: json['HitMask'] == true
          ? 1
          : json['HitMask'] == false
          ? 0
          : (json['HitMask'] as num?)?.toInt() ?? 0,
      attributesMask: json['AttributesMask'] == true
          ? 1
          : json['AttributesMask'] == false
          ? 0
          : (json['AttributesMask'] as num?)?.toInt() ?? 0,
      disableEffectsMask: json['DisableEffectsMask'] == true
          ? 1
          : json['DisableEffectsMask'] == false
          ? 0
          : (json['DisableEffectsMask'] as num?)?.toInt() ?? 0,
      procsPerMinute: (json['ProcsPerMinute'] as num?)?.toDouble() ?? 0.0,
      chance: (json['Chance'] as num?)?.toDouble() ?? 0.0,
      cooldown: json['Cooldown'] == true
          ? 1
          : json['Cooldown'] == false
          ? 0
          : (json['Cooldown'] as num?)?.toInt() ?? 0,
      charges: json['Charges'] == true
          ? 1
          : json['Charges'] == false
          ? 0
          : (json['Charges'] as num?)?.toInt() ?? 0,
    );
  }
}
