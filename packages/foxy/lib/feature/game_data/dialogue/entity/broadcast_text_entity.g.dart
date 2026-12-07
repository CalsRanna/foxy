// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_text_entity.dart';

final class BriefBroadcastTextEntity {
  final int id;
  final int languageId;
  final String maleText;
  final String femaleText;
  final String localeMaleText;
  final String localeFemaleText;

  const BriefBroadcastTextEntity({
    this.id = 0,
    this.languageId = 0,
    this.maleText = '',
    this.femaleText = '',
    this.localeMaleText = '',
    this.localeFemaleText = '',
  });

  factory BriefBroadcastTextEntity.fromJson(Map<String, dynamic> json) {
    return BriefBroadcastTextEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      languageId: json['LanguageID'] == true
          ? 1
          : json['LanguageID'] == false
          ? 0
          : (json['LanguageID'] as num?)?.toInt() ?? 0,
      maleText: json['MaleText']?.toString() ?? '',
      femaleText: json['FemaleText']?.toString() ?? '',
      localeMaleText: json['localeMaleText']?.toString() ?? '',
      localeFemaleText: json['localeFemaleText']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    languageId,
    maleText,
    femaleText,
    localeMaleText,
    localeFemaleText,
  ]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefBroadcastTextEntity &&
            id == other.id &&
            languageId == other.languageId &&
            maleText == other.maleText &&
            femaleText == other.femaleText &&
            localeMaleText == other.localeMaleText &&
            localeFemaleText == other.localeFemaleText;
  }

  @override
  String toString() {
    return 'BriefBroadcastTextEntity('
        'id: $id, '
        'languageId: $languageId, '
        'maleText: $maleText, '
        'femaleText: $femaleText, '
        'localeMaleText: $localeMaleText, '
        'localeFemaleText: $localeFemaleText'
        ')';
  }
}

mixin _BroadcastTextEntityMixin {
  @override
  int get hashCode {
    final self = this as BroadcastTextEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.languageId,
      self.maleText,
      self.femaleText,
      self.emoteId1,
      self.emoteId2,
      self.emoteId3,
      self.emoteDelay1,
      self.emoteDelay2,
      self.emoteDelay3,
      self.soundEntriesId,
      self.emotesId,
      self.flags,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as BroadcastTextEntity;
    return identical(self, other) ||
        other is BroadcastTextEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.languageId == other.languageId &&
            self.maleText == other.maleText &&
            self.femaleText == other.femaleText &&
            self.emoteId1 == other.emoteId1 &&
            self.emoteId2 == other.emoteId2 &&
            self.emoteId3 == other.emoteId3 &&
            self.emoteDelay1 == other.emoteDelay1 &&
            self.emoteDelay2 == other.emoteDelay2 &&
            self.emoteDelay3 == other.emoteDelay3 &&
            self.soundEntriesId == other.soundEntriesId &&
            self.emotesId == other.emotesId &&
            self.flags == other.flags &&
            self.verifiedBuild == other.verifiedBuild;
  }

  BroadcastTextEntity copyWith({
    int? id,
    int? languageId,
    String? maleText,
    String? femaleText,
    int? emoteId1,
    int? emoteId2,
    int? emoteId3,
    int? emoteDelay1,
    int? emoteDelay2,
    int? emoteDelay3,
    int? soundEntriesId,
    int? emotesId,
    int? flags,
    int? verifiedBuild,
  }) {
    final self = this as BroadcastTextEntity;
    return BroadcastTextEntity(
      id: id ?? self.id,
      languageId: languageId ?? self.languageId,
      maleText: maleText ?? self.maleText,
      femaleText: femaleText ?? self.femaleText,
      emoteId1: emoteId1 ?? self.emoteId1,
      emoteId2: emoteId2 ?? self.emoteId2,
      emoteId3: emoteId3 ?? self.emoteId3,
      emoteDelay1: emoteDelay1 ?? self.emoteDelay1,
      emoteDelay2: emoteDelay2 ?? self.emoteDelay2,
      emoteDelay3: emoteDelay3 ?? self.emoteDelay3,
      soundEntriesId: soundEntriesId ?? self.soundEntriesId,
      emotesId: emotesId ?? self.emotesId,
      flags: flags ?? self.flags,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as BroadcastTextEntity;
    return {
      'ID': self.id,
      'LanguageID': self.languageId,
      'MaleText': self.maleText,
      'FemaleText': self.femaleText,
      'EmoteID1': self.emoteId1,
      'EmoteID2': self.emoteId2,
      'EmoteID3': self.emoteId3,
      'EmoteDelay1': self.emoteDelay1,
      'EmoteDelay2': self.emoteDelay2,
      'EmoteDelay3': self.emoteDelay3,
      'SoundEntriesId': self.soundEntriesId,
      'EmotesID': self.emotesId,
      'Flags': self.flags,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as BroadcastTextEntity;
    return 'BroadcastTextEntity('
        'id: ${self.id}, '
        'languageId: ${self.languageId}, '
        'maleText: ${self.maleText}, '
        'femaleText: ${self.femaleText}, '
        'emoteId1: ${self.emoteId1}, '
        'emoteId2: ${self.emoteId2}, '
        'emoteId3: ${self.emoteId3}, '
        'emoteDelay1: ${self.emoteDelay1}, '
        'emoteDelay2: ${self.emoteDelay2}, '
        'emoteDelay3: ${self.emoteDelay3}, '
        'soundEntriesId: ${self.soundEntriesId}, '
        'emotesId: ${self.emotesId}, '
        'flags: ${self.flags}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static BroadcastTextEntity fromJson(Map<String, dynamic> json) {
    return BroadcastTextEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      languageId: json['LanguageID'] == true
          ? 1
          : json['LanguageID'] == false
          ? 0
          : (json['LanguageID'] as num?)?.toInt() ?? 0,
      maleText: json['MaleText']?.toString() ?? '',
      femaleText: json['FemaleText']?.toString() ?? '',
      emoteId1: json['EmoteID1'] == true
          ? 1
          : json['EmoteID1'] == false
          ? 0
          : (json['EmoteID1'] as num?)?.toInt() ?? 0,
      emoteId2: json['EmoteID2'] == true
          ? 1
          : json['EmoteID2'] == false
          ? 0
          : (json['EmoteID2'] as num?)?.toInt() ?? 0,
      emoteId3: json['EmoteID3'] == true
          ? 1
          : json['EmoteID3'] == false
          ? 0
          : (json['EmoteID3'] as num?)?.toInt() ?? 0,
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
      soundEntriesId: json['SoundEntriesId'] == true
          ? 1
          : json['SoundEntriesId'] == false
          ? 0
          : (json['SoundEntriesId'] as num?)?.toInt() ?? 0,
      emotesId: json['EmotesID'] == true
          ? 1
          : json['EmotesID'] == false
          ? 0
          : (json['EmotesID'] as num?)?.toInt() ?? 0,
      flags: json['Flags'] == true
          ? 1
          : json['Flags'] == false
          ? 0
          : (json['Flags'] as num?)?.toInt() ?? 0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
