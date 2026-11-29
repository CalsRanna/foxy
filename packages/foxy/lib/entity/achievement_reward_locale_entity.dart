import 'package:foxy_annotation/entity_annotations.dart';

part 'achievement_reward_locale_entity.g.dart';

/// Localized achievement reward mail text (`achievement_reward_locale`).
@FoxyBriefEntity()
@FoxyFullEntity()
class AchievementRewardLocaleEntity with _AchievementRewardLocaleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('Locale', key: true)
  final String locale;

  @FoxyBriefField()
  @FoxyFullField('Subject')
  final String subject;

  @FoxyBriefField()
  @FoxyFullField('Text')
  final String text;

  const AchievementRewardLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.subject = '',
    this.text = '',
  });

  factory AchievementRewardLocaleEntity.fromJson(Map<String, dynamic> json) =>
      _AchievementRewardLocaleEntityMixin.fromJson(json);
}
