import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'achievement_reward_entity.g.dart';

/// Achievement rewards (`achievement_reward`).
@FoxyBriefEntity()
@FoxyFullEntity()
class AchievementRewardEntity with _AchievementRewardEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuAchievementTitle,
    table: 'foxy.dbc_achievement',
    column: 'ID',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAchievementRewardTitleA,
    table: 'foxy.dbc_char_titles',
    column: 'ID',
  )
  @FoxyFullField('TitleA')
  final int titleA;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAchievementRewardTitleH,
    table: 'foxy.dbc_char_titles',
    column: 'ID',
  )
  @FoxyFullField('TitleH')
  final int titleH;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureQuestItemItemId,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('ItemID')
  final int itemId;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAchievementRewardSender,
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
    FoxyConstMessages.metadataMailLootTemplateEntry,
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
