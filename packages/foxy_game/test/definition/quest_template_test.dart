import 'package:foxy_game/definition.dart';
import 'package:test/test.dart';

void main() {
  test('QuestType uses the Method value domain', () {
    expect(QuestEnums.questMethodOptions.keys, orderedEquals([0, 1, 2]));
    expect(QuestEnums.questMethodOptions, isNot(contains(41)));
    expect(
      QuestEnums.questRewardDifficultyOptions.keys,
      orderedEquals(List.generate(10, (i) => i)),
    );
  });

  test(
    'Flags contains only 3.3.5a bits and SpecialFlags excludes runtime bits',
    () {
      final questMask = QuestFlags.questFlagOptions.fold(
        0,
        (mask, flag) => mask | flag.value,
      );
      final specialMask = QuestFlags.questSpecialFlagOptions.fold(
        0,
        (mask, flag) => mask | flag.value,
      );
      expect(questMask, QuestFlags.questFlagsAllowedMask);
      expect(specialMask, QuestFlags.questSpecialFlagsAllowedMask);
      expect(specialMask & 0x3E00, 0);
      expect(
        QuestFlags.questFlagOptions
            .firstWhere((item) => item.value == 0x00000002)
            .label,
        isNot(contains('未使用')),
      );
      expect(
        QuestFlags.questFlagOptions
            .firstWhere((item) => item.value == 0x00000100)
            .label,
        isNot(contains('未使用')),
      );
    },
  );
}
