import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  const flags = [
    FlagItem(0x01, FoxyMessage.literal('Human')),
    FlagItem(0x02, FoxyMessage.literal('Orc')),
    FlagItem(0x04, FoxyMessage.literal('Dwarf')),
  ];
  final resolve = FoxyTexts.chinese.resolve;

  test('Matching flags expand to labels in declaration order', () {
    expect(
      FlagItem.maskLabel(0x01 | 0x04, flags, translate: resolve),
      'Human, Dwarf',
    );
  });

  test('An unmatched mask falls back to its original value', () {
    expect(FlagItem.maskLabel(0x00, flags, translate: resolve), '0');
    expect(FlagItem.maskLabel(0x08, flags, translate: resolve), '8');
  });

  test('An empty flag list returns the original mask', () {
    expect(FlagItem.maskLabel(5, const [], translate: resolve), '5');
  });
}
