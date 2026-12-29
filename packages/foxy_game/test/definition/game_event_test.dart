import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  group('GameEventConstants', () {
    test('defines world_event types and announce modes', () {
      expect(GameEventConstants.worldEventTypes.keys, [0, 1, 2, 3, 4, 5]);
      expect(GameEventConstants.announceModes.keys, [0, 1, 2]);
      expect(
        FoxyTexts.chinese.resolve(GameEventConstants.worldEventTypes[0]!),
        '普通事件',
      );
      expect(
        FoxyTexts.chinese.resolve(GameEventConstants.worldEventTypes[5]!),
        '内部事件',
      );
      expect(
        FoxyTexts.chinese.resolve(GameEventConstants.announceModes[2]!),
        '跟随服务端配置',
      );
    });
  });
}
