// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_text_locale_entity.dart';

final class BriefBroadcastTextLocaleEntity {
  final int id;
  final String locale;
  final String maleText;
  final String femaleText;
  final int verifiedBuild;

  const BriefBroadcastTextLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.maleText = '',
    this.femaleText = '',
    this.verifiedBuild = 0,
  });

  factory BriefBroadcastTextLocaleEntity.fromJson(Map<String, dynamic> json) {
    return BriefBroadcastTextLocaleEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['locale']?.toString() ?? '',
      maleText: json['MaleText']?.toString() ?? '',
      femaleText: json['FemaleText']?.toString() ?? '',
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([id, locale, maleText, femaleText, verifiedBuild]);

  BroadcastTextLocaleKey get key {
    return BroadcastTextLocaleKey(id: id, locale: locale);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefBroadcastTextLocaleEntity &&
            id == other.id &&
            locale == other.locale &&
            maleText == other.maleText &&
            femaleText == other.femaleText &&
            verifiedBuild == other.verifiedBuild;
  }

  @override
  String toString() {
    return 'BriefBroadcastTextLocaleEntity('
        'id: $id, '
        'locale: $locale, '
        'maleText: $maleText, '
        'femaleText: $femaleText, '
        'verifiedBuild: $verifiedBuild'
        ')';
  }
}

final class BroadcastTextLocaleKey {
  final int id;
  final String locale;

  const BroadcastTextLocaleKey({required this.id, required this.locale});

  factory BroadcastTextLocaleKey.fromEntity(BroadcastTextLocaleEntity entity) {
    return BroadcastTextLocaleKey(id: entity.id, locale: entity.locale);
  }

  @override
  int get hashCode => Object.hashAll([id, locale]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BroadcastTextLocaleKey &&
            id == other.id &&
            locale == other.locale;
  }

  @override
  String toString() {
    return 'BroadcastTextLocaleKey('
        'id: $id, '
        'locale: $locale'
        ')';
  }
}

mixin _BroadcastTextLocaleEntityMixin {
  @override
  int get hashCode {
    final self = this as BroadcastTextLocaleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.locale,
      self.maleText,
      self.femaleText,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as BroadcastTextLocaleEntity;
    return identical(self, other) ||
        other is BroadcastTextLocaleEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.locale == other.locale &&
            self.maleText == other.maleText &&
            self.femaleText == other.femaleText &&
            self.verifiedBuild == other.verifiedBuild;
  }

  BroadcastTextLocaleEntity copyWith({
    int? id,
    String? locale,
    String? maleText,
    String? femaleText,
    int? verifiedBuild,
  }) {
    final self = this as BroadcastTextLocaleEntity;
    return BroadcastTextLocaleEntity(
      id: id ?? self.id,
      locale: locale ?? self.locale,
      maleText: maleText ?? self.maleText,
      femaleText: femaleText ?? self.femaleText,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as BroadcastTextLocaleEntity;
    return {
      'ID': self.id,
      'locale': self.locale,
      'MaleText': self.maleText,
      'FemaleText': self.femaleText,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as BroadcastTextLocaleEntity;
    return 'BroadcastTextLocaleEntity('
        'id: ${self.id}, '
        'locale: ${self.locale}, '
        'maleText: ${self.maleText}, '
        'femaleText: ${self.femaleText}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static BroadcastTextLocaleEntity fromJson(Map<String, dynamic> json) {
    return BroadcastTextLocaleEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['locale']?.toString() ?? '',
      maleText: json['MaleText']?.toString() ?? '',
      femaleText: json['FemaleText']?.toString() ?? '',
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
