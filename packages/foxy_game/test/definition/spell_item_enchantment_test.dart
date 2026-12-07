import 'package:foxy_game/definition.dart';
import 'package:test/test.dart';

void main() {
  test('Effect types, resistances, and stats use the separate domains consumed by this table', () {
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentEffectTypeOptions.keys,
      orderedEquals([0, 1, 2, 3, 4, 5, 6, 7, 8]),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentSchoolOptions.keys,
      orderedEquals([0, 1, 2, 3, 4, 5, 6]),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(29, '远程急速等级'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(30, '法术急速等级'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(31, '命中等级'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(32, '暴击等级'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(41, '法术治疗加成'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(42, '法术伤害加成'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(45, '法术强度'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      containsPair(48, '格挡值'),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      isNot(contains(2)),
    );
    expect(
      SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      isNot(contains(40)),
    );
  });
}
