import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('Talent Flags uses the addToSpellBook-specific values 0 and 1', () {
    expect(
      {
        for (final e in TalentConstants.talentAddToSpellBookOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      },
      {0: '不直接加入法术书', 1: '直接加入法术书'},
    );
    expect(TalentConstants.talentAddToSpellBookOptions, isNot(contains(2)));
  });
}
