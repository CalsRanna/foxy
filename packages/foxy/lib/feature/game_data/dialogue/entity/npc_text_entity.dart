import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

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
    '男性文本 0',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text0_0')
  final String text00;

  @FoxyFieldMeaning.text(
    '女性文本 0',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text0_0）。',
  )
  @FoxyFullField('text0_1')
  final String text01;

  @FoxyFieldMeaning.reference('广播文本0', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID0')
  final int broadcastTextId0;

  @FoxyFieldMeaning.enumValues(
    '语言0',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang0')
  final int lang0;

  @FoxyFieldMeaning.number(
    '文本权重 0',
    description: '第 0 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability0')
  final double probability0;

  @FoxyFieldMeaning.number('表情延迟 0-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em0_0')
  final int em00;

  @FoxyFieldMeaning.reference('表情0-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em0_1')
  final int em01;

  @FoxyFieldMeaning.number('表情延迟 0-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em0_2')
  final int em02;

  @FoxyFieldMeaning.reference('表情0-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em0_3')
  final int em03;

  @FoxyFieldMeaning.number('表情延迟 0-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em0_4')
  final int em04;

  @FoxyFieldMeaning.reference('表情0-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em0_5')
  final int em05;

  @FoxyFieldMeaning.text(
    '男性文本 1',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text1_0')
  final String text10;

  @FoxyFieldMeaning.text(
    '女性文本 1',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text1_0）。',
  )
  @FoxyFullField('text1_1')
  final String text11;

  @FoxyFieldMeaning.reference('广播文本1', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID1')
  final int broadcastTextId1;

  @FoxyFieldMeaning.enumValues(
    '语言1',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang1')
  final int lang1;

  @FoxyFieldMeaning.number(
    '文本权重 1',
    description: '第 1 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability1')
  final double probability1;

  @FoxyFieldMeaning.number('表情延迟 1-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em1_0')
  final int em10;

  @FoxyFieldMeaning.reference('表情1-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em1_1')
  final int em11;

  @FoxyFieldMeaning.number('表情延迟 1-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em1_2')
  final int em12;

  @FoxyFieldMeaning.reference('表情1-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em1_3')
  final int em13;

  @FoxyFieldMeaning.number('表情延迟 1-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em1_4')
  final int em14;

  @FoxyFieldMeaning.reference('表情1-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em1_5')
  final int em15;

  @FoxyFieldMeaning.text(
    '男性文本 2',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text2_0')
  final String text20;

  @FoxyFieldMeaning.text(
    '女性文本 2',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text2_0）。',
  )
  @FoxyFullField('text2_1')
  final String text21;

  @FoxyFieldMeaning.reference('广播文本2', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID2')
  final int broadcastTextId2;

  @FoxyFieldMeaning.enumValues(
    '语言2',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang2')
  final int lang2;

  @FoxyFieldMeaning.number(
    '文本权重 2',
    description: '第 2 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability2')
  final double probability2;

  @FoxyFieldMeaning.number('表情延迟 2-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em2_0')
  final int em20;

  @FoxyFieldMeaning.reference('表情2-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em2_1')
  final int em21;

  @FoxyFieldMeaning.number('表情延迟 2-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em2_2')
  final int em22;

  @FoxyFieldMeaning.reference('表情2-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em2_3')
  final int em23;

  @FoxyFieldMeaning.number('表情延迟 2-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em2_4')
  final int em24;

  @FoxyFieldMeaning.reference('表情2-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em2_5')
  final int em25;

  @FoxyFieldMeaning.text(
    '男性文本 3',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text3_0')
  final String text30;

  @FoxyFieldMeaning.text(
    '女性文本 3',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text3_0）。',
  )
  @FoxyFullField('text3_1')
  final String text31;

  @FoxyFieldMeaning.reference('广播文本3', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID3')
  final int broadcastTextId3;

  @FoxyFieldMeaning.enumValues(
    '语言3',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang3')
  final int lang3;

  @FoxyFieldMeaning.number(
    '文本权重 3',
    description: '第 3 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability3')
  final double probability3;

  @FoxyFieldMeaning.number('表情延迟 3-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em3_0')
  final int em30;

  @FoxyFieldMeaning.reference('表情3-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em3_1')
  final int em31;

  @FoxyFieldMeaning.number('表情延迟 3-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em3_2')
  final int em32;

  @FoxyFieldMeaning.reference('表情3-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em3_3')
  final int em33;

  @FoxyFieldMeaning.number('表情延迟 3-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em3_4')
  final int em34;

  @FoxyFieldMeaning.reference('表情3-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em3_5')
  final int em35;

  @FoxyFieldMeaning.text(
    '男性文本 4',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text4_0')
  final String text40;

  @FoxyFieldMeaning.text(
    '女性文本 4',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text4_0）。',
  )
  @FoxyFullField('text4_1')
  final String text41;

  @FoxyFieldMeaning.reference('广播文本4', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID4')
  final int broadcastTextId4;

  @FoxyFieldMeaning.enumValues(
    '语言4',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang4')
  final int lang4;

  @FoxyFieldMeaning.number(
    '文本权重 4',
    description: '第 4 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability4')
  final double probability4;

  @FoxyFieldMeaning.number('表情延迟 4-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em4_0')
  final int em40;

  @FoxyFieldMeaning.reference('表情4-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em4_1')
  final int em41;

  @FoxyFieldMeaning.number('表情延迟 4-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em4_2')
  final int em42;

  @FoxyFieldMeaning.reference('表情4-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em4_3')
  final int em43;

  @FoxyFieldMeaning.number('表情延迟 4-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em4_4')
  final int em44;

  @FoxyFieldMeaning.reference('表情4-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em4_5')
  final int em45;

  @FoxyFieldMeaning.text(
    '男性文本 5',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text5_0')
  final String text50;

  @FoxyFieldMeaning.text(
    '女性文本 5',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text5_0）。',
  )
  @FoxyFullField('text5_1')
  final String text51;

  @FoxyFieldMeaning.reference('广播文本5', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID5')
  final int broadcastTextId5;

  @FoxyFieldMeaning.enumValues(
    '语言5',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang5')
  final int lang5;

  @FoxyFieldMeaning.number(
    '文本权重 5',
    description: '第 5 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability5')
  final double probability5;

  @FoxyFieldMeaning.number('表情延迟 5-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em5_0')
  final int em50;

  @FoxyFieldMeaning.reference('表情5-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em5_1')
  final int em51;

  @FoxyFieldMeaning.number('表情延迟 5-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em5_2')
  final int em52;

  @FoxyFieldMeaning.reference('表情5-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em5_3')
  final int em53;

  @FoxyFieldMeaning.number('表情延迟 5-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em5_4')
  final int em54;

  @FoxyFieldMeaning.reference('表情5-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em5_5')
  final int em55;

  @FoxyFieldMeaning.text(
    '男性文本 6',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text6_0')
  final String text60;

  @FoxyFieldMeaning.text(
    '女性文本 6',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text6_0）。',
  )
  @FoxyFullField('text6_1')
  final String text61;

  @FoxyFieldMeaning.reference('广播文本6', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID6')
  final int broadcastTextId6;

  @FoxyFieldMeaning.enumValues(
    '语言6',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang6')
  final int lang6;

  @FoxyFieldMeaning.number(
    '文本权重 6',
    description: '第 6 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability6')
  final double probability6;

  @FoxyFieldMeaning.number('表情延迟 6-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em6_0')
  final int em60;

  @FoxyFieldMeaning.reference('表情6-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em6_1')
  final int em61;

  @FoxyFieldMeaning.number('表情延迟 6-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em6_2')
  final int em62;

  @FoxyFieldMeaning.reference('表情6-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em6_3')
  final int em63;

  @FoxyFieldMeaning.number('表情延迟 6-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em6_4')
  final int em64;

  @FoxyFieldMeaning.reference('表情6-3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em6_5')
  final int em65;

  @FoxyFieldMeaning.text(
    '男性文本 7',
    description:
        '面向男性玩家（或默认）显示的 NPC 问候语；支持 \$N（玩家名）、\$C（职业）、\$R（种族）、\$B（换行）等占位符。',
  )
  @FoxyFullField('text7_0')
  final String text70;

  @FoxyFieldMeaning.text(
    '女性文本 7',
    description: '面向女性玩家显示的 NPC 问候语；留空时自动回退使用男性文本（text7_0）。',
  )
  @FoxyFullField('text7_1')
  final String text71;

  @FoxyFieldMeaning.reference('广播文本7', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextID7')
  final int broadcastTextId7;

  @FoxyFieldMeaning.enumValues(
    '语言7',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('lang7')
  final int lang7;

  @FoxyFieldMeaning.number(
    '文本权重 7',
    description: '第 7 组问候语被随机抽中的权重；8 组文本按权重比例随机展示。',
  )
  @FoxyFullField('Probability7')
  final double probability7;

  @FoxyFieldMeaning.number('表情延迟 7-1', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em7_0')
  final int em70;

  @FoxyFieldMeaning.reference('表情7-1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em7_1')
  final int em71;

  @FoxyFieldMeaning.number('表情延迟 7-2', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em7_2')
  final int em72;

  @FoxyFieldMeaning.reference('表情7-2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('em7_3')
  final int em73;

  @FoxyFieldMeaning.number('表情延迟 7-3', description: '播放对应表情前的延迟时间，单位为毫秒。')
  @FoxyFullField('em7_4')
  final int em74;

  @FoxyFieldMeaning.reference('表情7-3', table: 'foxy.dbc_emotes', column: 'ID')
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
