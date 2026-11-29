// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_reward_locale_entity.dart';

final class BriefAchievementRewardLocaleEntity {
  final int id;
  final String locale;
  final String subject;
  final String text;

  const BriefAchievementRewardLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.subject = '',
    this.text = '',
  });

  factory BriefAchievementRewardLocaleEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return BriefAchievementRewardLocaleEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['Locale']?.toString() ?? '',
      subject: json['Subject']?.toString() ?? '',
      text: json['Text']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([id, locale, subject, text]);

  AchievementRewardLocaleKey get key {
    return AchievementRewardLocaleKey(id: id, locale: locale);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefAchievementRewardLocaleEntity &&
            id == other.id &&
            locale == other.locale &&
            subject == other.subject &&
            text == other.text;
  }

  @override
  String toString() {
    return 'BriefAchievementRewardLocaleEntity('
        'id: $id, '
        'locale: $locale, '
        'subject: $subject, '
        'text: $text'
        ')';
  }
}

final class AchievementRewardLocaleKey {
  final int id;
  final String locale;

  const AchievementRewardLocaleKey({required this.id, required this.locale});

  factory AchievementRewardLocaleKey.fromEntity(
    AchievementRewardLocaleEntity entity,
  ) {
    return AchievementRewardLocaleKey(id: entity.id, locale: entity.locale);
  }

  @override
  int get hashCode => Object.hashAll([id, locale]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AchievementRewardLocaleKey &&
            id == other.id &&
            locale == other.locale;
  }

  @override
  String toString() {
    return 'AchievementRewardLocaleKey('
        'id: $id, '
        'locale: $locale'
        ')';
  }
}

mixin _AchievementRewardLocaleEntityMixin {
  @override
  int get hashCode {
    final self = this as AchievementRewardLocaleEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.locale,
      self.subject,
      self.text,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AchievementRewardLocaleEntity;
    return identical(self, other) ||
        other is AchievementRewardLocaleEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.locale == other.locale &&
            self.subject == other.subject &&
            self.text == other.text;
  }

  AchievementRewardLocaleEntity copyWith({
    int? id,
    String? locale,
    String? subject,
    String? text,
  }) {
    final self = this as AchievementRewardLocaleEntity;
    return AchievementRewardLocaleEntity(
      id: id ?? self.id,
      locale: locale ?? self.locale,
      subject: subject ?? self.subject,
      text: text ?? self.text,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AchievementRewardLocaleEntity;
    return {
      'ID': self.id,
      'Locale': self.locale,
      'Subject': self.subject,
      'Text': self.text,
    };
  }

  @override
  String toString() {
    final self = this as AchievementRewardLocaleEntity;
    return 'AchievementRewardLocaleEntity('
        'id: ${self.id}, '
        'locale: ${self.locale}, '
        'subject: ${self.subject}, '
        'text: ${self.text}'
        ')';
  }

  static AchievementRewardLocaleEntity fromJson(Map<String, dynamic> json) {
    return AchievementRewardLocaleEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      locale: json['Locale']?.toString() ?? '',
      subject: json['Subject']?.toString() ?? '',
      text: json['Text']?.toString() ?? '',
    );
  }
}
