// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'npc_text_entity.dart';

final class BriefNpcTextEntity {
  final int id;
  final String text0;
  final String text1;
  final String localeText0;
  final String localeText1;

  const BriefNpcTextEntity({
    this.id = 0,
    this.text0 = '',
    this.text1 = '',
    this.localeText0 = '',
    this.localeText1 = '',
  });

  factory BriefNpcTextEntity.fromJson(Map<String, dynamic> json) {
    return BriefNpcTextEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      text0: json['text0']?.toString() ?? '',
      text1: json['text1']?.toString() ?? '',
      localeText0: json['localeText0']?.toString() ?? '',
      localeText1: json['localeText1']?.toString() ?? '',
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([id, text0, text1, localeText0, localeText1]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefNpcTextEntity &&
            id == other.id &&
            text0 == other.text0 &&
            text1 == other.text1 &&
            localeText0 == other.localeText0 &&
            localeText1 == other.localeText1;
  }

  @override
  String toString() {
    return 'BriefNpcTextEntity('
        'id: $id, '
        'text0: $text0, '
        'text1: $text1, '
        'localeText0: $localeText0, '
        'localeText1: $localeText1'
        ')';
  }
}

mixin _NpcTextEntityMixin {
  @override
  int get hashCode {
    final self = this as NpcTextEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.text00,
      self.text01,
      self.broadcastTextId0,
      self.lang0,
      self.probability0,
      self.em00,
      self.em01,
      self.em02,
      self.em03,
      self.em04,
      self.em05,
      self.text10,
      self.text11,
      self.broadcastTextId1,
      self.lang1,
      self.probability1,
      self.em10,
      self.em11,
      self.em12,
      self.em13,
      self.em14,
      self.em15,
      self.text20,
      self.text21,
      self.broadcastTextId2,
      self.lang2,
      self.probability2,
      self.em20,
      self.em21,
      self.em22,
      self.em23,
      self.em24,
      self.em25,
      self.text30,
      self.text31,
      self.broadcastTextId3,
      self.lang3,
      self.probability3,
      self.em30,
      self.em31,
      self.em32,
      self.em33,
      self.em34,
      self.em35,
      self.text40,
      self.text41,
      self.broadcastTextId4,
      self.lang4,
      self.probability4,
      self.em40,
      self.em41,
      self.em42,
      self.em43,
      self.em44,
      self.em45,
      self.text50,
      self.text51,
      self.broadcastTextId5,
      self.lang5,
      self.probability5,
      self.em50,
      self.em51,
      self.em52,
      self.em53,
      self.em54,
      self.em55,
      self.text60,
      self.text61,
      self.broadcastTextId6,
      self.lang6,
      self.probability6,
      self.em60,
      self.em61,
      self.em62,
      self.em63,
      self.em64,
      self.em65,
      self.text70,
      self.text71,
      self.broadcastTextId7,
      self.lang7,
      self.probability7,
      self.em70,
      self.em71,
      self.em72,
      self.em73,
      self.em74,
      self.em75,
      self.verifiedBuild,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as NpcTextEntity;
    return identical(self, other) ||
        other is NpcTextEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.text00 == other.text00 &&
            self.text01 == other.text01 &&
            self.broadcastTextId0 == other.broadcastTextId0 &&
            self.lang0 == other.lang0 &&
            self.probability0 == other.probability0 &&
            self.em00 == other.em00 &&
            self.em01 == other.em01 &&
            self.em02 == other.em02 &&
            self.em03 == other.em03 &&
            self.em04 == other.em04 &&
            self.em05 == other.em05 &&
            self.text10 == other.text10 &&
            self.text11 == other.text11 &&
            self.broadcastTextId1 == other.broadcastTextId1 &&
            self.lang1 == other.lang1 &&
            self.probability1 == other.probability1 &&
            self.em10 == other.em10 &&
            self.em11 == other.em11 &&
            self.em12 == other.em12 &&
            self.em13 == other.em13 &&
            self.em14 == other.em14 &&
            self.em15 == other.em15 &&
            self.text20 == other.text20 &&
            self.text21 == other.text21 &&
            self.broadcastTextId2 == other.broadcastTextId2 &&
            self.lang2 == other.lang2 &&
            self.probability2 == other.probability2 &&
            self.em20 == other.em20 &&
            self.em21 == other.em21 &&
            self.em22 == other.em22 &&
            self.em23 == other.em23 &&
            self.em24 == other.em24 &&
            self.em25 == other.em25 &&
            self.text30 == other.text30 &&
            self.text31 == other.text31 &&
            self.broadcastTextId3 == other.broadcastTextId3 &&
            self.lang3 == other.lang3 &&
            self.probability3 == other.probability3 &&
            self.em30 == other.em30 &&
            self.em31 == other.em31 &&
            self.em32 == other.em32 &&
            self.em33 == other.em33 &&
            self.em34 == other.em34 &&
            self.em35 == other.em35 &&
            self.text40 == other.text40 &&
            self.text41 == other.text41 &&
            self.broadcastTextId4 == other.broadcastTextId4 &&
            self.lang4 == other.lang4 &&
            self.probability4 == other.probability4 &&
            self.em40 == other.em40 &&
            self.em41 == other.em41 &&
            self.em42 == other.em42 &&
            self.em43 == other.em43 &&
            self.em44 == other.em44 &&
            self.em45 == other.em45 &&
            self.text50 == other.text50 &&
            self.text51 == other.text51 &&
            self.broadcastTextId5 == other.broadcastTextId5 &&
            self.lang5 == other.lang5 &&
            self.probability5 == other.probability5 &&
            self.em50 == other.em50 &&
            self.em51 == other.em51 &&
            self.em52 == other.em52 &&
            self.em53 == other.em53 &&
            self.em54 == other.em54 &&
            self.em55 == other.em55 &&
            self.text60 == other.text60 &&
            self.text61 == other.text61 &&
            self.broadcastTextId6 == other.broadcastTextId6 &&
            self.lang6 == other.lang6 &&
            self.probability6 == other.probability6 &&
            self.em60 == other.em60 &&
            self.em61 == other.em61 &&
            self.em62 == other.em62 &&
            self.em63 == other.em63 &&
            self.em64 == other.em64 &&
            self.em65 == other.em65 &&
            self.text70 == other.text70 &&
            self.text71 == other.text71 &&
            self.broadcastTextId7 == other.broadcastTextId7 &&
            self.lang7 == other.lang7 &&
            self.probability7 == other.probability7 &&
            self.em70 == other.em70 &&
            self.em71 == other.em71 &&
            self.em72 == other.em72 &&
            self.em73 == other.em73 &&
            self.em74 == other.em74 &&
            self.em75 == other.em75 &&
            self.verifiedBuild == other.verifiedBuild;
  }

  NpcTextEntity copyWith({
    int? id,
    String? text00,
    String? text01,
    int? broadcastTextId0,
    int? lang0,
    double? probability0,
    int? em00,
    int? em01,
    int? em02,
    int? em03,
    int? em04,
    int? em05,
    String? text10,
    String? text11,
    int? broadcastTextId1,
    int? lang1,
    double? probability1,
    int? em10,
    int? em11,
    int? em12,
    int? em13,
    int? em14,
    int? em15,
    String? text20,
    String? text21,
    int? broadcastTextId2,
    int? lang2,
    double? probability2,
    int? em20,
    int? em21,
    int? em22,
    int? em23,
    int? em24,
    int? em25,
    String? text30,
    String? text31,
    int? broadcastTextId3,
    int? lang3,
    double? probability3,
    int? em30,
    int? em31,
    int? em32,
    int? em33,
    int? em34,
    int? em35,
    String? text40,
    String? text41,
    int? broadcastTextId4,
    int? lang4,
    double? probability4,
    int? em40,
    int? em41,
    int? em42,
    int? em43,
    int? em44,
    int? em45,
    String? text50,
    String? text51,
    int? broadcastTextId5,
    int? lang5,
    double? probability5,
    int? em50,
    int? em51,
    int? em52,
    int? em53,
    int? em54,
    int? em55,
    String? text60,
    String? text61,
    int? broadcastTextId6,
    int? lang6,
    double? probability6,
    int? em60,
    int? em61,
    int? em62,
    int? em63,
    int? em64,
    int? em65,
    String? text70,
    String? text71,
    int? broadcastTextId7,
    int? lang7,
    double? probability7,
    int? em70,
    int? em71,
    int? em72,
    int? em73,
    int? em74,
    int? em75,
    int? verifiedBuild,
  }) {
    final self = this as NpcTextEntity;
    return NpcTextEntity(
      id: id ?? self.id,
      text00: text00 ?? self.text00,
      text01: text01 ?? self.text01,
      broadcastTextId0: broadcastTextId0 ?? self.broadcastTextId0,
      lang0: lang0 ?? self.lang0,
      probability0: probability0 ?? self.probability0,
      em00: em00 ?? self.em00,
      em01: em01 ?? self.em01,
      em02: em02 ?? self.em02,
      em03: em03 ?? self.em03,
      em04: em04 ?? self.em04,
      em05: em05 ?? self.em05,
      text10: text10 ?? self.text10,
      text11: text11 ?? self.text11,
      broadcastTextId1: broadcastTextId1 ?? self.broadcastTextId1,
      lang1: lang1 ?? self.lang1,
      probability1: probability1 ?? self.probability1,
      em10: em10 ?? self.em10,
      em11: em11 ?? self.em11,
      em12: em12 ?? self.em12,
      em13: em13 ?? self.em13,
      em14: em14 ?? self.em14,
      em15: em15 ?? self.em15,
      text20: text20 ?? self.text20,
      text21: text21 ?? self.text21,
      broadcastTextId2: broadcastTextId2 ?? self.broadcastTextId2,
      lang2: lang2 ?? self.lang2,
      probability2: probability2 ?? self.probability2,
      em20: em20 ?? self.em20,
      em21: em21 ?? self.em21,
      em22: em22 ?? self.em22,
      em23: em23 ?? self.em23,
      em24: em24 ?? self.em24,
      em25: em25 ?? self.em25,
      text30: text30 ?? self.text30,
      text31: text31 ?? self.text31,
      broadcastTextId3: broadcastTextId3 ?? self.broadcastTextId3,
      lang3: lang3 ?? self.lang3,
      probability3: probability3 ?? self.probability3,
      em30: em30 ?? self.em30,
      em31: em31 ?? self.em31,
      em32: em32 ?? self.em32,
      em33: em33 ?? self.em33,
      em34: em34 ?? self.em34,
      em35: em35 ?? self.em35,
      text40: text40 ?? self.text40,
      text41: text41 ?? self.text41,
      broadcastTextId4: broadcastTextId4 ?? self.broadcastTextId4,
      lang4: lang4 ?? self.lang4,
      probability4: probability4 ?? self.probability4,
      em40: em40 ?? self.em40,
      em41: em41 ?? self.em41,
      em42: em42 ?? self.em42,
      em43: em43 ?? self.em43,
      em44: em44 ?? self.em44,
      em45: em45 ?? self.em45,
      text50: text50 ?? self.text50,
      text51: text51 ?? self.text51,
      broadcastTextId5: broadcastTextId5 ?? self.broadcastTextId5,
      lang5: lang5 ?? self.lang5,
      probability5: probability5 ?? self.probability5,
      em50: em50 ?? self.em50,
      em51: em51 ?? self.em51,
      em52: em52 ?? self.em52,
      em53: em53 ?? self.em53,
      em54: em54 ?? self.em54,
      em55: em55 ?? self.em55,
      text60: text60 ?? self.text60,
      text61: text61 ?? self.text61,
      broadcastTextId6: broadcastTextId6 ?? self.broadcastTextId6,
      lang6: lang6 ?? self.lang6,
      probability6: probability6 ?? self.probability6,
      em60: em60 ?? self.em60,
      em61: em61 ?? self.em61,
      em62: em62 ?? self.em62,
      em63: em63 ?? self.em63,
      em64: em64 ?? self.em64,
      em65: em65 ?? self.em65,
      text70: text70 ?? self.text70,
      text71: text71 ?? self.text71,
      broadcastTextId7: broadcastTextId7 ?? self.broadcastTextId7,
      lang7: lang7 ?? self.lang7,
      probability7: probability7 ?? self.probability7,
      em70: em70 ?? self.em70,
      em71: em71 ?? self.em71,
      em72: em72 ?? self.em72,
      em73: em73 ?? self.em73,
      em74: em74 ?? self.em74,
      em75: em75 ?? self.em75,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as NpcTextEntity;
    return {
      'ID': self.id,
      'text0_0': self.text00,
      'text0_1': self.text01,
      'BroadcastTextID0': self.broadcastTextId0,
      'lang0': self.lang0,
      'Probability0': self.probability0,
      'em0_0': self.em00,
      'em0_1': self.em01,
      'em0_2': self.em02,
      'em0_3': self.em03,
      'em0_4': self.em04,
      'em0_5': self.em05,
      'text1_0': self.text10,
      'text1_1': self.text11,
      'BroadcastTextID1': self.broadcastTextId1,
      'lang1': self.lang1,
      'Probability1': self.probability1,
      'em1_0': self.em10,
      'em1_1': self.em11,
      'em1_2': self.em12,
      'em1_3': self.em13,
      'em1_4': self.em14,
      'em1_5': self.em15,
      'text2_0': self.text20,
      'text2_1': self.text21,
      'BroadcastTextID2': self.broadcastTextId2,
      'lang2': self.lang2,
      'Probability2': self.probability2,
      'em2_0': self.em20,
      'em2_1': self.em21,
      'em2_2': self.em22,
      'em2_3': self.em23,
      'em2_4': self.em24,
      'em2_5': self.em25,
      'text3_0': self.text30,
      'text3_1': self.text31,
      'BroadcastTextID3': self.broadcastTextId3,
      'lang3': self.lang3,
      'Probability3': self.probability3,
      'em3_0': self.em30,
      'em3_1': self.em31,
      'em3_2': self.em32,
      'em3_3': self.em33,
      'em3_4': self.em34,
      'em3_5': self.em35,
      'text4_0': self.text40,
      'text4_1': self.text41,
      'BroadcastTextID4': self.broadcastTextId4,
      'lang4': self.lang4,
      'Probability4': self.probability4,
      'em4_0': self.em40,
      'em4_1': self.em41,
      'em4_2': self.em42,
      'em4_3': self.em43,
      'em4_4': self.em44,
      'em4_5': self.em45,
      'text5_0': self.text50,
      'text5_1': self.text51,
      'BroadcastTextID5': self.broadcastTextId5,
      'lang5': self.lang5,
      'Probability5': self.probability5,
      'em5_0': self.em50,
      'em5_1': self.em51,
      'em5_2': self.em52,
      'em5_3': self.em53,
      'em5_4': self.em54,
      'em5_5': self.em55,
      'text6_0': self.text60,
      'text6_1': self.text61,
      'BroadcastTextID6': self.broadcastTextId6,
      'lang6': self.lang6,
      'Probability6': self.probability6,
      'em6_0': self.em60,
      'em6_1': self.em61,
      'em6_2': self.em62,
      'em6_3': self.em63,
      'em6_4': self.em64,
      'em6_5': self.em65,
      'text7_0': self.text70,
      'text7_1': self.text71,
      'BroadcastTextID7': self.broadcastTextId7,
      'lang7': self.lang7,
      'Probability7': self.probability7,
      'em7_0': self.em70,
      'em7_1': self.em71,
      'em7_2': self.em72,
      'em7_3': self.em73,
      'em7_4': self.em74,
      'em7_5': self.em75,
      'VerifiedBuild': self.verifiedBuild,
    };
  }

  @override
  String toString() {
    final self = this as NpcTextEntity;
    return 'NpcTextEntity('
        'id: ${self.id}, '
        'text00: ${self.text00}, '
        'text01: ${self.text01}, '
        'broadcastTextId0: ${self.broadcastTextId0}, '
        'lang0: ${self.lang0}, '
        'probability0: ${self.probability0}, '
        'em00: ${self.em00}, '
        'em01: ${self.em01}, '
        'em02: ${self.em02}, '
        'em03: ${self.em03}, '
        'em04: ${self.em04}, '
        'em05: ${self.em05}, '
        'text10: ${self.text10}, '
        'text11: ${self.text11}, '
        'broadcastTextId1: ${self.broadcastTextId1}, '
        'lang1: ${self.lang1}, '
        'probability1: ${self.probability1}, '
        'em10: ${self.em10}, '
        'em11: ${self.em11}, '
        'em12: ${self.em12}, '
        'em13: ${self.em13}, '
        'em14: ${self.em14}, '
        'em15: ${self.em15}, '
        'text20: ${self.text20}, '
        'text21: ${self.text21}, '
        'broadcastTextId2: ${self.broadcastTextId2}, '
        'lang2: ${self.lang2}, '
        'probability2: ${self.probability2}, '
        'em20: ${self.em20}, '
        'em21: ${self.em21}, '
        'em22: ${self.em22}, '
        'em23: ${self.em23}, '
        'em24: ${self.em24}, '
        'em25: ${self.em25}, '
        'text30: ${self.text30}, '
        'text31: ${self.text31}, '
        'broadcastTextId3: ${self.broadcastTextId3}, '
        'lang3: ${self.lang3}, '
        'probability3: ${self.probability3}, '
        'em30: ${self.em30}, '
        'em31: ${self.em31}, '
        'em32: ${self.em32}, '
        'em33: ${self.em33}, '
        'em34: ${self.em34}, '
        'em35: ${self.em35}, '
        'text40: ${self.text40}, '
        'text41: ${self.text41}, '
        'broadcastTextId4: ${self.broadcastTextId4}, '
        'lang4: ${self.lang4}, '
        'probability4: ${self.probability4}, '
        'em40: ${self.em40}, '
        'em41: ${self.em41}, '
        'em42: ${self.em42}, '
        'em43: ${self.em43}, '
        'em44: ${self.em44}, '
        'em45: ${self.em45}, '
        'text50: ${self.text50}, '
        'text51: ${self.text51}, '
        'broadcastTextId5: ${self.broadcastTextId5}, '
        'lang5: ${self.lang5}, '
        'probability5: ${self.probability5}, '
        'em50: ${self.em50}, '
        'em51: ${self.em51}, '
        'em52: ${self.em52}, '
        'em53: ${self.em53}, '
        'em54: ${self.em54}, '
        'em55: ${self.em55}, '
        'text60: ${self.text60}, '
        'text61: ${self.text61}, '
        'broadcastTextId6: ${self.broadcastTextId6}, '
        'lang6: ${self.lang6}, '
        'probability6: ${self.probability6}, '
        'em60: ${self.em60}, '
        'em61: ${self.em61}, '
        'em62: ${self.em62}, '
        'em63: ${self.em63}, '
        'em64: ${self.em64}, '
        'em65: ${self.em65}, '
        'text70: ${self.text70}, '
        'text71: ${self.text71}, '
        'broadcastTextId7: ${self.broadcastTextId7}, '
        'lang7: ${self.lang7}, '
        'probability7: ${self.probability7}, '
        'em70: ${self.em70}, '
        'em71: ${self.em71}, '
        'em72: ${self.em72}, '
        'em73: ${self.em73}, '
        'em74: ${self.em74}, '
        'em75: ${self.em75}, '
        'verifiedBuild: ${self.verifiedBuild}'
        ')';
  }

  static NpcTextEntity fromJson(Map<String, dynamic> json) {
    return NpcTextEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      text00: json['text0_0']?.toString() ?? '',
      text01: json['text0_1']?.toString() ?? '',
      broadcastTextId0: json['BroadcastTextID0'] == true
          ? 1
          : json['BroadcastTextID0'] == false
          ? 0
          : (json['BroadcastTextID0'] as num?)?.toInt() ?? 0,
      lang0: json['lang0'] == true
          ? 1
          : json['lang0'] == false
          ? 0
          : (json['lang0'] as num?)?.toInt() ?? 0,
      probability0: (json['Probability0'] as num?)?.toDouble() ?? 0.0,
      em00: json['em0_0'] == true
          ? 1
          : json['em0_0'] == false
          ? 0
          : (json['em0_0'] as num?)?.toInt() ?? 0,
      em01: json['em0_1'] == true
          ? 1
          : json['em0_1'] == false
          ? 0
          : (json['em0_1'] as num?)?.toInt() ?? 0,
      em02: json['em0_2'] == true
          ? 1
          : json['em0_2'] == false
          ? 0
          : (json['em0_2'] as num?)?.toInt() ?? 0,
      em03: json['em0_3'] == true
          ? 1
          : json['em0_3'] == false
          ? 0
          : (json['em0_3'] as num?)?.toInt() ?? 0,
      em04: json['em0_4'] == true
          ? 1
          : json['em0_4'] == false
          ? 0
          : (json['em0_4'] as num?)?.toInt() ?? 0,
      em05: json['em0_5'] == true
          ? 1
          : json['em0_5'] == false
          ? 0
          : (json['em0_5'] as num?)?.toInt() ?? 0,
      text10: json['text1_0']?.toString() ?? '',
      text11: json['text1_1']?.toString() ?? '',
      broadcastTextId1: json['BroadcastTextID1'] == true
          ? 1
          : json['BroadcastTextID1'] == false
          ? 0
          : (json['BroadcastTextID1'] as num?)?.toInt() ?? 0,
      lang1: json['lang1'] == true
          ? 1
          : json['lang1'] == false
          ? 0
          : (json['lang1'] as num?)?.toInt() ?? 0,
      probability1: (json['Probability1'] as num?)?.toDouble() ?? 0.0,
      em10: json['em1_0'] == true
          ? 1
          : json['em1_0'] == false
          ? 0
          : (json['em1_0'] as num?)?.toInt() ?? 0,
      em11: json['em1_1'] == true
          ? 1
          : json['em1_1'] == false
          ? 0
          : (json['em1_1'] as num?)?.toInt() ?? 0,
      em12: json['em1_2'] == true
          ? 1
          : json['em1_2'] == false
          ? 0
          : (json['em1_2'] as num?)?.toInt() ?? 0,
      em13: json['em1_3'] == true
          ? 1
          : json['em1_3'] == false
          ? 0
          : (json['em1_3'] as num?)?.toInt() ?? 0,
      em14: json['em1_4'] == true
          ? 1
          : json['em1_4'] == false
          ? 0
          : (json['em1_4'] as num?)?.toInt() ?? 0,
      em15: json['em1_5'] == true
          ? 1
          : json['em1_5'] == false
          ? 0
          : (json['em1_5'] as num?)?.toInt() ?? 0,
      text20: json['text2_0']?.toString() ?? '',
      text21: json['text2_1']?.toString() ?? '',
      broadcastTextId2: json['BroadcastTextID2'] == true
          ? 1
          : json['BroadcastTextID2'] == false
          ? 0
          : (json['BroadcastTextID2'] as num?)?.toInt() ?? 0,
      lang2: json['lang2'] == true
          ? 1
          : json['lang2'] == false
          ? 0
          : (json['lang2'] as num?)?.toInt() ?? 0,
      probability2: (json['Probability2'] as num?)?.toDouble() ?? 0.0,
      em20: json['em2_0'] == true
          ? 1
          : json['em2_0'] == false
          ? 0
          : (json['em2_0'] as num?)?.toInt() ?? 0,
      em21: json['em2_1'] == true
          ? 1
          : json['em2_1'] == false
          ? 0
          : (json['em2_1'] as num?)?.toInt() ?? 0,
      em22: json['em2_2'] == true
          ? 1
          : json['em2_2'] == false
          ? 0
          : (json['em2_2'] as num?)?.toInt() ?? 0,
      em23: json['em2_3'] == true
          ? 1
          : json['em2_3'] == false
          ? 0
          : (json['em2_3'] as num?)?.toInt() ?? 0,
      em24: json['em2_4'] == true
          ? 1
          : json['em2_4'] == false
          ? 0
          : (json['em2_4'] as num?)?.toInt() ?? 0,
      em25: json['em2_5'] == true
          ? 1
          : json['em2_5'] == false
          ? 0
          : (json['em2_5'] as num?)?.toInt() ?? 0,
      text30: json['text3_0']?.toString() ?? '',
      text31: json['text3_1']?.toString() ?? '',
      broadcastTextId3: json['BroadcastTextID3'] == true
          ? 1
          : json['BroadcastTextID3'] == false
          ? 0
          : (json['BroadcastTextID3'] as num?)?.toInt() ?? 0,
      lang3: json['lang3'] == true
          ? 1
          : json['lang3'] == false
          ? 0
          : (json['lang3'] as num?)?.toInt() ?? 0,
      probability3: (json['Probability3'] as num?)?.toDouble() ?? 0.0,
      em30: json['em3_0'] == true
          ? 1
          : json['em3_0'] == false
          ? 0
          : (json['em3_0'] as num?)?.toInt() ?? 0,
      em31: json['em3_1'] == true
          ? 1
          : json['em3_1'] == false
          ? 0
          : (json['em3_1'] as num?)?.toInt() ?? 0,
      em32: json['em3_2'] == true
          ? 1
          : json['em3_2'] == false
          ? 0
          : (json['em3_2'] as num?)?.toInt() ?? 0,
      em33: json['em3_3'] == true
          ? 1
          : json['em3_3'] == false
          ? 0
          : (json['em3_3'] as num?)?.toInt() ?? 0,
      em34: json['em3_4'] == true
          ? 1
          : json['em3_4'] == false
          ? 0
          : (json['em3_4'] as num?)?.toInt() ?? 0,
      em35: json['em3_5'] == true
          ? 1
          : json['em3_5'] == false
          ? 0
          : (json['em3_5'] as num?)?.toInt() ?? 0,
      text40: json['text4_0']?.toString() ?? '',
      text41: json['text4_1']?.toString() ?? '',
      broadcastTextId4: json['BroadcastTextID4'] == true
          ? 1
          : json['BroadcastTextID4'] == false
          ? 0
          : (json['BroadcastTextID4'] as num?)?.toInt() ?? 0,
      lang4: json['lang4'] == true
          ? 1
          : json['lang4'] == false
          ? 0
          : (json['lang4'] as num?)?.toInt() ?? 0,
      probability4: (json['Probability4'] as num?)?.toDouble() ?? 0.0,
      em40: json['em4_0'] == true
          ? 1
          : json['em4_0'] == false
          ? 0
          : (json['em4_0'] as num?)?.toInt() ?? 0,
      em41: json['em4_1'] == true
          ? 1
          : json['em4_1'] == false
          ? 0
          : (json['em4_1'] as num?)?.toInt() ?? 0,
      em42: json['em4_2'] == true
          ? 1
          : json['em4_2'] == false
          ? 0
          : (json['em4_2'] as num?)?.toInt() ?? 0,
      em43: json['em4_3'] == true
          ? 1
          : json['em4_3'] == false
          ? 0
          : (json['em4_3'] as num?)?.toInt() ?? 0,
      em44: json['em4_4'] == true
          ? 1
          : json['em4_4'] == false
          ? 0
          : (json['em4_4'] as num?)?.toInt() ?? 0,
      em45: json['em4_5'] == true
          ? 1
          : json['em4_5'] == false
          ? 0
          : (json['em4_5'] as num?)?.toInt() ?? 0,
      text50: json['text5_0']?.toString() ?? '',
      text51: json['text5_1']?.toString() ?? '',
      broadcastTextId5: json['BroadcastTextID5'] == true
          ? 1
          : json['BroadcastTextID5'] == false
          ? 0
          : (json['BroadcastTextID5'] as num?)?.toInt() ?? 0,
      lang5: json['lang5'] == true
          ? 1
          : json['lang5'] == false
          ? 0
          : (json['lang5'] as num?)?.toInt() ?? 0,
      probability5: (json['Probability5'] as num?)?.toDouble() ?? 0.0,
      em50: json['em5_0'] == true
          ? 1
          : json['em5_0'] == false
          ? 0
          : (json['em5_0'] as num?)?.toInt() ?? 0,
      em51: json['em5_1'] == true
          ? 1
          : json['em5_1'] == false
          ? 0
          : (json['em5_1'] as num?)?.toInt() ?? 0,
      em52: json['em5_2'] == true
          ? 1
          : json['em5_2'] == false
          ? 0
          : (json['em5_2'] as num?)?.toInt() ?? 0,
      em53: json['em5_3'] == true
          ? 1
          : json['em5_3'] == false
          ? 0
          : (json['em5_3'] as num?)?.toInt() ?? 0,
      em54: json['em5_4'] == true
          ? 1
          : json['em5_4'] == false
          ? 0
          : (json['em5_4'] as num?)?.toInt() ?? 0,
      em55: json['em5_5'] == true
          ? 1
          : json['em5_5'] == false
          ? 0
          : (json['em5_5'] as num?)?.toInt() ?? 0,
      text60: json['text6_0']?.toString() ?? '',
      text61: json['text6_1']?.toString() ?? '',
      broadcastTextId6: json['BroadcastTextID6'] == true
          ? 1
          : json['BroadcastTextID6'] == false
          ? 0
          : (json['BroadcastTextID6'] as num?)?.toInt() ?? 0,
      lang6: json['lang6'] == true
          ? 1
          : json['lang6'] == false
          ? 0
          : (json['lang6'] as num?)?.toInt() ?? 0,
      probability6: (json['Probability6'] as num?)?.toDouble() ?? 0.0,
      em60: json['em6_0'] == true
          ? 1
          : json['em6_0'] == false
          ? 0
          : (json['em6_0'] as num?)?.toInt() ?? 0,
      em61: json['em6_1'] == true
          ? 1
          : json['em6_1'] == false
          ? 0
          : (json['em6_1'] as num?)?.toInt() ?? 0,
      em62: json['em6_2'] == true
          ? 1
          : json['em6_2'] == false
          ? 0
          : (json['em6_2'] as num?)?.toInt() ?? 0,
      em63: json['em6_3'] == true
          ? 1
          : json['em6_3'] == false
          ? 0
          : (json['em6_3'] as num?)?.toInt() ?? 0,
      em64: json['em6_4'] == true
          ? 1
          : json['em6_4'] == false
          ? 0
          : (json['em6_4'] as num?)?.toInt() ?? 0,
      em65: json['em6_5'] == true
          ? 1
          : json['em6_5'] == false
          ? 0
          : (json['em6_5'] as num?)?.toInt() ?? 0,
      text70: json['text7_0']?.toString() ?? '',
      text71: json['text7_1']?.toString() ?? '',
      broadcastTextId7: json['BroadcastTextID7'] == true
          ? 1
          : json['BroadcastTextID7'] == false
          ? 0
          : (json['BroadcastTextID7'] as num?)?.toInt() ?? 0,
      lang7: json['lang7'] == true
          ? 1
          : json['lang7'] == false
          ? 0
          : (json['lang7'] as num?)?.toInt() ?? 0,
      probability7: (json['Probability7'] as num?)?.toDouble() ?? 0.0,
      em70: json['em7_0'] == true
          ? 1
          : json['em7_0'] == false
          ? 0
          : (json['em7_0'] as num?)?.toInt() ?? 0,
      em71: json['em7_1'] == true
          ? 1
          : json['em7_1'] == false
          ? 0
          : (json['em7_1'] as num?)?.toInt() ?? 0,
      em72: json['em7_2'] == true
          ? 1
          : json['em7_2'] == false
          ? 0
          : (json['em7_2'] as num?)?.toInt() ?? 0,
      em73: json['em7_3'] == true
          ? 1
          : json['em7_3'] == false
          ? 0
          : (json['em7_3'] as num?)?.toInt() ?? 0,
      em74: json['em7_4'] == true
          ? 1
          : json['em7_4'] == false
          ? 0
          : (json['em7_4'] as num?)?.toInt() ?? 0,
      em75: json['em7_5'] == true
          ? 1
          : json['em7_5'] == false
          ? 0
          : (json['em7_5'] as num?)?.toInt() ?? 0,
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt() ?? 0,
    );
  }
}
