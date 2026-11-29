// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_details_entity.dart';

final class BriefQuestDetailsEntity {
  final int id;
  final int verifiedBuild;

  const BriefQuestDetailsEntity({this.id = 0, this.verifiedBuild = 0});

  factory BriefQuestDetailsEntity.fromJson(Map<String, dynamic> json) {
    return BriefQuestDetailsEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([id, verifiedBuild]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefQuestDetailsEntity &&
            id == other.id &&
            verifiedBuild == other.verifiedBuild;
  }

  @override
  String toString() {
    return 'BriefQuestDetailsEntity('
        'id: $id, '
        'verifiedBuild: $verifiedBuild'
        ')';
  }
}

mixin _QuestDetailsEntityMixin {
  @override
  int get hashCode {
    final self = this as QuestDetailsEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.emote1,
      self.emote2,
      self.emote3,
      self.emote4,
      self.emoteDelay1,
      self.emoteDelay2,
      self.emoteDelay3,
      self.emoteDelay4,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as QuestDetailsEntity;
    return identical(self, other) ||
        other is QuestDetailsEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.emote1 == other.emote1 &&
            self.emote2 == other.emote2 &&
            self.emote3 == other.emote3 &&
            self.emote4 == other.emote4 &&
            self.emoteDelay1 == other.emoteDelay1 &&
            self.emoteDelay2 == other.emoteDelay2 &&
            self.emoteDelay3 == other.emoteDelay3 &&
            self.emoteDelay4 == other.emoteDelay4 &&
            self.verifiedBuild == other.verifiedBuild;
  }

  QuestDetailsEntity copyWith({
    int? id,
    int? emote1,
    int? emote2,
    int? emote3,
    int? emote4,
    int? emoteDelay1,
    int? emoteDelay2,
    int? emoteDelay3,
    int? emoteDelay4,
    int? verifiedBuild,
  }) {
    final self = this as QuestDetailsEntity;
    return QuestDetailsEntity(
      id: id ?? self.id,
      emote1: emote1 ?? self.emote1,
      emote2: emote2 ?? self.emote2,
      emote3: emote3 ?? self.emote3,
      emote4: emote4 ?? self.emote4,
      emoteDelay1: emoteDelay1 ?? self.emoteDelay1,
      emoteDelay2: emoteDelay2 ?? self.emoteDelay2,
      emoteDelay3: emoteDelay3 ?? self.emoteDelay3,
      emoteDelay4: emoteDelay4 ?? self.emoteDelay4,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as QuestDetailsEntity;
    return {
      'ID': self.id,
      'Emote1': self.emote1,
      'Emote2': self.emote2,
      'Emote3': self.emote3,
      'Emote4': self.emote4,
      'EmoteDelay1': self.emoteDelay1,
      'EmoteDelay2': self.emoteDelay2,
      'EmoteDelay3': self.emoteDelay3,
      'EmoteDelay4': self.emoteDelay4,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as QuestDetailsEntity;
    return 'QuestDetailsEntity('
        'id: ${self.id}, '
        'emote1: ${self.emote1}, '
        'emote2: ${self.emote2}, '
        'emote3: ${self.emote3}, '
        'emote4: ${self.emote4}, '
        'emoteDelay1: ${self.emoteDelay1}, '
        'emoteDelay2: ${self.emoteDelay2}, '
        'emoteDelay3: ${self.emoteDelay3}, '
        'emoteDelay4: ${self.emoteDelay4}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static QuestDetailsEntity fromJson(Map<String, dynamic> json) {
    return QuestDetailsEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      emote1: json['Emote1'] == true
          ? 1
          : json['Emote1'] == false
          ? 0
          : (json['Emote1'] as num?)?.toInt() ?? 0,
      emote2: json['Emote2'] == true
          ? 1
          : json['Emote2'] == false
          ? 0
          : (json['Emote2'] as num?)?.toInt() ?? 0,
      emote3: json['Emote3'] == true
          ? 1
          : json['Emote3'] == false
          ? 0
          : (json['Emote3'] as num?)?.toInt() ?? 0,
      emote4: json['Emote4'] == true
          ? 1
          : json['Emote4'] == false
          ? 0
          : (json['Emote4'] as num?)?.toInt() ?? 0,
      emoteDelay1: json['EmoteDelay1'] == true
          ? 1
          : json['EmoteDelay1'] == false
          ? 0
          : (json['EmoteDelay1'] as num?)?.toInt() ?? 0,
      emoteDelay2: json['EmoteDelay2'] == true
          ? 1
          : json['EmoteDelay2'] == false
          ? 0
          : (json['EmoteDelay2'] as num?)?.toInt() ?? 0,
      emoteDelay3: json['EmoteDelay3'] == true
          ? 1
          : json['EmoteDelay3'] == false
          ? 0
          : (json['EmoteDelay3'] as num?)?.toInt() ?? 0,
      emoteDelay4: json['EmoteDelay4'] == true
          ? 1
          : json['EmoteDelay4'] == false
          ? 0
          : (json['EmoteDelay4'] as num?)?.toInt() ?? 0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
