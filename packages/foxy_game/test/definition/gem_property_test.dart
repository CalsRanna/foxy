import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('GemProperties colors use the dedicated SocketColor combinations', () {
    expect(GemPropertyConstants.gemPropertyColorOptions.keys.toSet(), {
      0x01,
      0x02,
      0x04,
      0x08,
      0x06,
      0x0a,
      0x0c,
      0x0e,
    });
    expect(
      FoxyTexts.chinese.resolve(
        GemPropertyConstants.gemPropertyColorOptions[0x01]!,
      ),
      '多彩',
    );
    expect(
      FoxyTexts.chinese.resolve(
        GemPropertyConstants.gemPropertyColorOptions[0x06]!,
      ),
      '橙色（红色 + 黄色）',
    );
    expect(
      FoxyTexts.chinese.resolve(
        GemPropertyConstants.gemPropertyColorOptions[0x0e]!,
      ),
      '棱彩（红色 + 黄色 + 蓝色）',
    );
    expect(GemPropertyConstants.gemPropertyColorOptions, isNot(contains(0)));
    expect(GemPropertyConstants.gemPropertyColorOptions, isNot(contains(3)));
    expect(GemPropertyConstants.gemPropertyColorOptions, isNot(contains(15)));
  });
}
