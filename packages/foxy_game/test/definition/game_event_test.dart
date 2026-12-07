import 'package:foxy_game/definition.dart';
import 'package:test/test.dart';

void main() {
  group('GameEventConstants', () {
    test('defines world_event types and announce modes', () {
      expect(GameEventConstants.worldEventTypes.keys, [0, 1]);
      expect(GameEventConstants.announceModes.keys, [0, 1, 2]);
      expect(GameEventConstants.worldEventTypes[0], '普通事件');
      expect(GameEventConstants.announceModes[2], '跟随服务端配置');
    });
  });
}
