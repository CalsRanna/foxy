// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_locale_entity.dart';

final class BriefTrainerLocaleEntity {
  final int id;
  final String locale;
  final String greetingLang;
  final int verifiedBuild;

  const BriefTrainerLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.greetingLang = '',
    this.verifiedBuild = 0,
  });

  factory BriefTrainerLocaleEntity.fromJson(Map<String, dynamic> json) {
    return BriefTrainerLocaleEntity(
      id: json['Id'] == true
          ? 1
          : json['Id'] == false
          ? 0
          : (json['Id'] as num?)?.toInt() ?? 0,
      locale: json['locale']?.toString() ?? '',
      greetingLang: json['Greeting_lang']?.toString() ?? '',
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([id, locale, greetingLang, verifiedBuild]);

  TrainerLocaleKey get key {
    return TrainerLocaleKey(id: id, locale: locale);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefTrainerLocaleEntity &&
            id == other.id &&
            locale == other.locale &&
            greetingLang == other.greetingLang &&
            verifiedBuild == other.verifiedBuild;
  }

  @override
  String toString() {
    return 'BriefTrainerLocaleEntity('
        'id: $id, '
        'locale: $locale, '
        'greetingLang: $greetingLang, '
        'verifiedBuild: $verifiedBuild'
        ')';
  }
}

final class TrainerLocaleKey {
  final int id;
  final String locale;

  const TrainerLocaleKey({required this.id, required this.locale});

  factory TrainerLocaleKey.fromEntity(TrainerLocaleEntity entity) {
    return TrainerLocaleKey(id: entity.id, locale: entity.locale);
  }

  @override
  int get hashCode => Object.hashAll([id, locale]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TrainerLocaleKey && id == other.id && locale == other.locale;
  }

  @override
  String toString() {
    return 'TrainerLocaleKey('
        'id: $id, '
        'locale: $locale'
        ')';
  }
}

mixin _TrainerLocaleEntityMixin {
  @override
  int get hashCode {
    final self = this as TrainerLocaleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.locale,
      self.greetingLang,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as TrainerLocaleEntity;
    return identical(self, other) ||
        other is TrainerLocaleEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.locale == other.locale &&
            self.greetingLang == other.greetingLang &&
            self.verifiedBuild == other.verifiedBuild;
  }

  TrainerLocaleEntity copyWith({
    int? id,
    String? locale,
    String? greetingLang,
    int? verifiedBuild,
  }) {
    final self = this as TrainerLocaleEntity;
    return TrainerLocaleEntity(
      id: id ?? self.id,
      locale: locale ?? self.locale,
      greetingLang: greetingLang ?? self.greetingLang,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as TrainerLocaleEntity;
    return {
      'Id': self.id,
      'locale': self.locale,
      'Greeting_lang': self.greetingLang,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as TrainerLocaleEntity;
    return 'TrainerLocaleEntity('
        'id: ${self.id}, '
        'locale: ${self.locale}, '
        'greetingLang: ${self.greetingLang}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static TrainerLocaleEntity fromJson(Map<String, dynamic> json) {
    return TrainerLocaleEntity(
      id: json['Id'] == true
          ? 1
          : json['Id'] == false
          ? 0
          : (json['Id'] as num?)?.toInt() ?? 0,
      locale: json['locale']?.toString() ?? '',
      greetingLang: json['Greeting_lang']?.toString() ?? '',
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
