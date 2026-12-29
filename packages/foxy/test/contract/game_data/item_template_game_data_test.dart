import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_detail_page.dart';
import 'package:foxy/feature/game_data/item/repository/item_enchantment_template_repository.dart';
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/item_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/milling_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/prospecting_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/item_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/milling_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/prospecting_loot_template_repository.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test(
    'Item field meanings preserve physical column names and game values',
    () {
      final columns = GameDataFieldSemantics.values['item_template']!;
      expect(columns['class']!.values, ItemEnums.itemClassOptions);
      expect(
        columns['InventoryType']!.values,
        ItemEnums.itemInventoryTypeOptions,
      );
      expect(FoxyTexts.chinese.resolve(columns['ammo_type']!.label), '弹药类型');
      expect(columns['ammo_type']!.values, ItemEnums.itemAmmoTypeOptions);
      expect(FoxyTexts.chinese.resolve(columns['PageMaterial']!.label), '页面材质');
      expect(
        columns['PageMaterial']!.values,
        ItemEnums.itemPageMaterialOptions,
      );
      expect(FoxyTexts.chinese.resolve(columns['flagsCustom']!.label), '自定义标志');
      expect(
        [
          for (final flag in columns['flagsCustom']!.flags)
            (flag.value, flag.label),
        ],
        [
          for (final flag in ItemFlags.itemFlagsCustomOptions)
            (flag.value, flag.label),
        ],
      );
    },
  );

  test(
    'subclass options respect class-specific IDs and skipped glyph slots',
    () {
      final subclass =
          GameDataFieldSemantics.values['item_template']!['subclass']!;
      final branches = subclass.branches;
      expect(branches, hasLength(ItemEnums.itemClassOptions.length));
      for (final id in ItemEnums.itemClassOptions.keys) {
        final branch = branches.singleWhere(
          (b) => b.when.every((test) => test.matches({'class': id})),
        );
        expect(
          branch.semantics.values,
          ItemConstants.itemSubclassOptions(id),
          reason: 'class $id',
        );
      }
      final glyphs = branches.singleWhere((b) => b.when.single.value == 16);
      expect(glyphs.semantics.values.keys, [1, 2, 3, 4, 5, 6, 7, 8, 9, 11]);
    },
  );

  test(
    'ItemTemplateEntity represents repeated columns as individual fields',
    () {
      const entity = ItemTemplateEntity(
        statType10: 7,
        statValue10: 25,
        spellId5: 123,
        spellTrigger5: 2,
        socketColor3: 4,
        socketContent3: 456,
      );

      expect(entity.statType10, 7);
      expect(entity.statValue10, 25);
      expect(entity.spellId5, 123);
      expect(entity.spellTrigger5, 2);
      expect(entity.socketColor3, 4);
      expect(entity.socketContent3, 456);
      expect(entity.toJson()['stat_type10'], 7);
      expect(entity.toJson()['spellid_5'], 123);
      expect(entity.toJson()['socketColor_3'], 4);
    },
  );

  test(
    'item_template floating-point types and new-record defaults match SQL',
    () {
      final entity = const ItemTemplateEntity();
      final json = entity.toJson();

      expect(entity.statsCount, 0);
      expect(json['SoundOverrideSubclass'], -1);
      expect(json['BuyCount'], 1);
      expect(json['delay'], 1000);
      expect(json['RequiredDisenchantSkill'], -1);
      expect(json['RangedModRange'], isA<double>());
      expect(json['ArmorDamageModifier'], isA<double>());
      for (var i = 1; i <= 5; i++) {
        expect(json['spellppmRate_$i'], isA<double>());
        expect(json['spellcooldown_$i'], -1);
        expect(json['spellcategorycooldown_$i'], -1);
      }
    },
  );

  test('StatsCount is derived from nonzero stat_value fields and is excluded from persistence', () {
    const entity = ItemTemplateEntity(
      statType1: 3,
      statValue1: 10,
      statType3: 7,
      statValue3: -5,
    );
    expect(entity.statsCount, 2);
    expect(entity.toJson(), isNot(contains('StatsCount')));
  });

  test('Entities for the five related tabs use the correct fields and composite primary keys', () {
    expect(const ItemEnchantmentTemplateEntity().toJson().keys.toSet(), {
      'entry',
      'ench',
      'chance',
    });
    expect(const ItemLootTemplateEntity().toJson().keys.toSet(), {
      'Entry',
      'Item',
      'Reference',
      'Chance',
      'QuestRequired',
      'LootMode',
      'GroupId',
      'MinCount',
      'MaxCount',
      'Comment',
    });
    expect(
      ItemEnchantmentTemplateRepository().activityKey(
        const ItemEnchantmentTemplateKey(entry: 1, ench: 2),
      ),
      {'entry': 1, 'ench': 2},
    );
    expect(
      ItemLootTemplateRepository().activityKey(
        const ItemLootTemplateKey(entry: 1, item: 2),
      ),
      {'Entry': 1, 'Item': 2},
    );
    expect(
      DisenchantLootTemplateRepository().activityKey(
        const DisenchantLootTemplateKey(entry: 1, item: 2),
      ),
      {'Entry': 1, 'Item': 2},
    );
    expect(
      ProspectingLootTemplateRepository().activityKey(
        const ProspectingLootTemplateKey(entry: 1, item: 2),
      ),
      {'Entry': 1, 'Item': 2},
    );
    expect(
      MillingLootTemplateRepository().activityKey(
        const MillingLootTemplateKey(entry: 1, item: 2),
      ),
      {'Entry': 1, 'Item': 2},
    );
  });

  test(
    'Random property and suffix groups use their corresponding DBC tables',
    () {
      expect(
        ItemEnchantmentTemplateRepository.dbcTableFor(
          ItemEnchantmentKind.randomProperty,
        ),
        'foxy.dbc_item_random_properties',
      );
      expect(
        ItemEnchantmentTemplateRepository.dbcTableFor(
          ItemEnchantmentKind.randomSuffix,
        ),
        'foxy.dbc_item_random_suffix',
      );
      expect(
        GameDataFieldSemantics
            .values['item_enchantment_template']?['ench']
            ?.reference,
        isNull,
      );
      expect(
        GameDataFieldSemantics
            .values['item_template']?['RandomProperty']
            ?.reference
            ?.table,
        'item_enchantment_template',
      );
      expect(
        GameDataFieldSemantics
            .values['item_template']?['RandomSuffix']
            ?.reference
            ?.table,
        'item_enchantment_template',
      );
    },
  );

  test('Item detail tabs are disabled until the template is persisted', () {
    expect(ItemTemplateDetailPage.disabledTabIndexes(null, 4), {1, 2, 3});
    expect(ItemTemplateDetailPage.disabledTabIndexes(0, 4), {1, 2, 3});
    expect(ItemTemplateDetailPage.disabledTabIndexes(100, 4), isEmpty);
  });

  test(
    'DBC definitions required by the item module are marked as required',
    () {
      const requiredFiles = {
        'dbc_item_bag_family': 'ItemBagFamily.dbc',
        'dbc_item_limit_category': 'ItemLimitCategory.dbc',
        'dbc_totem_category': 'TotemCategory.dbc',
        'dbc_holidays': 'Holidays.dbc',
      };
      expect(
        DbcDefinitions.requiredTableNames,
        containsAll(requiredFiles.keys),
      );
      for (final entry in requiredFiles.entries) {
        expect(DbcDefinitions.byTable[entry.key]?.fileName, entry.value);
      }
    },
  );
}
