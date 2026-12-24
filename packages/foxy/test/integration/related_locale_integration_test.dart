@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/reference/entity/point_of_interest_entity.dart';
import 'package:foxy/feature/game_data/reference/repository/point_of_interest_repository.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_area_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_linked_spell_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_area_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_linked_spell_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_creature_quest_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_game_object_quest_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_seasonal_quest_relation_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_quest_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  final settings = LocaleQuerySettings();
  final creatures = GameEventCreatureQuestRepository();
  final objects = GameEventGameObjectQuestRepository();
  final seasonal = GameEventSeasonalQuestRelationRepository();
  final pools = PoolQuestRepository();
  final vendors = GameEventNpcVendorRepository();
  final points = PointOfInterestRepository();

  Future<void> connect({bool withLocales = true}) async {
    settings.update(localeEnabled: withLocales);
    GetIt.instance.registerSingleton(settings);
    addTearDown(() => GetIt.instance.reset());
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      'create temporary table creature_template (entry int primary key, name text)',
      "insert into creature_template values (10, 'Trader'), (11, 'Smith')",
      'create temporary table gameobject_template (entry int primary key, name text)',
      "insert into gameobject_template values (20, 'Gate')",
      // spell_area references quest_template and its locale twice in one
      // query, which MySQL forbids for temporary tables.
      'drop table if exists quest_template',
      'create table quest_template (ID int primary key, LogTitle text)',
      "insert into quest_template values (1,'Fair'), (2,'Race'), (3,'Hunt'), (4,'Trip'), (5,'Rest'), (6,'Return')",
      'create temporary table game_event_creature_quest (eventEntry int, id int, quest int)',
      'insert into game_event_creature_quest values (1,10,1)',
      'create temporary table game_event_gameobject_quest (eventEntry int, id int, quest int)',
      'insert into game_event_gameobject_quest values (1,20,1)',
      'create temporary table game_event_seasonal_questrelation (eventEntry int, questId int)',
      'insert into game_event_seasonal_questrelation select 1, ID from quest_template',
      'create temporary table pool_quest (pool_entry int, entry int, description text)',
      "insert into pool_quest values (1,1,''), (1,2,'')",
      'create temporary table creature (guid int primary key, id int)',
      'insert into creature values (30,10), (31,11)',
      'create temporary table item_template (entry int primary key, name text)',
      "insert into item_template values (40,'Rod'), (41,'Ring')",
      '''create temporary table game_event_npc_vendor (
        eventEntry int, guid int, slot int, item int, maxcount int, incrtime int, ExtendedCost int
      )''',
      'insert into game_event_npc_vendor (eventEntry, guid, slot, item) values (1,30,0,40), (1,30,1,41), (1,31,0,40)',
      'create temporary table points_of_interest (ID int primary key, Name text)',
      "insert into points_of_interest values (1,'Port'), (2,'Inn'), (3,'Bank')",
      'create temporary table creature_queststarter (id int, quest int)',
      'insert into creature_queststarter values (10,1), (10,2), (10,3)',
      'create temporary table creature_questender (id int, quest int)',
      'insert into creature_questender values (10,4)',
      'create temporary table gameobject_queststarter (id int, quest int)',
      'insert into gameobject_queststarter values (20,2)',
      'create temporary table gameobject_questender (id int, quest int)',
      'insert into gameobject_questender values (20,5)',
      '''create temporary table spell_area (
        spell int, area int, quest_start int, quest_end int, aura_spell int,
        racemask int, gender int, quest_start_status int, quest_end_status int, autocast int
      )''',
      '''insert into spell_area (spell, area, quest_start, quest_end, aura_spell, gender, quest_start_status, quest_end_status)
        values (12,1,1,2,100,2,64,11), (12,1,2,5,102,2,64,11),
          (12,1,3,4,101,2,64,11), (12,2,4,6,103,2,64,11)''',
      'create database if not exists ${Database.foxySchema}',
      'create temporary table foxy.dbc_area_table (ID int primary key, AreaName_lang_zhCN text, AreaName_lang_enUS text)',
      """insert into foxy.dbc_area_table values
        (1,' 艾尔文森林 ','Elwynn Forest'), (2,' \t\n','Westfall')""",
      'create temporary table foxy.dbc_spell (ID int primary key, Name_lang_zhCN text, Name_lang_enUS text, SpellIconID int)',
      """insert into foxy.dbc_spell values
        (100,' \t','Fireball',1), (101,'火球术','Fireball II',1),
        (102,'','Frostbolt',1), (103,null,'Blink',1), (104,'暴风雪','Blizzard',2)""",
      'create temporary table foxy.dbc_spell_icon (ID int primary key, TextureFilename text)',
      "insert into foxy.dbc_spell_icon values (1, 'icon.tga')",
      if (withLocales) ...[
        'create temporary table creature_template_locale (entry int, locale char(4), Name text)',
        "insert into creature_template_locale values (10,'zhCN','商人'), (11,'zhCN',' \t')",
        'create temporary table gameobject_template_locale (entry int, locale char(4), name text)',
        "insert into gameobject_template_locale values (20,'zhCN','大门')",
        'drop table if exists quest_template_locale',
        'create table quest_template_locale (ID int, locale char(4), Title text)',
        """insert into quest_template_locale values
          (1,'zhCN',' 集市 '), (2,'zhCN',' \t\n'), (3,'zhCN',null), (4,'zhCN',''), (5,'zhTW','休息')""",
        'create temporary table item_template_locale (ID int, locale char(4), Name text)',
        "insert into item_template_locale values (40,'zhCN','钓竿'), (41,'zhCN',' \t')",
        'create temporary table points_of_interest_locale (ID int, locale char(4), Name text, primary key (ID, locale))',
        """insert into points_of_interest_locale values
          (1,'zhCN',' 港口_100% Port '), (1,'zhTW','碼頭'), (2,'zhCN','港口X1000'), (3,'zhCN',' \t')""",
      ],
    ], schema: '${integrationWorldMysqlConfig().database}_related_locale');
  }

  Future<void> checkNames({required bool localized}) async {
    final trader = localized ? '商人' : 'Trader';
    final title = localized ? ' 集市 ' : 'Fair';
    final creature = (await creatures.getBriefGameEventCreatureQuests(1))
        .single;
    expect((creature.creatureName, creature.questTitle), (trader, title));
    final object = (await objects.getBriefGameEventGameObjectQuests(1)).single;
    expect(
      (object.gameObjectName, object.questTitle),
      (localized ? '大门' : 'Gate', title),
    );
    final quests = await seasonal.getBriefGameEventSeasonalQuestRelations(1);
    expect(quests.map((q) => q.questTitle), [
      title,
      'Race',
      'Hunt',
      'Trip',
      'Rest',
      'Return',
    ]);
    final pool = await pools.getBriefPoolQuests(1);
    expect(pool.map((q) => q.questTitle), [title, 'Race']);
    final items = await vendors.getBriefGameEventNpcVendors(1);
    expect(items.map((item) => (item.creatureName, item.itemName)), [
      (trader, localized ? '钓竿' : 'Rod'),
      (trader, 'Ring'),
      ('Smith', localized ? '钓竿' : 'Rod'),
    ]);
  }

  test(
    'quest relations and spell areas fall back when zhCN is blank',
    () async {
      await connect();
      final creatureStarter = CreatureQuestStarterRepository();
      final objectStarter = GameObjectQuestStarterRepository();
      final spellAreas = SpellAreaRepository();

      final creature = await creatureStarter.getQuestRelationsForCreature(10);
      expect(
        creature.map(
          (row) => (row.questId, row.questTitle, row.isStarter, row.isEnder),
        ),
        [
          (1, ' 集市 ', true, false),
          (2, 'Race', true, false),
          (3, 'Hunt', true, false),
          (4, 'Trip', false, true),
        ],
      );
      final object = await objectStarter.getQuestRelationsForGameObject(20);
      expect(
        object.map(
          (row) => (row.questId, row.questTitle, row.isStarter, row.isEnder),
        ),
        [(2, 'Race', true, false), (5, 'Rest', false, true)],
      );
      final areas = await spellAreas.getBriefSpellAreas(12);
      expect(areas.first.areaName, ' 艾尔文森林 ');
      expect(areas.last.areaName, 'Westfall');
      expect(
        areas.map(
          (row) => (row.questStartTitle, row.questEndTitle, row.auraSpellName),
        ),
        [
          (' 集市 ', 'Race', 'Fireball'),
          ('Race', 'Rest', 'Frostbolt'),
          ('Hunt', 'Trip', '火球术'),
          ('Trip', 'Return', 'Blink'),
        ],
      );

      settings.update(localeEnabled: false);
      expect(
        (await creatureStarter.getQuestRelationsForCreature(10))
            .map((row) => row.questTitle),
        ['Fair', 'Race', 'Hunt', 'Trip'],
      );
      expect(
        (await objectStarter.getQuestRelationsForGameObject(20))
            .map((row) => row.questTitle),
        ['Race', 'Rest'],
      );
      expect(
        (await spellAreas.getBriefSpellAreas(12)).map(
          (row) => (row.questStartTitle, row.questEndTitle, row.auraSpellName),
        ),
        [
          ('Fair', 'Race', 'Fireball'),
          ('Race', 'Rest', 'Frostbolt'),
          ('Hunt', 'Trip', '火球术'),
          ('Trip', 'Return', 'Blink'),
        ],
      );
    },
  );

  test(
    'spell areas resolve signed auras without changing their keys',
    () async {
      await connect();
      final repository = SpellAreaRepository();
      const expected = [
        (-999, '', ''),
        (-104, '暴风雪', ''),
        (-101, '火球术', 'icon.tga'),
        (-100, 'Fireball', 'icon.tga'),
        (0, '', ''),
        (101, '火球术', 'icon.tga'),
      ];
      const base = SpellAreaEntity(spell: 13, area: 1, questStart: 1);
      final areas = expected.map((row) => base.copyWith(auraSpell: row.$1));
      for (final area in areas) {
        await repository.storeSpellArea(area);
      }

      expect(await repository.countSpellAreas(13), areas.length);
      for (final localized in [true, false]) {
        settings.update(localeEnabled: localized);
        final rows = await repository.getBriefSpellAreas(13);
        expect(rows.map((row) => row.key), areas.map(SpellAreaKey.fromEntity));
        expect(
          rows.map(
            (r) => (r.auraSpell, r.auraSpellName, r.auraSpellTextureFilename),
          ),
          expected,
        );
      }
    },
  );

  test(
    'linked spells resolve signed effects for both trigger directions',
    () async {
      await connect();
      await Database.instance.laconic.statement('''
        create temporary table spell_linked_spell (
          spell_trigger int, spell_effect int, type int, comment text,
          primary key (spell_trigger, spell_effect, type)
        )''');
      final repository = SpellLinkedSpellRepository();
      const expected = [
        (-12, -101, '火球术', 'icon.tga'),
        (12, -999, '', ''),
        (12, -104, '暴风雪', ''),
        (12, -101, '火球术', 'icon.tga'),
        (12, 0, '', ''),
        (12, 101, '火球术', 'icon.tga'),
      ];
      final links = expected.map(
        (row) => SpellLinkedSpellEntity(
          spellTrigger: row.$1,
          spellEffect: row.$2,
          type: 1,
        ),
      );
      for (final link in links) {
        await repository.storeSpellLinkedSpell(link);
      }
      await repository.storeSpellLinkedSpell(
        const SpellLinkedSpellEntity(spellTrigger: 13, spellEffect: 101),
      );

      for (final trigger in [12, -12]) {
        expect(await repository.countSpellLinkedSpells(trigger), links.length);
        final rows = await repository.getBriefSpellLinkedSpells(trigger);
        expect(
          rows.map((row) => row.key),
          links.map(SpellLinkedSpellKey.fromEntity),
        );
        expect(
          rows.map(
            (row) => (
              row.spellTrigger,
              row.spellEffect,
              row.effectSpellName,
              row.effectSpellTextureFilename,
            ),
          ),
          expected,
        );
      }
    },
  );

  Future<void> checkPoints(String name, List<int> ids, {int id = 0}) async {
    final filter = PointOfInterestFilter(name: name, id: id);
    final rows = await points.getBriefPointsOfInterest(filter: filter);
    expect(rows.map((row) => row.id), ids);
    expect(await points.countPointsOfInterest(filter: filter), ids.length);
  }

  test('disabled queries work without any locale tables', () async {
    await connect(withLocales: false);
    await checkNames(localized: false);
    await checkPoints('Port', [1]);
  });

  test(
    'event and pool names fall back independently and follow the switch',
    () async {
      await connect();
      await checkNames(localized: true);
      settings.update(localeEnabled: false);
      await checkNames(localized: false);
    },
  );

  test('point names, filters and counts use the same locale setting', () async {
    await connect();
    final rows = await points.getBriefPointsOfInterest();
    expect(rows.map((row) => row.displayName), [
      ' 港口_100% Port ',
      '港口X1000',
      'Bank',
    ]);
    await checkPoints('Port', [1]);
    await checkPoints('Inn', [2]);
    await checkPoints('港口', [1, 2]);
    await checkPoints('港口', [2], id: 2);
    await checkPoints('_', [1]);
    await checkPoints('%', [1]);
    await checkPoints('碼頭', []);
    settings.update(localeEnabled: false);
    await checkPoints('港口', []);
    await checkPoints('Port', [1]);
    expect((await points.getBriefPointsOfInterest()).first.displayName, 'Port');
  });

  test('localized point matches keep their order across pages', () async {
    await connect();
    final db = Database.instance.laconic;
    const filter = PointOfInterestFilter(name: '港口');
    final ids = List.generate(points.kPageSize - 1, (i) => i + 4);
    await db.statement(
      "insert into points_of_interest values ${ids.map((id) => "($id,'Pier')").join(',')}",
    );
    await db.statement(
      "insert into points_of_interest_locale values ${ids.map((id) => "($id,'zhCN','港口')").join(',')}",
    );
    final first = await points.getBriefPointsOfInterest(filter: filter);
    final next = await points.getBriefPointsOfInterest(filter: filter, page: 2);
    expect(
      await points.countPointsOfInterest(filter: filter),
      points.kPageSize + 1,
    );
    expect(first.length, points.kPageSize);
    expect([...first, ...next].map((row) => row.id), [1, 2, ...ids]);
  });
}
