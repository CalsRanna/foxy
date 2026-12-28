import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'creature_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeText')
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('creatureLocaleName')
@FoxyFullEntity()
class CreatureTextEntity with _CreatureTextEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('生物', table: 'creature_template', column: 'entry')
  @FoxyFullField('CreatureID', key: true)
  final int creatureId;

  @FoxyBriefField()
  @FoxyFullField('GroupID', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '发言文本',
    description: 'NPC 发言正文；支持 \$N（目标名称）、\$C（职业）、\$R（种族）、\$G男:女; 等占位符。',
  )
  @FoxyFullField('Text')
  final String text;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('聊天类型', values: CreatureTextConstants.chatTypes)
  @FoxyFullField('Type')
  final int type;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '语言',
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('Language')
  final int language;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '触发概率',
    description: '同一 GroupID 下多条文本被随机抽中的概率或权重（0–100）。',
  )
  @FoxyFullField('Probability')
  final double probability;

  @FoxyFieldMeaning.reference('表情', table: 'foxy.dbc_emotes', column: 'ID')
  @FoxyFullField('Emote')
  final int emote;

  @FoxyFieldMeaning.number(
    '持续时长',
    description: '发言结束后延迟触发后续脚本事件（如 SmartAI 的 TEXT_OVER）的时间，单位为毫秒。',
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyFullField('Sound')
  final int sound;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('广播文本', table: 'broadcast_text', column: 'ID')
  @FoxyFullField('BroadcastTextId')
  final int broadcastTextId;

  @FoxyFieldMeaning.enumValues('范围', values: CreatureTextConstants.textRanges)
  @FoxyFullField('TextRange')
  final int textRange;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const CreatureTextEntity({
    this.creatureId = 0,
    this.groupId = 0,
    this.id = 0,
    this.text = '',
    this.type = 12,
    this.language = 0,
    this.probability = 100,
    this.emote = 0,
    this.duration = 0,
    this.sound = 0,
    this.broadcastTextId = 0,
    this.textRange = 0,
    this.comment = '',
  });

  factory CreatureTextEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTextEntityMixin.fromJson(json);
}

extension BriefCreatureTextEntityDisplay on BriefCreatureTextEntity {
  String get displayCreatureName =>
      creatureLocaleName.isNotEmpty ? creatureLocaleName : creatureName;

  String get displayText => localeText.isNotEmpty ? localeText : text;
}
