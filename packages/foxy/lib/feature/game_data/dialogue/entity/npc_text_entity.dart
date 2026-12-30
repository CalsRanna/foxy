import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'npc_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('text0')
@FoxyBriefField.text('text1')
@FoxyBriefField.text('localeText0')
@FoxyBriefField.text('localeText1')
@FoxyFullEntity()
class NpcTextEntity with _NpcTextEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText00,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text0_0')
  final String text00;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText01,
    description: FoxyMetadataMessages.npcTextText01Description,
  )
  @FoxyFullField('text0_1')
  final String text01;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId0,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID0')
  final int broadcastTextId0;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang0,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang0')
  final int lang0;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability0,
    description: FoxyMetadataMessages.npcTextProbability0Description,
  )
  @FoxyFullField('Probability0')
  final double probability0;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm00,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em0_0')
  final int em00;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm01,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_1')
  final int em01;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm02,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em0_2')
  final int em02;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm03,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_3')
  final int em03;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm04,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em0_4')
  final int em04;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm05,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_5')
  final int em05;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText10,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text1_0')
  final String text10;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText11,
    description: FoxyMetadataMessages.npcTextText11Description,
  )
  @FoxyFullField('text1_1')
  final String text11;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId1,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID1')
  final int broadcastTextId1;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang1,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang1')
  final int lang1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability1,
    description: FoxyMetadataMessages.npcTextProbability1Description,
  )
  @FoxyFullField('Probability1')
  final double probability1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm10,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em1_0')
  final int em10;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm11,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_1')
  final int em11;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm12,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em1_2')
  final int em12;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm13,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_3')
  final int em13;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm14,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em1_4')
  final int em14;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm15,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_5')
  final int em15;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText20,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text2_0')
  final String text20;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText21,
    description: FoxyMetadataMessages.npcTextText21Description,
  )
  @FoxyFullField('text2_1')
  final String text21;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId2,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID2')
  final int broadcastTextId2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang2,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang2')
  final int lang2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability2,
    description: FoxyMetadataMessages.npcTextProbability2Description,
  )
  @FoxyFullField('Probability2')
  final double probability2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm20,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em2_0')
  final int em20;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm21,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_1')
  final int em21;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm22,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em2_2')
  final int em22;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm23,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_3')
  final int em23;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm24,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em2_4')
  final int em24;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm25,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_5')
  final int em25;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText30,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text3_0')
  final String text30;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText31,
    description: FoxyMetadataMessages.npcTextText31Description,
  )
  @FoxyFullField('text3_1')
  final String text31;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId3,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID3')
  final int broadcastTextId3;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang3,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang3')
  final int lang3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability3,
    description: FoxyMetadataMessages.npcTextProbability3Description,
  )
  @FoxyFullField('Probability3')
  final double probability3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm30,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em3_0')
  final int em30;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm31,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_1')
  final int em31;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm32,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em3_2')
  final int em32;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm33,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_3')
  final int em33;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm34,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em3_4')
  final int em34;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm35,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_5')
  final int em35;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText40,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text4_0')
  final String text40;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText41,
    description: FoxyMetadataMessages.npcTextText41Description,
  )
  @FoxyFullField('text4_1')
  final String text41;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId4,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID4')
  final int broadcastTextId4;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang4,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang4')
  final int lang4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability4,
    description: FoxyMetadataMessages.npcTextProbability4Description,
  )
  @FoxyFullField('Probability4')
  final double probability4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm40,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em4_0')
  final int em40;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm41,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_1')
  final int em41;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm42,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em4_2')
  final int em42;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm43,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_3')
  final int em43;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm44,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em4_4')
  final int em44;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm45,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_5')
  final int em45;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText50,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text5_0')
  final String text50;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText51,
    description: FoxyMetadataMessages.npcTextText51Description,
  )
  @FoxyFullField('text5_1')
  final String text51;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId5,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID5')
  final int broadcastTextId5;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang5,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang5')
  final int lang5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability5,
    description: FoxyMetadataMessages.npcTextProbability5Description,
  )
  @FoxyFullField('Probability5')
  final double probability5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm50,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em5_0')
  final int em50;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm51,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_1')
  final int em51;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm52,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em5_2')
  final int em52;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm53,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_3')
  final int em53;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm54,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em5_4')
  final int em54;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm55,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_5')
  final int em55;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText60,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text6_0')
  final String text60;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText61,
    description: FoxyMetadataMessages.npcTextText61Description,
  )
  @FoxyFullField('text6_1')
  final String text61;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId6,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID6')
  final int broadcastTextId6;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang6,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang6')
  final int lang6;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability6,
    description: FoxyMetadataMessages.npcTextProbability6Description,
  )
  @FoxyFullField('Probability6')
  final double probability6;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm60,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em6_0')
  final int em60;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm61,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_1')
  final int em61;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm62,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em6_2')
  final int em62;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm63,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_3')
  final int em63;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm64,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em6_4')
  final int em64;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm65,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_5')
  final int em65;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText70,
    description: FoxyMetadataMessages.npcTextText00Description,
  )
  @FoxyFullField('text7_0')
  final String text70;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.npcTextText71,
    description: FoxyMetadataMessages.npcTextText71Description,
  )
  @FoxyFullField('text7_1')
  final String text71;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextBroadcastTextId7,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID7')
  final int broadcastTextId7;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.npcTextLang7,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang7')
  final int lang7;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextProbability7,
    description: FoxyMetadataMessages.npcTextProbability7Description,
  )
  @FoxyFullField('Probability7')
  final double probability7;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm70,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em7_0')
  final int em70;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm71,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_1')
  final int em71;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm72,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em7_2')
  final int em72;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm73,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_3')
  final int em73;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.npcTextEm74,
    description: FoxyMetadataMessages.npcTextEm00Description,
  )
  @FoxyFullField('em7_4')
  final int em74;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.npcTextEm75,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_5')
  final int em75;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const NpcTextEntity({
    this.id = 0,
    this.text00 = '',
    this.text01 = '',
    this.broadcastTextId0 = 0,
    this.lang0 = 0,
    this.probability0 = 0,
    this.em00 = 0,
    this.em01 = 0,
    this.em02 = 0,
    this.em03 = 0,
    this.em04 = 0,
    this.em05 = 0,
    this.text10 = '',
    this.text11 = '',
    this.broadcastTextId1 = 0,
    this.lang1 = 0,
    this.probability1 = 0,
    this.em10 = 0,
    this.em11 = 0,
    this.em12 = 0,
    this.em13 = 0,
    this.em14 = 0,
    this.em15 = 0,
    this.text20 = '',
    this.text21 = '',
    this.broadcastTextId2 = 0,
    this.lang2 = 0,
    this.probability2 = 0,
    this.em20 = 0,
    this.em21 = 0,
    this.em22 = 0,
    this.em23 = 0,
    this.em24 = 0,
    this.em25 = 0,
    this.text30 = '',
    this.text31 = '',
    this.broadcastTextId3 = 0,
    this.lang3 = 0,
    this.probability3 = 0,
    this.em30 = 0,
    this.em31 = 0,
    this.em32 = 0,
    this.em33 = 0,
    this.em34 = 0,
    this.em35 = 0,
    this.text40 = '',
    this.text41 = '',
    this.broadcastTextId4 = 0,
    this.lang4 = 0,
    this.probability4 = 0,
    this.em40 = 0,
    this.em41 = 0,
    this.em42 = 0,
    this.em43 = 0,
    this.em44 = 0,
    this.em45 = 0,
    this.text50 = '',
    this.text51 = '',
    this.broadcastTextId5 = 0,
    this.lang5 = 0,
    this.probability5 = 0,
    this.em50 = 0,
    this.em51 = 0,
    this.em52 = 0,
    this.em53 = 0,
    this.em54 = 0,
    this.em55 = 0,
    this.text60 = '',
    this.text61 = '',
    this.broadcastTextId6 = 0,
    this.lang6 = 0,
    this.probability6 = 0,
    this.em60 = 0,
    this.em61 = 0,
    this.em62 = 0,
    this.em63 = 0,
    this.em64 = 0,
    this.em65 = 0,
    this.text70 = '',
    this.text71 = '',
    this.broadcastTextId7 = 0,
    this.lang7 = 0,
    this.probability7 = 0,
    this.em70 = 0,
    this.em71 = 0,
    this.em72 = 0,
    this.em73 = 0,
    this.em74 = 0,
    this.em75 = 0,
    this.verifiedBuild = 0,
  });

  factory NpcTextEntity.fromJson(Map<String, dynamic> json) =>
      _NpcTextEntityMixin.fromJson(json);
}

extension BriefNpcTextEntityDisplay on BriefNpcTextEntity {
  String get displayText =>
      displayText0.isNotEmpty ? displayText0 : displayText1;

  String get displayText0 => localeText0.isNotEmpty ? localeText0 : text0;

  String get displayText1 => localeText1.isNotEmpty ? localeText1 : text1;
}
