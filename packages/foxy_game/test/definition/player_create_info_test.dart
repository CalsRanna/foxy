import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('Race and class IDs and masks match SharedDefines', () {
    expect(PlayerCreateInfoConstants.playerRaceOptions.keys.toList(), [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      10,
      11,
    ]);
    expect(PlayerCreateInfoConstants.playerClassOptions.keys.toList(), [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
      11,
    ]);
    expect(
      PlayerCreateInfoConstants.playerCreateRaceMaskFlags
          .map((item) => item.value)
          .toList(),
      [1, 2, 4, 8, 16, 32, 64, 128, 512, 1024],
    );
    expect(
      PlayerCreateInfoConstants.playerCreateClassMaskFlags
          .map((item) => item.value)
          .toList(),
      [1, 2, 4, 8, 16, 32, 64, 128, 256, 1024],
    );
    expect(PlayerCreateInfoConstants.raceBit(10), 512);
    expect(PlayerCreateInfoConstants.classBit(11), 1024);
    expect(PlayerCreateInfoConstants.playerCreatePlayableRaceMask, 1791);
    expect(PlayerCreateInfoConstants.playerCreatePlayableClassMask, 1535);
    expect(
      FoxyTexts.chinese.resolve(
        PlayerCreateInfoConstants.playerCreateItemRaceOptions[0]!,
      ),
      '全部种族',
    );
    expect(
      FoxyTexts.chinese.resolve(
        PlayerCreateInfoConstants.playerCreateItemClassOptions[0]!,
      ),
      '全部职业',
    );
  });

  test('Action types contain only Player ActionButtonType values', () {
    expect(
      PlayerCreateInfoConstants.playerActionButtonTypeOptions.keys.toSet(),
      {0, 1, 32, 64, 65, 128},
    );
  });
}
