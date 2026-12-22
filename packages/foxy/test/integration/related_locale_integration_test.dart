@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/reference/entity/point_of_interest_entity.dart';
import 'package:foxy/feature/game_data/reference/repository/point_of_interest_repository.dart';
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
      "insert into creature_template values (10, 'Trader')",
      'create temporary table gameobject_template (entry int primary key, name text)',
      "insert into gameobject_template values (20, 'Gate')",
      'create temporary table quest_template (ID int primary key, LogTitle text)',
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
      'insert into creature values (30,10)',
      'create temporary table item_template (entry int primary key, name text)',
      "insert into item_template values (40,'Rod'), (41,'Ring')",
      '''create temporary table game_event_npc_vendor (
        eventEntry int, guid int, slot int, item int, maxcount int, incrtime int, ExtendedCost int
      )''',
      'insert into game_event_npc_vendor (eventEntry, guid, slot, item) values (1,30,0,40), (1,30,1,41)',
      'create temporary table points_of_interest (ID int primary key, Name text)',
      "insert into points_of_interest values (1,'Port'), (2,'Inn'), (3,'Bank')",
      if (withLocales) ...[
        'create temporary table creature_template_locale (entry int, locale char(4), Name text)',
        "insert into creature_template_locale values (10,'zhCN','商人')",
        'create temporary table gameobject_template_locale (entry int, locale char(4), name text)',
        "insert into gameobject_template_locale values (20,'zhCN','大门')",
        'create temporary table quest_template_locale (ID int, locale char(4), Title text)',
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
    ]);
  }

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
