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
    FoxyConstMessages.metadataNpcTextText00,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text0_0')
  final String text00;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText01,
    description: FoxyConstMessages.metadataNpcTextText01Description,
  )
  @FoxyFullField('text0_1')
  final String text01;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId0,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID0')
  final int broadcastTextId0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang0,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang0')
  final int lang0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability0,
    description: FoxyConstMessages.metadataNpcTextProbability0Description,
  )
  @FoxyFullField('Probability0')
  final double probability0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm00,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_0')
  final int em00;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm01,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_1')
  final int em01;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm02,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_2')
  final int em02;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm03,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_3')
  final int em03;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm04,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_4')
  final int em04;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm05,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_5')
  final int em05;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText10,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text1_0')
  final String text10;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText11,
    description: FoxyConstMessages.metadataNpcTextText11Description,
  )
  @FoxyFullField('text1_1')
  final String text11;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId1,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID1')
  final int broadcastTextId1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang1,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang1')
  final int lang1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability1,
    description: FoxyConstMessages.metadataNpcTextProbability1Description,
  )
  @FoxyFullField('Probability1')
  final double probability1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm10,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_0')
  final int em10;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm11,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_1')
  final int em11;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm12,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_2')
  final int em12;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm13,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_3')
  final int em13;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm14,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_4')
  final int em14;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm15,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_5')
  final int em15;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText20,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text2_0')
  final String text20;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText21,
    description: FoxyConstMessages.metadataNpcTextText21Description,
  )
  @FoxyFullField('text2_1')
  final String text21;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId2,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID2')
  final int broadcastTextId2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang2,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang2')
  final int lang2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability2,
    description: FoxyConstMessages.metadataNpcTextProbability2Description,
  )
  @FoxyFullField('Probability2')
  final double probability2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm20,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_0')
  final int em20;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm21,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_1')
  final int em21;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm22,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_2')
  final int em22;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm23,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_3')
  final int em23;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm24,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_4')
  final int em24;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm25,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_5')
  final int em25;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText30,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text3_0')
  final String text30;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText31,
    description: FoxyConstMessages.metadataNpcTextText31Description,
  )
  @FoxyFullField('text3_1')
  final String text31;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId3,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID3')
  final int broadcastTextId3;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang3,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang3')
  final int lang3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability3,
    description: FoxyConstMessages.metadataNpcTextProbability3Description,
  )
  @FoxyFullField('Probability3')
  final double probability3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm30,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_0')
  final int em30;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm31,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_1')
  final int em31;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm32,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_2')
  final int em32;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm33,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_3')
  final int em33;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm34,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_4')
  final int em34;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm35,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_5')
  final int em35;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText40,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text4_0')
  final String text40;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText41,
    description: FoxyConstMessages.metadataNpcTextText41Description,
  )
  @FoxyFullField('text4_1')
  final String text41;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId4,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID4')
  final int broadcastTextId4;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang4,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang4')
  final int lang4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability4,
    description: FoxyConstMessages.metadataNpcTextProbability4Description,
  )
  @FoxyFullField('Probability4')
  final double probability4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm40,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_0')
  final int em40;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm41,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_1')
  final int em41;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm42,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_2')
  final int em42;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm43,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_3')
  final int em43;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm44,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_4')
  final int em44;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm45,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_5')
  final int em45;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText50,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text5_0')
  final String text50;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText51,
    description: FoxyConstMessages.metadataNpcTextText51Description,
  )
  @FoxyFullField('text5_1')
  final String text51;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId5,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID5')
  final int broadcastTextId5;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang5,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang5')
  final int lang5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability5,
    description: FoxyConstMessages.metadataNpcTextProbability5Description,
  )
  @FoxyFullField('Probability5')
  final double probability5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm50,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_0')
  final int em50;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm51,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_1')
  final int em51;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm52,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_2')
  final int em52;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm53,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_3')
  final int em53;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm54,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_4')
  final int em54;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm55,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_5')
  final int em55;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText60,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text6_0')
  final String text60;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText61,
    description: FoxyConstMessages.metadataNpcTextText61Description,
  )
  @FoxyFullField('text6_1')
  final String text61;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId6,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID6')
  final int broadcastTextId6;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang6,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang6')
  final int lang6;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability6,
    description: FoxyConstMessages.metadataNpcTextProbability6Description,
  )
  @FoxyFullField('Probability6')
  final double probability6;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm60,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_0')
  final int em60;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm61,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_1')
  final int em61;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm62,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_2')
  final int em62;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm63,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_3')
  final int em63;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm64,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_4')
  final int em64;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm65,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_5')
  final int em65;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText70,
    description: FoxyConstMessages.metadataNpcTextText00Description,
  )
  @FoxyFullField('text7_0')
  final String text70;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataNpcTextText71,
    description: FoxyConstMessages.metadataNpcTextText71Description,
  )
  @FoxyFullField('text7_1')
  final String text71;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextBroadcastTextId7,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID7')
  final int broadcastTextId7;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataNpcTextLang7,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang7')
  final int lang7;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextProbability7,
    description: FoxyConstMessages.metadataNpcTextProbability7Description,
  )
  @FoxyFullField('Probability7')
  final double probability7;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm70,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_0')
  final int em70;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm71,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_1')
  final int em71;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm72,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_2')
  final int em72;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm73,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_3')
  final int em73;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataNpcTextEm74,
    description: FoxyConstMessages.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_4')
  final int em74;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataNpcTextEm75,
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
