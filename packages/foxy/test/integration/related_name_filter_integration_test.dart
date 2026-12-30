@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/currency_type_repository.dart';
import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/gem_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_extended_cost_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_set_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/fishing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/mail_loot_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/light_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_action_entity.dart';
import 'package:foxy/feature/game_data/world/repository/area_table_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_tele_repository.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_action_repository.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  setUpAll(() async {
    await connectIntegrationWorldDatabase([
      'create database if not exists ${Database.foxySchema}',
      // Temporary DBC tables shadow the fixed schema only on this connection.
      'create temporary table foxy.dbc_map (ID int primary key, MapName_lang_zhCN text, MapName_lang_enUS text)',
      "insert into foxy.dbc_map values (0, '东部王国', 'Eastern Kingdoms'), (1, '', 'Kalimdor')",
      'create temporary table foxy.dbc_light (ID int primary key, ContinentID int, GameCoords0 float, GameCoords1 float, GameCoords2 float)',
      'insert into foxy.dbc_light (ID, ContinentID) values (40,0), (41,1)',
      'create temporary table game_tele (id int primary key, map int, name text, position_x float, position_y float, position_z float, orientation float)',
      "insert into game_tele (id, map, name) values (40,0,'Lake'), (41,1,'Beach')",
      '''create temporary table foxy.dbc_spell (
        ID int primary key, Name_lang_zhCN text, Name_lang_enUS text,
        Description_lang_zhCN text, Description_lang_enUS text
      )''',
      "insert into foxy.dbc_spell (ID, Name_lang_zhCN, Name_lang_enUS) values (20,'火球','Fireball'), (21,'火球术','Fireball II')",
      'create temporary table foxy.dbc_spell_icon (ID int primary key, TextureFilename text)',
      'create temporary table foxy.dbc_glyph_properties (ID int primary key, SpellID int, GlyphSlotFlags int, SpellIconID int)',
      'insert into foxy.dbc_glyph_properties values (5,20,0,0), (6,21,0,0)',
      'create temporary table foxy.dbc_spell_item_enchantment (ID int primary key, Name_lang_zhCN text, Name_lang_enUS text)',
      "insert into foxy.dbc_spell_item_enchantment values (32, '耐力', 'Stamina'), (33, '敏捷', 'Agility')",
      'create temporary table foxy.dbc_gem_properties (ID int primary key, Enchant_ID int, Maxcount_inv int, Maxcount_item int, Type int)',
      'insert into foxy.dbc_gem_properties (ID, Enchant_ID) values (7,32), (8,33)',
      'create temporary table foxy.dbc_item (ID int primary key, ClassID int, SubclassID int, DisplayInfoID int, InventoryType int)',
      'insert into foxy.dbc_item (ID, InventoryType) values (20,17), (21,1)',
      'create temporary table foxy.dbc_currency_types (ID int primary key, ItemID int, CategoryID int, BitIndex int)',
      'insert into foxy.dbc_currency_types values (42,20,37,3)',
      'create temporary table foxy.dbc_currency_category (ID int primary key, Name_lang_zhCN text, Name_lang_enUS text)',
      "insert into foxy.dbc_currency_category values (37, '兑换', 'Exchange')",
      'create temporary table foxy.dbc_item_set (ID int primary key, Name_lang_zhCN text, RequiredSkill int, RequiredSkillRank int)',
      "insert into foxy.dbc_item_set values (5,'渔夫',13,1)",
      'create temporary table foxy.dbc_skill_line (ID int primary key, DisplayName_lang_zhCN text, DisplayName_lang_enUS text)',
      "insert into foxy.dbc_skill_line values (13, '', 'Fishing')",
      '''create temporary table foxy.dbc_talent (
        ID int primary key, SpellRank0 int, SpellRank1 int, SpellRank2 int, SpellRank3 int, SpellRank4 int,
        SpellRank5 int, SpellRank6 int, SpellRank7 int, SpellRank8 int
      )''',
      'insert into foxy.dbc_talent (ID, SpellRank0, SpellRank8) values (30,20,21), (31,20,0)',
      'create temporary table playercreateinfo_action (race int, class int, button int, action int, type int)',
      'insert into playercreateinfo_action values (1,2,0,20,0), (1,2,1,20,128), (1,2,2,20,64)',
      'create temporary table foxy.dbc_item_display_info (ID int primary key, InventoryIcon0 text)',
      '''create temporary table foxy.dbc_mail_template (
        ID int primary key, Subject_lang_zhCN text, Subject_lang_enUS text
      )''',
      "insert into foxy.dbc_mail_template values (1, '钓鱼奖励', 'Fishing Prize'), (2, '', 'Letter')",
      '''create temporary table foxy.dbc_area_table (
        ID int primary key, AreaName_lang_zhCN text, AreaName_lang_enUS text,
        ContinentID int, ZoneMusic int, ExplorationLevel int, MinElevation float
      )''',
      "insert into foxy.dbc_area_table values (1, '湖畔镇', 'Lakeshire', 0, 5, 0, 0), (2, '港口', 'Harbor', 1, 0, 0, 0)",
      'create temporary table foxy.dbc_zone_music (ID int primary key, SetName text)',
      "insert into foxy.dbc_zone_music values (5, 'Village')",
      '''create temporary table playercreateinfo (
        race int, class int, map int, zone int, position_x float, position_y float, position_z float, orientation float
      )''',
      'insert into playercreateinfo (race, class, map, zone) values (1, 2, 0, 1)',
      '''create temporary table foxy.dbc_item_extended_cost (
        ID int primary key, HonorPoints int, ArenaPoints int, ArenaBracket int,
        ItemID0 int, ItemID1 int, ItemID2 int, ItemID3 int, ItemID4 int,
        ItemCount0 int, ItemCount1 int, ItemCount2 int, ItemCount3 int, ItemCount4 int
      )''',
      '''insert into foxy.dbc_item_extended_cost (ID, ItemID0, ItemID4)
        values (1, 21, 20), (2, 21, 21), (3, 20, 20)''',
      'create temporary table item_template (entry int primary key, name text, Quality int, displayid int)',
      "insert into item_template values (20, 'Rod', 1, 0), (21, 'Stone', 1, 0)",
      'create temporary table item_template_locale (ID int, locale char(4), Name text, primary key (ID, locale))',
      "insert into item_template_locale values (20, 'zhCN', '钓竿'), (21, 'zhTW', '钓竿')",
      'create temporary table creature_template (entry int primary key, name text)',
      "insert into creature_template values (10, 'Trader_1'), (11, 'Trader21')",
      'create temporary table creature_template_locale (entry int, locale char(4), Name text)',
      "insert into creature_template_locale values (10, 'zhCN', '渔夫'), (11, 'zhTW', '渔夫')",
      '''create temporary table npc_vendor (
        entry int, slot int, item int, maxcount int, incrtime int, ExtendedCost int
      )''',
      'insert into npc_vendor (entry, item, ExtendedCost) values (10,20,1), (10,21,2), (11,20,1), (77,-10,0), (0,21,0)',
      '''create temporary table creature_text (
        CreatureID int, GroupID int, ID int, Text text, Type int, Language int,
        Probability float, BroadcastTextId int, comment text
      )''',
      """insert into creature_text (CreatureID, GroupID, ID, Text, comment)
        values (10,0,1,'Hello','a'), (11,0,1,'Hello','a'), (12,0,1,'Hello','b')""",
      'create temporary table creature_text_locale (CreatureID int, GroupID int, ID int, Locale char(4), Text text)',
      "insert into creature_text_locale values (10,0,1,'zhCN','你好')",
      for (final type in ['creature', 'fishing', 'mail']) ...[
        '''create temporary table ${type}_loot_template (
          Entry int, Item int, Reference int, Chance float, QuestRequired int,
          GroupId int, MinCount int, MaxCount int, primary key (Entry, Item)
        )''',
        '''insert into ${type}_loot_template (Entry, Item, Reference)
          values (1, 20, 0), (1, 21, 0), (2, 20, 77)''',
      ],
    ], schema: '${integrationWorldMysqlConfig().database}_related_names');
    addTearDown(Database.instance.close);
  });

  test(
    'map zero is distinct from a blank filter in teleports and lights',
    () async {
      final tele = GameTeleRepository();
      final lights = LightRepository();
      for (final value in ['0', '东部', 'Eastern']) {
        final tf = GameTeleFilter(map: value);
        final lf = LightFilter(map: value);
        expect(await tele.countGameTeles(filter: tf), 1);
        expect(
          (await tele.getBriefGameTeles(filter: tf)).single.mapName,
          '东部王国',
        );
        expect(await lights.countLights(filter: lf), 1);
        expect((await lights.getBriefLights(filter: lf)).single.id, 40);
      }
      expect(await lights.countLights(filter: const LightFilter()), 2);
      final row = await tele.getBriefGameTeles(
        filter: const GameTeleFilter(name: 'Beach'),
      );
      expect(row.single.mapName, 'Kalimdor');
    },
  );

  test('item pickers filter by name and return their own keys', () async {
    GetIt.instance
      ..registerSingleton(GemPropertyRepository())
      ..registerSingleton(GlyphPropertyRepository())
      ..registerSingleton(DbcItemRepository());
    addTearDown(() => GetIt.instance.reset());
    Future<void> check<T>(
      FoxyEntityPickerDelegate<T> picker,
      String name,
      List<int> ids,
    ) async {
      final values = FoxyEntityPickerValues(picker.filters, ['', name]);
      expect(await picker.count(values), ids.length);
      expect((await picker.fetch(1, values)).map(picker.idOf), ids);
    }

    await check(ItemEntityPickerDelegates.gemProperty, 'Stamina', [7]);
    await check(ItemEntityPickerDelegates.gemProperty, '敏捷', [8]);
    await check(ItemEntityPickerDelegates.glyphProperty, '火球术', [6]);
    await check(ItemEntityPickerDelegates.handEquippableDbcItem, '钓竿', [20]);
    await check(ItemEntityPickerDelegates.handEquippableDbcItem, 'Stone', []);
  });

  test('currencies and sets show category and skill names', () async {
    final currencies = await CurrencyTypeRepository().getBriefCurrencyTypes();
    expect(currencies.single.categoryName, '兑换');
    final sets = await ItemSetRepository().getBriefItemSets(
      filter: const ItemSetFilter(name: '渔'),
    );
    expect(sets.single.requiredSkillName, 'Fishing');
  });

  test('talent matches any spell rank but counts each talent once', () async {
    final repository = TalentRepository();
    for (final spell in ['21', '球术', 'Fireball II']) {
      expect(
        await repository.countTalents(filter: TalentFilter(spell: spell)),
        1,
      );
    }
    expect(
      await repository.countTalents(filter: const TalentFilter(spell: '火球')),
      2,
    );
  });

  test(
    'starting locations and areas show the names of linked records',
    () async {
      final areas = await AreaTableRepository().getBriefAreaTables(
        filter: const AreaTableFilter(name: '湖畔'),
      );
      expect(areas.single.mapName, '东部王国');
      expect(areas.single.zoneMusicName, 'Village');
      final starts = await PlayerCreateInfoRepository()
          .getBriefPlayerCreateInfos(
            filter: const PlayerCreateInfoFilter(race: 1, class_: 2),
          );
      expect(starts.single.mapName, '东部王国');
      expect(starts.single.zoneName, '湖畔镇');
    },
  );

  test('starting actions resolve the same value according to type', () async {
    final rows = await PlayerCreateInfoActionRepository()
        .getBriefPlayerCreateInfoActions(1, 2);
    expect(rows.map((row) => row.actionLabel), ['火球', '钓竿', '20']);
  });

  test(
    'vendor picker groups positive entries, including standalone lists',
    () async {
      final repository = NpcVendorRepository();
      expect(await repository.getVendorLists(), [
        (entry: 10, rows: 2),
        (entry: 11, rows: 1),
        (entry: 77, rows: 1),
      ]);
      expect(await repository.countVendorLists(), 3);
      expect(await repository.getVendorLists(entry: 77), [
        (entry: 77, rows: 1),
      ]);
      expect(await repository.countVendorLists(entry: 77), 1);
      expect(await repository.getVendorLists(entry: 99), isEmpty);
      expect(await repository.getVendorLists(name: '渔夫'), [
        (entry: 10, rows: 2),
      ]);
      expect(await repository.countVendorLists(entry: 11, name: '渔夫'), 0);
      expect(
        (await repository.getBriefNpcVendors(77)).single
            .displayNameFor(FoxyTexts.chinese),
        '商品列表 #10',
      );
    },
  );

  test('vendor and item names combine with the exact cost', () async {
    final repository = NpcVendorRepository();
    final rows = await repository.getAllBriefNpcVendors(
      entry: '渔夫',
      item: 'Rod',
      extendedCost: 1,
    );
    expect(rows.single.displayCreatureName, '渔夫');
    expect(rows.single.displayNameFor(FoxyTexts.chinese), '钓竿');
    expect(
      await repository.countAllNpcVendors(
        entry: '渔夫',
        item: 'Rod',
        extendedCost: 1,
      ),
      1,
    );
    expect(
      await repository.countAllNpcVendors(
        entry: '10',
        item: '钓竿',
        extendedCost: 2,
      ),
      0,
    );
  });

  test('creature names preserve text, comment and exact ID searches', () async {
    final repository = CreatureTextRepository();
    const filter = CreatureTextFilter(creature: '渔夫', text: '你好', comment: 'a');
    expect(await repository.countCreatureTexts(filter: filter), 1);
    expect(
      (await repository.getBriefCreatureTexts(filter: filter))
          .single
          .creatureId,
      10,
    );
    expect(
      await repository.countCreatureTexts(
        filter: filter.copyWith(comment: 'b'),
      ),
      0,
    );
    expect(
      await repository.countCreatureTexts(
        filter: const CreatureTextFilter(creature: 'Trader_'),
      ),
      1,
    );
    final orphan = await repository.getBriefCreatureTexts(
      filter: const CreatureTextFilter(creature: '12'),
    );
    expect(orphan.single.creatureId, 12);
  });

  test(
    'item names never match a reference slot with the same number',
    () async {
      final repository = CreatureLootTemplateRepository();
      const filter = CreatureLootTemplateFilter(name: '钓竿');
      expect(await repository.countLootTemplateRows(filter: filter), 1);
      final rows = await repository.getBriefLootTemplateRows(filter: filter);
      expect(rows.single.entry, 1);
      expect(rows.single.item, 20);
    },
  );

  test('area name combines with item name and the exact fishing key', () async {
    final repository = FishingLootTemplateRepository();
    const filter = FishingLootTemplateFilter(areaName: 'Lake', name: '钓竿');
    expect(await repository.countFishingLootTemplates(filter: filter), 1);
    final rows = await repository.getBriefFishingLootTemplates(filter: filter);
    expect(rows.single.areaName, '湖畔镇');
    expect(
      await repository.countFishingLootTemplates(
        filter: filter.copyWith(entry: 2),
      ),
      0,
    );
  });

  test(
    'mail subjects include reference rows unless an item is requested',
    () async {
      final repository = MailLootTemplateRepository();
      const filter = MailLootTemplateFilter(subject: 'Letter');
      expect(await repository.countMailLootTemplates(filter: filter), 1);
      final rows = await repository.getBriefMailLootTemplates(filter: filter);
      expect(rows.single.subject, 'Letter');
      expect(
        await repository.countMailLootTemplates(
          filter: filter.copyWith(name: 'Rod'),
        ),
        0,
      );
      const combined = MailLootTemplateFilter(subject: '奖励', name: 'Stone');
      expect(
        (await repository.getBriefMailLootTemplates(filter: combined))
            .single
            .item,
        21,
      );
      expect(await repository.countMailLootTemplates(filter: combined), 1);
    },
  );

  test('a match in any exchange slot counts a cost just once', () async {
    final repository = ItemExtendedCostRepository();
    const filter = ItemExtendedCostFilter(itemName: '钓竿');
    expect(await repository.countItemExtendedCosts(filter: filter), 2);
    expect(
      await repository.countItemExtendedCosts(filter: filter.copyWith(id: 1)),
      1,
    );
    expect(
      await repository.countItemExtendedCosts(filter: filter.copyWith(id: 2)),
      0,
    );
    GetIt.instance.registerSingleton(
      LocaleQuerySettings()..update(localeEnabled: false),
    );
    addTearDown(() => GetIt.instance.reset());
    expect(await repository.countItemExtendedCosts(filter: filter), 0);
    final original = filter.copyWith(itemName: 'Rod', id: 1);
    expect(await repository.countItemExtendedCosts(filter: original), 1);
  });
}
