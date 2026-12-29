import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Gossip option types, icons, and locales match the current core enums',
    () {
      expect(GossipMenuOptionConstants.gossipOptionTypes.keys.toSet(), {
        for (var value = 0; value <= 20; value++) value,
      });
      expect(GossipMenuOptionConstants.gossipOptionIcons.keys.toSet(), {
        for (var value = 0; value <= 13; value++) value,
        for (var value = 16; value <= 20; value++) value,
      });
      expect(GossipMenuOptionConstants.npcTextLanguages.keys.toSet(), {
        0,
        1,
        2,
        3,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        33,
        35,
        36,
        37,
        38,
      });
      expect(
        {
          for (final e
              in GossipMenuOptionConstants.gossipBooleanOptions.entries)
            e.key: FoxyTexts.chinese.resolve(e.value),
        },
        {0: '否', 1: '是'},
      );
    },
  );
}
