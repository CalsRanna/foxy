import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy_core/foxy_core.dart';

void main() {
  test('condition labels resolve each option at the display boundary', () {
    const race = BriefConditionEntity(
      conditionTypeOrReference: 16,
      conditionValue1: 3,
    );
    const ref = BriefConditionEntity(
      conditionTypeOrReference: -8,
      sourceTypeOrReferenceId: -3,
    );
    final en = FoxyTexts.english;
    expect(race.conditionValue1Text(en), 'Human, Orc');
    expect(ref.conditionTypeText(en), 'Reference -8');
    expect(ref.sourceTypeText(en), 'Reference -3');
    final edition = FoxyTexts.community('en-US', {
      'definitions.yaml':
          'conditionValueConfig:\n  conditionRaceFlagsValue1: Custom',
    });
    expect(race.conditionValue1Text(edition), 'Custom, 兽人');
  });

  test('Parameter 1 uses a label based on the condition type', () {
    // The boolean select spec for condition 105 (current difficulty) shows yes or no.
    const boolean = BriefConditionEntity(
      conditionTypeOrReference: 105,
      conditionValue1: 1,
    );
    expect(boolean.conditionValue1Label, '是');
    // The race mask for condition 16 expands into flag labels.
    const flags = BriefConditionEntity(
      conditionTypeOrReference: 16,
      conditionValue1: 0x01 | 0x02,
    );
    expect(flags.conditionValue1Label, '人类, 兽人');
    // A numeric spec displays the raw number.
    const number = BriefConditionEntity(
      conditionTypeOrReference: 11,
      conditionValue1: 42,
    );
    expect(number.conditionValue1Label, '42');
    // Negative condition types are references and display the raw number.
    const reference = BriefConditionEntity(
      conditionTypeOrReference: -1,
      conditionValue1: 7,
    );
    expect(reference.conditionValue1Label, '7');
  });
}
