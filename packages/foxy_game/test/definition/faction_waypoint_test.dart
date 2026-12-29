import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  final resolve = FoxyTexts.chinese.resolve;

  group('FactionConstants', () {
    test('defines distinct power-of-two reputation flags', () {
      final values = FactionConstants.reputationFlags
          .map((item) => item.value)
          .toList();
      expect(values.toSet().length, values.length);
      for (final value in values) {
        expect(value > 0 && (value & (value - 1)) == 0, isTrue);
      }
      expect(
        FlagItem.maskLabel(
          0x03,
          FactionConstants.reputationFlags,
          translate: resolve,
        ),
        '可见, 处于交战',
      );
    });

    test('defines faction masks and template flags', () {
      expect(
        FlagItem.maskLabel(
          0x03,
          FactionConstants.factionMasks,
          translate: resolve,
        ),
        '玩家, 联盟',
      );
      expect(
        FlagItem.maskLabel(
          0x2800,
          FactionConstants.factionTemplateFlags,
          translate: resolve,
        ),
        'PvP / 协助玩家, 默认敌对',
      );
    });
  });

  group('WaypointConstants', () {
    test('defines movement types and smooth transition options', () {
      expect(resolve(WaypointConstants.moveTypes[0]!), '行走');
      expect(resolve(WaypointConstants.moveTypes[3]!), '起飞');
      expect(resolve(WaypointConstants.smoothTransitionOptions[0]!), '否');
      expect(resolve(WaypointConstants.smoothTransitionOptions[1]!), '是');
    });
  });
}
