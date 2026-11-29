// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_reward_entity.dart';

final class BriefAchievementRewardEntity {
  final int id;
  final String subject;

  const BriefAchievementRewardEntity({this.id = 0, this.subject = ''});

  factory BriefAchievementRewardEntity.fromJson(Map<String, dynamic> json) {
    return BriefAchievementRewardEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      subject: json['Subject']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([id, subject]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefAchievementRewardEntity &&
            id == other.id &&
            subject == other.subject;
  }

  @override
  String toString() {
    return 'BriefAchievementRewardEntity('
        'id: $id, '
        'subject: $subject'
        ')';
  }
}

mixin _AchievementRewardEntityMixin {
  @override
  int get hashCode {
    final self = this as AchievementRewardEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.titleA,
      self.titleH,
      self.itemId,
      self.sender,
      self.subject,
      self.body,
      self.mailTemplateId,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AchievementRewardEntity;
    return identical(self, other) ||
        other is AchievementRewardEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.titleA == other.titleA &&
            self.titleH == other.titleH &&
            self.itemId == other.itemId &&
            self.sender == other.sender &&
            self.subject == other.subject &&
            self.body == other.body &&
            self.mailTemplateId == other.mailTemplateId;
  }

  AchievementRewardEntity copyWith({
    int? id,
    int? titleA,
    int? titleH,
    int? itemId,
    int? sender,
    String? subject,
    String? body,
    int? mailTemplateId,
  }) {
    final self = this as AchievementRewardEntity;
    return AchievementRewardEntity(
      id: id ?? self.id,
      titleA: titleA ?? self.titleA,
      titleH: titleH ?? self.titleH,
      itemId: itemId ?? self.itemId,
      sender: sender ?? self.sender,
      subject: subject ?? self.subject,
      body: body ?? self.body,
      mailTemplateId: mailTemplateId ?? self.mailTemplateId,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AchievementRewardEntity;
    return {
      'ID': self.id,
      'TitleA': self.titleA,
      'TitleH': self.titleH,
      'ItemID': self.itemId,
      'Sender': self.sender,
      'Subject': self.subject,
      'Body': self.body,
      'MailTemplateID': self.mailTemplateId,
    };
  }

  @override
  String toString() {
    final self = this as AchievementRewardEntity;
    return 'AchievementRewardEntity('
        'id: ${self.id}, '
        'titleA: ${self.titleA}, '
        'titleH: ${self.titleH}, '
        'itemId: ${self.itemId}, '
        'sender: ${self.sender}, '
        'subject: ${self.subject}, '
        'body: ${self.body}, '
        'mailTemplateId: ${self.mailTemplateId}'
        ')';
  }

  static AchievementRewardEntity fromJson(Map<String, dynamic> json) {
    return AchievementRewardEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      titleA: json['TitleA'] == true
          ? 1
          : json['TitleA'] == false
          ? 0
          : (json['TitleA'] as num?)?.toInt() ?? 0,
      titleH: json['TitleH'] == true
          ? 1
          : json['TitleH'] == false
          ? 0
          : (json['TitleH'] as num?)?.toInt() ?? 0,
      itemId: json['ItemID'] == true
          ? 1
          : json['ItemID'] == false
          ? 0
          : (json['ItemID'] as num?)?.toInt() ?? 0,
      sender: json['Sender'] == true
          ? 1
          : json['Sender'] == false
          ? 0
          : (json['Sender'] as num?)?.toInt() ?? 0,
      subject: json['Subject']?.toString() ?? '',
      body: json['Body']?.toString() ?? '',
      mailTemplateId: json['MailTemplateID'] == true
          ? 1
          : json['MailTemplateID'] == false
          ? 0
          : (json['MailTemplateID'] as num?)?.toInt() ?? 0,
    );
  }
}
