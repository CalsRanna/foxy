import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_detail_page.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_reward_entity.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_reward_locale_entity.dart';
import 'package:foxy/feature/game_data/world/page/achievement/achievement_detail_page.dart';
import 'package:foxy_game/definition.dart';

void main() {
  test('AchievementRewardEntity serializes all 8 AzerothCore columns', () {
    expect(const AchievementRewardEntity().toJson().keys.toSet(), {
      'ID',
      'TitleA',
      'TitleH',
      'ItemID',
      'Sender',
      'Subject',
      'Body',
      'MailTemplateID',
    });
  });

  test(
    'AchievementRewardLocaleEntity serializes all 4 AzerothCore columns',
    () {
      expect(const AchievementRewardLocaleEntity().toJson().keys.toSet(), {
        'ID',
        'Locale',
        'Subject',
        'Text',
      });
    },
  );

  test('AchievementCriteriaFlags match the known bitmask 0x3f', () {
    final mask = AchievementConstants.achievementCriteriaFlagOptions
        .map((item) => item.value)
        .fold(0, (acc, value) => acc | value);
    expect(mask, AchievementConstants.achievementCriteriaKnownFlagMask);
  });

  test(
    'AchievementDetailPage disables criteria and reward tabs until persisted',
    () {
      expect(AchievementDetailPage.disabledTabIndexes(null, 3), {1, 2});
      expect(AchievementDetailPage.disabledTabIndexes(0, 3), {1, 2});
      expect(AchievementDetailPage.disabledTabIndexes(6, 3), isEmpty);
    },
  );

  test('SkillLineDetailPage disables sub-tabs until persisted', () {
    expect(SkillLineDetailPage.disabledTabIndexes(null, 3), {1, 2});
    expect(SkillLineDetailPage.disabledTabIndexes(0, 3), {1, 2});
    expect(SkillLineDetailPage.disabledTabIndexes(164, 3), isEmpty);
  });
}
