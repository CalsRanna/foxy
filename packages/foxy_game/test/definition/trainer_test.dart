import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  final resolve = FoxyTexts.chinese.resolve;

  test('Trainer types cover all AzerothCore 3.3.5a TrainerType values', () {
    expect(TrainerConstants.trainerTypeOptions.keys, [0, 1, 2, 3]);
    expect(resolve(TrainerConstants.trainerTypeOptions[0]!), '职业训练师');
    expect(resolve(TrainerConstants.trainerTypeOptions[1]!), '坐骑训练师');
    expect(resolve(TrainerConstants.trainerTypeOptions[2]!), '专业技能训练师');
    expect(resolve(TrainerConstants.trainerTypeOptions[3]!), '宠物训练师');
  });

  test('Trainer requirement labels and enum formatting follow TrainerType', () {
    expect(resolve(TrainerConstants.requirementLabel(0)), '职业要求');
    expect(resolve(TrainerConstants.requirementLabel(1)), '种族要求');
    expect(resolve(TrainerConstants.requirementLabel(2)), '前置法术');
    expect(resolve(TrainerConstants.requirementLabel(3)), '职业要求');
    expect(resolve(TrainerConstants.requirementLabel(99)), '学习要求');

    expect(resolve(TrainerConstants.requirementValueLabel(0, 0)), '-');
    expect(resolve(TrainerConstants.requirementValueLabel(0, 8)), '法师');
    expect(resolve(TrainerConstants.requirementValueLabel(3, 3)), '猎人');
    expect(resolve(TrainerConstants.requirementValueLabel(1, 1)), '人类');
    expect(resolve(TrainerConstants.requirementValueLabel(2, 2259)), '2259');
    expect(resolve(TrainerConstants.requirementValueLabel(0, 99)), '99');
  });
}
