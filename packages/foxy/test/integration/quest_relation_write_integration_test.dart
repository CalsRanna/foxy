@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/use_case/write_entity_quest_relation_use_case.dart';
import 'package:foxy_core/foxy_core.dart';

import 'integration_mysql.dart';

void main() {
  setUpAll(() async {
    await connectIntegrationWorldDatabase([
      for (final owner in ['creature', 'gameobject'])
        for (final role in ['queststarter', 'questender']) ...[
          'drop table if exists ${owner}_$role',
          'create table ${owner}_$role (id int,quest int,primary key(id,quest)) engine=InnoDB',
        ],
    ], schema: 'foxy_it_quest_relations');
  });
  tearDownAll(() => Database.instance.close());

  for (final owner in ['creature', 'gameobject']) {
    test(
      '$owner writes both roles atomically and publishes one event after commit',
      () async {
        final bus = EventBus(sync: true);
        addTearDown(bus.destroy);
        final events = <EntityWrittenEvent>[];
        bus.on<EntityWrittenEvent>().listen(events.add);
        final writer = WriteEntityQuestRelationUseCase(
          transaction: const DatabaseTransaction(),
          activityLogService: ActivityLogService(ActivityLogRepository(), bus),
          creatureStarter: CreatureQuestStarterRepository(),
          creatureEnder: CreatureQuestEnderRepository(),
          goStarter: GameObjectQuestStarterRepository(),
          goEnder: GameObjectQuestEnderRepository(),
        );
        final db = Database.instance.laconic;
        Future<void> write({bool remove = false}) => writer.execute(
          entityId: 12,
          isGameObject: owner == 'gameobject',
          questId: 88,
          starter: true,
          ender: true,
          remove: remove,
        );
        Future<int> starters() => db.table('${owner}_queststarter').count();

        await db.statement('insert into ${owner}_questender values (12,88)');
        await expectLater(write(), throwsA(isA<DuplicateKeyException>()));
        expect(await starters(), 0);
        expect(events, isEmpty);
        await db.statement('delete from ${owner}_questender');
        await write();
        expect(events.single.log.details!.rows.map((row) => row.table), [
          '${owner}_queststarter',
          '${owner}_questender',
        ]);
        await db.statement('delete from ${owner}_questender');
        await expectLater(
          write(remove: true),
          throwsA(isA<RecordNotFoundException>()),
        );
        expect(await starters(), 1);
        expect(events, hasLength(1));
        await db.statement('insert into ${owner}_questender values (12,88)');
        await write(remove: true);
        expect(await starters(), 0);
        expect(events, hasLength(2));
        expect(events.last.log.details!.rows, hasLength(2));
      },
    );
  }
}
