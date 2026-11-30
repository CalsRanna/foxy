import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:test/test.dart';

void main() {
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
        FlagItem.maskLabel(0x03, FactionConstants.reputationFlags),
        '可见, 处于交战',
      );
    });

    test('defines faction masks and template flags', () {
      expect(FlagItem.maskLabel(0x03, FactionConstants.factionMasks), '玩家, 联盟');
      expect(
        FlagItem.maskLabel(0x2800, FactionConstants.factionTemplateFlags),
        'PvP / 协助玩家, 默认敌对',
      );
    });
  });

  group('WaypointConstants', () {
    test('defines movement types and smooth transition options', () {
      expect(WaypointConstants.moveTypes[0], '行走');
      expect(WaypointConstants.moveTypes[3], '起飞');
      expect(WaypointConstants.smoothTransitionOptions[0], '否');
      expect(WaypointConstants.smoothTransitionOptions[1], '是');
    });
  });
}
