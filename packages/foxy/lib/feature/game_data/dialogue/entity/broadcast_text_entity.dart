import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'broadcast_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeMaleText')
@FoxyBriefField.text('localeFemaleText')
@FoxyFullEntity()
class BroadcastTextEntity with _BroadcastTextEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '语言',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '男性文本',
    description:
        '面向男性目标（或默认情况）显示的文本；支持 \$N（名称）、\$C（职业）、\$R（种族）、\$B（换行）及 \$G男:女; 占位符。',
  )
  @FoxyFullField('MaleText')
  final String maleText;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '女性文本',
    description: '面向女性目标显示的文本；留空时自动回退使用男性文本（MaleText）。',
  )
  @FoxyFullField('FemaleText')
  final String femaleText;

  @FoxyFieldMeaning.reference('表情 1', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('EmoteID1')
  final int emoteId1;

  @FoxyFieldMeaning.reference('表情 2', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('EmoteID2')
  final int emoteId2;

  @FoxyFieldMeaning.reference('表情 3', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('EmoteID3')
  final int emoteId3;

  @FoxyFieldMeaning.number('表情延迟 1', description: '播放表情 1 前的延迟时间，单位为毫秒。')
  @FoxyFullField('EmoteDelay1')
  final int emoteDelay1;

  @FoxyFieldMeaning.number('表情延迟 2', description: '播放表情 2 前的延迟时间，单位为毫秒。')
  @FoxyFullField('EmoteDelay2')
  final int emoteDelay2;

  @FoxyFieldMeaning.number('表情延迟 3', description: '播放表情 3 前的延迟时间，单位为毫秒。')
  @FoxyFullField('EmoteDelay3')
  final int emoteDelay3;

  @FoxyFullField('SoundEntriesId')
  final int soundEntriesId;

  @FoxyFullField('EmotesID')
  final int emotesId;

  @FoxyFullField('Flags')
  final int flags;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const BroadcastTextEntity({
    this.id = 0,
    this.languageId = 0,
    this.maleText = '',
    this.femaleText = '',
    this.emoteId1 = 0,
    this.emoteId2 = 0,
    this.emoteId3 = 0,
    this.emoteDelay1 = 0,
    this.emoteDelay2 = 0,
    this.emoteDelay3 = 0,
    this.soundEntriesId = 0,
    this.emotesId = 0,
    this.flags = 0,
    this.verifiedBuild = 0,
  });

  factory BroadcastTextEntity.fromJson(Map<String, dynamic> json) =>
      _BroadcastTextEntityMixin.fromJson(json);

  String get displayText {
    if (maleText.isNotEmpty) return maleText;
    return femaleText;
  }
}

extension BriefBroadcastTextEntityDisplay on BriefBroadcastTextEntity {
  String get displayFemaleText =>
      localeFemaleText.isNotEmpty ? localeFemaleText : femaleText;

  String get displayMaleText =>
      localeMaleText.isNotEmpty ? localeMaleText : maleText;

  String get displayText =>
      displayMaleText.isNotEmpty ? displayMaleText : displayFemaleText;
}
