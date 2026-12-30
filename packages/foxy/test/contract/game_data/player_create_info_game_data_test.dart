import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_skill_entity.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('Race and class IDs map to labels and unknown values fall back', () {
    expect(
      FoxyTexts.chinese.resolve(
        const BriefPlayerCreateInfoEntity(race: 1, class_: 2).raceLabel,
      ),
      '人类',
    );
    expect(
      FoxyTexts.chinese.resolve(
        const BriefPlayerCreateInfoEntity(race: 1, class_: 2).classLabel,
      ),
      '圣骑士',
    );
    expect(
      FoxyTexts.chinese.resolve(
        const BriefPlayerCreateInfoEntity(race: 99).raceLabel,
      ),
      '99',
    );
  });

  test(
    'Race and class masks expand to labels and unmatched values fall back',
    () {
      const skill = BriefPlayerCreateInfoSkillEntity(
        raceMask: 1 | 8,
        classMask: 1 | 4,
      );
      expect(skill.raceMaskText(FoxyTexts.chinese), '人类, 暗夜精灵');
      expect(skill.classMaskText(FoxyTexts.chinese), '战士, 猎人');
      expect(
        const BriefPlayerCreateInfoSkillEntity(raceMask: 0)
            .raceMaskText(FoxyTexts.chinese),
        '0',
      );
    },
  );
}
