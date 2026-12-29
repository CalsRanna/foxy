import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  group('DisableConstants', () {
    test('sourceTypes cover AzerothCore DisableType 0..10', () {
      expect(DisableConstants.sourceTypes.keys, [
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
      ]);
      expect(
        FoxyTexts.chinese.resolve(DisableConstants.sourceTypes[7]!),
        contains('GO_LOS'),
      );
    });

    test('flagsForSourceType maps spell, map, and vmap bitmasks', () {
      expect(DisableConstants.flagsForSourceType(0).map((f) => f.value), [
        0x01,
        0x02,
        0x04,
        0x08,
        0x10,
        0x20,
        0x40,
      ]);
      expect(DisableConstants.flagsForSourceType(2).map((f) => f.value), [
        0x01,
        0x02,
        0x04,
        0x08,
      ]);
      expect(DisableConstants.flagsForSourceType(8).map((f) => f.value), [
        0x01,
        0x02,
        0x04,
        0x08,
      ]);
      expect(DisableConstants.flagsForSourceType(6).map((f) => f.value), [
        0x01,
        0x02,
        0x04,
        0x08,
      ]);
      expect(DisableConstants.flagsForSourceType(1), isEmpty);
      expect(DisableConstants.flagsForSourceType(7), isEmpty);
    });
  });
}
