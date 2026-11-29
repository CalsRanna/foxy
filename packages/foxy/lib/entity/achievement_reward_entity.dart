import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';

part 'achievement_reward_entity.g.dart';

/// Achievement rewards (`achievement_reward`).
@FoxyBriefEntity()
@FoxyFullEntity()
class AchievementRewardEntity with _AchievementRewardEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('成就', table: 'foxy.dbc_achievement', column: 'ID')
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.reference(
    '联盟称号',
    table: 'foxy.dbc_char_titles',
    column: 'ID',
  )
  @FoxyFullField('TitleA')
  final int titleA;

  @FoxyFieldMeaning.reference(
    '部落称号',
    table: 'foxy.dbc_char_titles',
    column: 'ID',
  )
  @FoxyFullField('TitleH')
  final int titleH;

  @FoxyFieldMeaning.reference('物品', table: 'item_template', column: 'entry')
  @FoxyFullField('ItemID')
  final int itemId;

  @FoxyFieldMeaning.reference(
    '发件生物',
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('Sender')
  final int sender;

  @FoxyBriefField()
  @FoxyFullField('Subject')
  final String subject;

  @FoxyFullField('Body')
  final String body;

  @FoxyFieldMeaning.reference(
    '邮件模板',
    table: 'foxy.dbc_mail_template',
    column: 'ID',
  )
  @FoxyFullField('MailTemplateID')
  final int mailTemplateId;

  const AchievementRewardEntity({
    this.id = 0,
    this.titleA = 0,
    this.titleH = 0,
    this.itemId = 0,
    this.sender = 0,
    this.subject = '',
    this.body = '',
    this.mailTemplateId = 0,
  });

  factory AchievementRewardEntity.fromJson(Map<String, dynamic> json) =>
      _AchievementRewardEntityMixin.fromJson(json);
}
