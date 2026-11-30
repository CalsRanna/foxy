import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:test/test.dart';

void main() {
  group('CreatureTextConstants', () {
    test('chatTypes match AzerothCore ChatMsg values', () {
      expect(CreatureTextConstants.chatTypes[12], isNotNull);
      expect(CreatureTextConstants.chatTypes[13], isNotNull);
      expect(CreatureTextConstants.chatTypes[14], isNotNull);
      expect(CreatureTextConstants.chatTypes[15], isNotNull);
      expect(CreatureTextConstants.chatTypes[16], isNotNull);
      expect(CreatureTextConstants.chatTypes[41], isNotNull);
      expect(CreatureTextConstants.chatTypes[42], isNotNull);
      expect(CreatureTextConstants.chatTypes, hasLength(7));
    });

    test('textRanges match AzerothCore TextRange values', () {
      expect(CreatureTextConstants.textRanges.keys, [0, 1, 2, 3, 4]);
    });
  });
}
