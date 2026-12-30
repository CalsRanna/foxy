import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  final spell = GameDataFieldSemantics.values['foxy.dbc_spell']!;
  final criteria =
      GameDataFieldSemantics.values['foxy.dbc_achievement_criteria']!;
  final item = GameDataFieldSemantics.values['foxy.dbc_item']!;

  test('criteria separate conditions from active timer assets', () {
    for (final prefix in ['Start', 'Fail']) {
      final field = criteria['${prefix}_asset']!;
      expect(
        _resolve(field, {'${prefix}_event': 3}).reference?.table,
        'foxy.dbc_map',
      );
      expect(
        _resolve(field, {'${prefix}_event': 9}).reference?.table,
        'foxy.dbc_spell',
      );
      expect(
        field.describeForRow('${prefix}_asset', {
          '${prefix}_event': 13,
        }, texts: FoxyTexts.chinese)['status'],
        'unknown',
      );
    }
    final asset = criteria['Timer_asset_ID']!;
    for (final event in const {
      1: null,
      2: 'quest_template',
      5: 'foxy.dbc_spell',
      6: 'foxy.dbc_spell',
      7: 'creature_template',
      9: 'item_template',
    }.entries) {
      final row = {'Timer_start_event': event.key, 'Timer_time': 10};
      expect(_resolve(asset, row).reference?.table, event.value);
      expect(
        _resolve(asset, {...row, 'Timer_time': 0}).kind,
        ColumnSemanticKind.unused,
      );
    }
  });

  test('subclass bits follow the equipped item class', () {
    final field = spell['EquippedItemSubclass']!;
    expect(
      _resolve(field, {'EquippedItemClass': -1}).kind,
      ColumnSemanticKind.unused,
    );
    for (final id in [2, 4, 16]) {
      final meaning = _resolve(field, {'EquippedItemClass': id});
      expect(
        {for (final flag in meaning.flags) flag.value: flag.label},
        {
          for (final e in ItemConstants.itemSubclassOptions(id).entries)
            1 << e.key: e.value,
        },
      );
      expect(meaning.valueLabel(0, texts: FoxyTexts.chinese), '不限子类');
    }
  });

  test('gem requirements use color indexes and a conditional constant', () {
    final fields = GameDataFieldSemantics
        .values['foxy.dbc_spell_item_enchantment_condition']!;
    for (var i = 0; i < 5; i++) {
      final left = 'Lt_operandType$i';
      final right = 'Rt_operandType$i';
      final value = fields['Rt_operand$i']!;
      expect(fields[left]!.valueLabel(4, texts: FoxyTexts.chinese), '蓝色');
      expect(_resolve(fields['Operator$i']!, {left: 1}).values.keys, [2, 3, 5]);
      expect(
        _resolve(fields[right]!, {
          left: 1,
        }).valueLabel(0, texts: FoxyTexts.chinese),
        '固定数量',
      );
      expect(
        _resolve(value, {left: 0, right: 0}).kind,
        ColumnSemanticKind.unused,
      );
      expect(
        _resolve(value, {left: 2, right: 0}).kind,
        ColumnSemanticKind.number,
      );
      expect(
        _resolve(value, {left: 2, right: 3}).kind,
        ColumnSemanticKind.unused,
      );
    }
  });

  test('immunity lists keep unknown tokens and use different dictionaries', () {
    final fields = GameDataFieldSemantics.values['creature_immunities']!;
    for (final e in {
      'Effects': SpellEnums.spellEffectOptions,
      'Auras': SpellEnums.spellAuraTypeOptions,
    }.entries) {
      final field = fields[e.key]!;
      expect(
        field.valueLabel('1, 2,9999,bad', texts: FoxyTexts.chinese),
        '${FoxyTexts.chinese.resolve(e.value[1]!)}、${FoxyTexts.chinese.resolve(e.value[2]!)}、9999、bad',
      );
      expect(field.valueLabel('9999,bad', texts: FoxyTexts.chinese), isNull);
    }
  });

  test('indirect stat and mask controllers have the complete definitions', () {
    final template = GameDataFieldSemantics.values['item_template']!;
    for (var i = 1; i <= 10; i++) {
      expect(template['stat_type$i']?.values, ItemEnums.itemStatTypeOptions);
    }
    expect(spell['SchoolMask']?.flags.map((f) => f.value), [
      1,
      2,
      4,
      8,
      16,
      32,
      64,
    ]);
    final dispels = GameDataFieldSemantics
        .values['creature_immunities']!['DispelTypeMask']!;
    expect(
      dispels.flags
          .where((f) => f.value & 6 != 0)
          .map((f) => FoxyTexts.chinese.resolve(f.label)),
      ['魔法', '诅咒'],
    );
  });

  test('item spells depend on the first spell and exclude sentinel IDs', () {
    final template = GameDataFieldSemantics.values['item_template']!;
    for (var i = 1; i <= 5; i++) {
      final trigger = template['spelltrigger_$i']!;
      final id = template['spellid_$i']!;
      expect(_resolve(trigger, {'spellid_1': 100}).values.keys, [
        0,
        1,
        2,
        4,
        5,
      ]);
      for (final learn in [483, 55884]) {
        expect(_resolve(trigger, {'spellid_1': learn}).values.keys, [
          i == 2 ? 6 : 0,
        ]);
        if (i >= 3) {
          expect(
            _resolve(id, {'spellid_1': learn, 'spellid_$i': 123}).kind,
            ColumnSemanticKind.unused,
          );
        }
      }
      for (final special in [-1, 0]) {
        expect(
          _resolve(id, {'spellid_1': 100, 'spellid_$i': special}).reference,
          isNull,
        );
      }
      expect(
        _resolve(id, {'spellid_1': 100, 'spellid_$i': 42}).reference?.table,
        'foxy.dbc_spell',
      );
    }
  });

  test('lock indexes identify the key while skill values are thresholds', () {
    final lock = GameDataFieldSemantics.values['foxy.dbc_lock']!;
    for (var i = 0; i < 8; i++) {
      final type = 'Type$i';
      final index = 'Index$i';
      expect(lock['Skill$i']?.reference, isNull);
      expect(lock[type]!.values.keys, [0, 1, 2, 3]);
      expect(lock[index]!.dependsOn, [type]);
      expect(_resolve(lock[index]!, {type: 0}).kind, ColumnSemanticKind.unused);
      expect(
        _resolve(lock[index]!, {type: 1}).reference?.table,
        'item_template',
      );
      expect(
        _resolve(lock[index]!, {
          type: 2,
        }).valueLabel(3, texts: FoxyTexts.chinese),
        '采矿',
      );
      expect(
        _resolve(lock[index]!, {type: 3}).reference?.table,
        'foxy.dbc_spell',
      );
      expect(
        _resolve(lock['Skill$i']!, {type: 2, index: 3}).kind,
        ColumnSemanticKind.number,
      );
      expect(
        _resolve(lock['Skill$i']!, {type: 2, index: 5}).kind,
        ColumnSemanticKind.unused,
      );
      expect(
        lock[index]!.describeForRow(index, {
          type: 99,
          index: 42,
        }, texts: FoxyTexts.chinese)['status'],
        'unknown',
      );
    }
  });

  test('each physical spell mask has one word of flags', () {
    for (final part in ['A', 'B', 'C']) {
      for (var i = 0; i < 3; i++) {
        expect(spell['EffectSpellClassMask$part$i']?.flags.length, 32);
      }
    }
  });

  test('spell effects resolve the same ID independently in three slots', () {
    const row = {
      'Effect0': 28,
      'Effect1': 74,
      'Effect2': 77,
      'EffectAura0': 29,
      'EffectAura1': 30,
      'EffectAura2': 78,
      'EffectMiscValue0': 42,
      'EffectMiscValue1': 42,
      'EffectMiscValue2': 42,
    };
    for (var i = 0; i < 3; i++) {
      expect(spell['Effect$i']!.values, SpellEnums.spellEffectOptions);
      expect(spell['EffectAura$i']!.values, SpellEnums.spellAuraTypeOptions);
      expect(
        spell['EffectMechanic$i']!.values,
        SpellEnums.spellMechanicOptions,
      );
      for (final side in ['A', 'B']) {
        expect(
          spell['ImplicitTarget$side$i']!.values,
          SpellEnums.spellImplicitTargetOptions,
        );
      }
      final field = spell['EffectMiscValue$i']!;
      expect(field.dependsOn, ['Effect$i', 'EffectAura$i']);
      expect(
        _resolve(field, row).reference?.table,
        ['creature_template', 'foxy.dbc_glyph_properties', null][i],
      );
      final unknown = field.describeForRow('EffectMiscValue$i', {
        ...row,
        'Effect$i': 9999,
      }, texts: FoxyTexts.chinese);
      expect(unknown['status'], 'unknown');
      expect(unknown['value'], 42);
    }
  });

  test('aura parameter meanings require the matching effect and slot', () {
    for (var i = 0; i < 3; i++) {
      final field = spell['EffectMiscValue$i']!;
      final second = spell['EffectMiscValueB$i']!;
      expect(second.dependsOn, ['Effect$i', 'EffectAura$i']);
      Map<String, int> aura(int id) => {'Effect$i': 6, 'EffectAura$i': id};
      expect(_resolve(field, aura(29)).values, contains(-2));
      expect(_resolve(field, aura(80)).values, isNot(contains(-2)));
      expect(_resolve(field, aura(174)).kind, ColumnSemanticKind.flags);
      expect(_resolve(second, aura(174)).values, SpellEnums.statsEnumOptions);
      expect(_resolve(field, aura(78)).reference?.table, 'creature_template');
      expect(_resolve(field, aura(30)).reference?.table, 'foxy.dbc_skill_line');
      expect(
        field.describeForRow('EffectMiscValue$i', {
          'Effect$i': 6,
        }, texts: FoxyTexts.chinese)['status'],
        'needsContext',
      );
    }
  });

  test(
    'criteria use Type zero and leave unknown client types uninterpreted',
    () {
      final field = criteria['Asset_ID']!;
      expect(criteria['Type']!.valueLabel(0, texts: FoxyTexts.chinese), '击杀生物');
      expect(
        AchievementConstants.achievementCriteriaStoredTypes.difference(
          criteria['Type']!.values.keys.toSet(),
        ),
        {118, 120, 121, 122, 123},
      );
      for (final entry in const {
        0: 'creature_template',
        1: 'foxy.dbc_map',
        7: 'foxy.dbc_skill_line',
        8: 'foxy.dbc_achievement',
        27: 'quest_template',
        29: 'foxy.dbc_spell',
        36: 'item_template',
      }.entries) {
        expect(
          _resolve(field, {'Type': entry.key}).reference?.table,
          entry.value,
        );
      }
      expect(_resolve(field, {'Type': 5}).kind, ColumnSemanticKind.unused);
      final unknown = field.describeForRow('Asset_ID', {
        'Type': 999,
        'Asset_ID': 88,
      }, texts: FoxyTexts.chinese);
      expect(unknown['status'], 'unknown');
      expect(unknown['value'], 88);
    },
  );

  test(
    'client items keep all equipment slots and exclude unused glyph subtypes',
    () {
      expect(item['ID'], isNull);
      expect(
        item['ClassID']!.values.keys,
        orderedEquals(List.generate(17, (i) => i)),
      );
      expect(
        item['InventoryType']!.values.keys,
        orderedEquals(List.generate(29, (i) => i)),
      );
      expect(
        item['DisplayInfoID']!.reference?.table,
        'foxy.dbc_item_display_info',
      );
      final field = item['SubclassID']!;
      expect(_resolve(field, {'ClassID': 16}).values.keys, [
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
      expect(_resolve(field, {'ClassID': 2}).values, contains(0));
      expect(
        field.describeForRow('SubclassID', {
          'ClassID': 99,
        }, texts: FoxyTexts.chinese)['status'],
        'unknown',
      );
    },
  );
}

ColumnSemantics _resolve(ColumnSemantics field, Map<String, Object?> row) =>
    field.branches
        .singleWhere(
          (branch) => branch.when.every((condition) => condition.matches(row)),
        )
        .semantics;
