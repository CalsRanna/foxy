import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('only slot two of a learning item can learn a spell', () {
    expect(ItemEnums.learningSpellIds, {483, 55884});
    for (final second in [true, false]) {
      expect(ItemEnums.spellTriggers(learning: true, secondSlot: second).keys, [
        second ? 6 : 0,
      ]);
      expect(
        ItemEnums.spellTriggers(learning: false, secondSlot: second).keys,
        [0, 1, 2, 4, 5],
      );
    }
  });
  test('item_template enums, reserved runtime values, and flags cover the AzerothCore domain', () {
    expect(ItemEnums.itemClassOptions.keys, List.generate(17, (i) => i));
    expect(
      ItemConstants.itemSubclasses,
      hasLength(ItemEnums.itemClassOptions.length),
    );
    expect(
      ItemEnums.itemInventoryTypeOptions.keys,
      List.generate(29, (i) => i),
    );
    expect(ItemEnums.itemQualityOptions.keys.toSet(), {0, 1, 2, 3, 4, 5, 6, 7});
    expect(ItemEnums.itemBondingOptions.keys.toSet(), {0, 1, 2, 3, 4, 5});
    expect(ItemEnums.itemMaterialOptions.keys.toSet(), {
      for (var value = -1; value <= 8; value++) value,
    });
    expect(
      {
        for (final e in ItemEnums.itemAmmoTypeOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      },
      {0: '无', 2: '箭', 3: '子弹'},
    );
    expect(
      ItemEnums.itemPageMaterialOptions.keys,
      orderedEquals([0, 1, 2, 3, 4, 5, 6, 7]),
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemPageMaterialOptions[1]!),
      '羊皮纸',
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemPageMaterialOptions[7]!),
      '伊利丹',
    );
    expect(ItemEnums.itemSpellTriggerOptions.keys.toSet(), {0, 1, 2, 4, 5, 6});
    expect(ItemEnums.itemStatTypeOptions.keys.toSet(), {
      for (var value = 0; value < 49; value++) value,
    });
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemStatTypeOptions[22]!),
      '近战被命中等级',
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemStatTypeOptions[28]!),
      '近战急速等级',
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemStatTypeOptions[40]!),
      contains('3.3.5a 未使用'),
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemStatTypeOptions[41]!),
      contains('已弃用'),
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemStatTypeOptions[42]!),
      contains('已弃用'),
    );
    expect(ItemEnums.itemReputationRankOptions.keys.toSet(), {
      for (var value = 0; value < 8; value++) value,
    });
    expect(_valuesOf(ItemFlags.itemFlagOptions), _bits(0, 31));
    expect(_valuesOf(ItemFlags.itemFlagsExtraOptions), _bits(0, 31));
    expect(_valuesOf(ItemFlags.itemFlagsCustomOptions), {1, 2, 4});
    expect(_valuesOf(ItemFlags.itemBagFamilyOptions), _bits(0, 14));
    expect(_valuesOf(ItemFlags.itemSocketColorFlagOptions), {1, 2, 4, 8});
    expect(
      {
        for (final flag in ItemFlags.allowableRaceOptions)
          flag.value: FoxyTexts.chinese.resolve(flag.label),
      },
      equals({
        1: '人类',
        2: '兽人',
        4: '矮人',
        8: '暗夜精灵',
        16: '亡灵',
        32: '牛头人',
        64: '侏儒',
        128: '巨魔',
        512: '血精灵',
        1024: '德莱尼',
      }),
    );
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemInventoryTypeOptions[19]!),
      '战袍',
    );
    expect(ItemEnums.itemSheathOptions.keys.toSet(), {0, 1, 2, 3, 4, 5, 6, 7});
    expect(
      FoxyTexts.chinese.resolve(ItemEnums.itemSheathOptions[7]!),
      contains('拳套'),
    );
    expect(FoxyTexts.chinese.resolve(ItemEnums.itemClassOptions[5]!), '施法材料');
    expect(
      FoxyTexts.chinese.resolve(ItemConstants.itemSubclasses[6][1]),
      '弩箭-弃用',
    );
    expect(
      ItemConstants.itemSubclassOptions(16).keys.toSet(),
      equals({1, 2, 3, 4, 5, 6, 7, 8, 9, 11}),
    );
    expect(
      FoxyTexts.chinese.resolve(
        ItemFlags.itemFlagsCustomOptions
            .firstWhere((item) => item.value == 4)
            .label,
      ),
      '遵循队伍/需求优先拾取规则',
    );
  });
}

Set<int> _bits(int start, int end) => {
  for (var bit = start; bit <= end; bit++) 1 << bit,
};

Set<int> _valuesOf(List<FlagItem> flags) => {
  for (final flag in flags) flag.value,
};
