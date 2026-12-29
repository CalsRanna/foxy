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
    FoxyDefaults.metadataNpcTextText00,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text0_0')
  final String text00;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText01,
    description: FoxyDefaults.metadataNpcTextText01Description,
  )
  @FoxyFullField('text0_1')
  final String text01;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId0,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID0')
  final int broadcastTextId0;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang0,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang0')
  final int lang0;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability0,
    description: FoxyDefaults.metadataNpcTextProbability0Description,
  )
  @FoxyFullField('Probability0')
  final double probability0;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm00,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_0')
  final int em00;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm01,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_1')
  final int em01;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm02,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_2')
  final int em02;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm03,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_3')
  final int em03;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm04,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em0_4')
  final int em04;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm05,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em0_5')
  final int em05;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText10,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text1_0')
  final String text10;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText11,
    description: FoxyDefaults.metadataNpcTextText11Description,
  )
  @FoxyFullField('text1_1')
  final String text11;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId1,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID1')
  final int broadcastTextId1;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang1,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang1')
  final int lang1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability1,
    description: FoxyDefaults.metadataNpcTextProbability1Description,
  )
  @FoxyFullField('Probability1')
  final double probability1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm10,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_0')
  final int em10;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm11,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_1')
  final int em11;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm12,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_2')
  final int em12;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm13,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_3')
  final int em13;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm14,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em1_4')
  final int em14;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm15,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em1_5')
  final int em15;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText20,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text2_0')
  final String text20;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText21,
    description: FoxyDefaults.metadataNpcTextText21Description,
  )
  @FoxyFullField('text2_1')
  final String text21;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId2,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID2')
  final int broadcastTextId2;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang2,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang2')
  final int lang2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability2,
    description: FoxyDefaults.metadataNpcTextProbability2Description,
  )
  @FoxyFullField('Probability2')
  final double probability2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm20,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_0')
  final int em20;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm21,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_1')
  final int em21;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm22,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_2')
  final int em22;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm23,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_3')
  final int em23;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm24,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em2_4')
  final int em24;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm25,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em2_5')
  final int em25;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText30,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text3_0')
  final String text30;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText31,
    description: FoxyDefaults.metadataNpcTextText31Description,
  )
  @FoxyFullField('text3_1')
  final String text31;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId3,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID3')
  final int broadcastTextId3;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang3,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang3')
  final int lang3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability3,
    description: FoxyDefaults.metadataNpcTextProbability3Description,
  )
  @FoxyFullField('Probability3')
  final double probability3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm30,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_0')
  final int em30;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm31,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_1')
  final int em31;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm32,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_2')
  final int em32;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm33,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_3')
  final int em33;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm34,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em3_4')
  final int em34;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm35,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em3_5')
  final int em35;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText40,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text4_0')
  final String text40;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText41,
    description: FoxyDefaults.metadataNpcTextText41Description,
  )
  @FoxyFullField('text4_1')
  final String text41;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId4,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID4')
  final int broadcastTextId4;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang4,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang4')
  final int lang4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability4,
    description: FoxyDefaults.metadataNpcTextProbability4Description,
  )
  @FoxyFullField('Probability4')
  final double probability4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm40,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_0')
  final int em40;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm41,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_1')
  final int em41;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm42,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_2')
  final int em42;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm43,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_3')
  final int em43;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm44,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em4_4')
  final int em44;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm45,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em4_5')
  final int em45;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText50,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text5_0')
  final String text50;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText51,
    description: FoxyDefaults.metadataNpcTextText51Description,
  )
  @FoxyFullField('text5_1')
  final String text51;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId5,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID5')
  final int broadcastTextId5;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang5,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang5')
  final int lang5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability5,
    description: FoxyDefaults.metadataNpcTextProbability5Description,
  )
  @FoxyFullField('Probability5')
  final double probability5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm50,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_0')
  final int em50;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm51,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_1')
  final int em51;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm52,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_2')
  final int em52;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm53,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_3')
  final int em53;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm54,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em5_4')
  final int em54;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm55,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em5_5')
  final int em55;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText60,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text6_0')
  final String text60;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText61,
    description: FoxyDefaults.metadataNpcTextText61Description,
  )
  @FoxyFullField('text6_1')
  final String text61;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId6,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID6')
  final int broadcastTextId6;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang6,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang6')
  final int lang6;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability6,
    description: FoxyDefaults.metadataNpcTextProbability6Description,
  )
  @FoxyFullField('Probability6')
  final double probability6;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm60,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_0')
  final int em60;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm61,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_1')
  final int em61;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm62,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_2')
  final int em62;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm63,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_3')
  final int em63;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm64,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em6_4')
  final int em64;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm65,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em6_5')
  final int em65;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText70,
    description: FoxyDefaults.metadataNpcTextText00Description,
  )
  @FoxyFullField('text7_0')
  final String text70;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataNpcTextText71,
    description: FoxyDefaults.metadataNpcTextText71Description,
  )
  @FoxyFullField('text7_1')
  final String text71;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextBroadcastTextId7,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextID7')
  final int broadcastTextId7;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataNpcTextLang7,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang7')
  final int lang7;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextProbability7,
    description: FoxyDefaults.metadataNpcTextProbability7Description,
  )
  @FoxyFullField('Probability7')
  final double probability7;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm70,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_0')
  final int em70;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm71,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_1')
  final int em71;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm72,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_2')
  final int em72;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm73,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('em7_3')
  final int em73;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataNpcTextEm74,
    description: FoxyDefaults.metadataNpcTextEm00Description,
  )
  @FoxyFullField('em7_4')
  final int em74;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataNpcTextEm75,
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
