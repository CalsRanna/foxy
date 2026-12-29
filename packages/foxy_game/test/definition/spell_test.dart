import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('SpellCustomAttributes covers every independent bit and excludes composite aliases', () {
    final values = SpellFlags.spellCustomAttributeOptions.map(
      (item) => item.value,
    );
    expect(values.toSet(), hasLength(32));
    expect(
      values.every((value) => value > 0 && value & (value - 1) == 0),
      isTrue,
    );
    expect(values.fold(0, (mask, value) => mask | value), 0xFFFFFFFF);
    expect(values, isNot(contains(0x20000800)));
  });

  test(
    'Related table values come strictly from their corresponding core enums',
    () {
      expect(SpellEnums.spellAreaGenderOptions.keys, orderedEquals([0, 1, 2]));
      expect(SpellEnums.spellLinkedTypeOptions.keys, orderedEquals([0, 1, 2]));
      expect(
        SpellEnums.spellGroupStackRuleOptions.keys,
        orderedEquals([0, 1, 2, 3, 4]),
      );
      expect(
        SpellFlags.spellAreaQuestStatusOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02, 0x08, 0x20, 0x40]),
      );
      expect(SpellEnums.spellPowerTypeOptions.keys, containsAll([127, -2]));
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.spellPowerTypeOptions[-2]!),
        '生命值',
      );
      expect(
        SpellFlags.spellProcTypeMaskOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02, 0x04]),
      );
      expect(
        SpellFlags.spellProcPhaseMaskOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02, 0x04]),
      );
      expect(
        SpellFlags.spellProcHitMaskOptions
            .map((item) => item.value)
            .fold(0, (mask, value) => mask | value),
        0x00003FFF,
      );
      expect(
        SpellFlags.spellProcAttributesMaskOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02, 0x04, 0x08, 0x10, 0x80, 0x100]),
      );
      expect(
        SpellFlags.enchantProcAttributeMaskOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02]),
      );
      expect({
        for (final e in SpellEnums.statsEnumOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      }, equals({0: '力量', 1: '敏捷', 2: '耐力', 3: '智力', 4: '精神'}));
      expect(SpellEnums.modStatOptions.keys, [-2, -1, 0, 1, 2, 3, 4]);
      expect({
        for (final e in SpellEnums.statTypeOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      }, equals({-1: '全部属性', 0: '力量', 1: '敏捷', 2: '耐力', 3: '智力', 4: '精神'}));
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[0]!),
        '无形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[1]!),
        '猎豹形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[2]!),
        '生命之树形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[5]!),
        '熊形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[8]!),
        '巨熊形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[27]!),
        '迅捷飞行形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[29]!),
        '飞行形态',
      );
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.shapeshiftFormOptions[31]!),
        '枭兽形态',
      );
      expect(
        SpellFlags.inventoryTypeOptions.first.value,
        1 << 1, // INVTYPE_HEAD
      );
      expect(
        SpellFlags.inventoryTypeOptions.last.value,
        1 << 28, // INVTYPE_RELIC
      );
      expect(
        SpellFlags.targetCreatureTypeMaskOptions.map((item) => item.value),
        orderedEquals([for (var i = 0; i < 13; i++) 1 << i]),
      );
      expect(
        FoxyTexts.chinese.resolve(
          SpellFlags.spellAttr5Options
              .firstWhere((item) => item.value == 0x04000000)
              .label,
        ),
        '忽略视线检查',
      );
      expect({
        for (final e in SkillLineConstants.skillAcquireMethodOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      }, equals({0: '普通学习', 1: '随技能等级习得', 2: '习得技能时自动学会'}));
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.spellImplicitTargetOptions[0]!),
        '无',
      );
      expect(SpellEnums.spellModOpOptions[29], isNotNull);
      expect(SpellEnums.auraStateTypeOptions[19], isNotNull);
      expect(
        FoxyTexts.chinese.resolve(SpellEnums.spellAuraTypeOptions[170]!),
        '侦测爱情',
      );
      expect(
        SpellFlags.spellProcDisableEffectsMaskOptions.map((item) => item.value),
        orderedEquals([0x01, 0x02, 0x04]),
      );
      expect(
        FoxyTexts.chinese.resolve(
          SpellFlags.spellAttr6Options
              .firstWhere((item) => item.value == 0x00002000)
              .label,
        ),
        '可目标隐形单位',
      );
    },
  );
}
