@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/feature/activity_log/use_case/rollback_activity_log_use_case.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_custom_attr_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_custom_attr_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

import 'integration_mysql.dart';

void main() {
  if (!allowDropFoxyDatabase) {
    test('Activity history requires a disposable MySQL instance', () {
      markTestSkipped(
        'Set FOXY_TEST_MYSQL_ALLOW_DROP=1 for destructive migration tests',
      );
    });
    return;
  }
  const ddl = [
    'drop table if exists spell_custom_attr',
    'create table spell_custom_attr (spell_id int primary key, '
        'attributes int not null, note varchar(30) null) engine=InnoDB',
  ];
  final db = Database.instance;
  final repo = SpellCustomAttrRepository();
  final logs = ActivityLogRepository();
  final bus = EventBus(sync: true);
  final rollback = RollbackActivityLogUseCase(eventBus: bus);
  const exporter = ExportActivitySqlUseCase();

  Future<ActivityLogEntity> record(
    ActivityActionType action,
    Future<void> Function() write,
  ) async {
    late ActivityLogEntity captured;
    await EntityWrittenEvent.capture(() async {
      await write();
      EntityWrittenEvent.dispatch(
        ActivityLogEntity(
          module: 'spell_custom_attr',
          actionType: action,
          entityName: 'Test spell',
          createdAt: DateTime.now(),
        ),
        (log) => captured = log,
      );
    });
    await logs.storeActivityLog(captured);
    return (await logs.getActivityLogs()).first;
  }

  SpellCustomAttrEntity attr(int id, int value) =>
      SpellCustomAttrEntity(spellId: id, attributes: value);

  setUp(() async {
    await connectIntegrationWorldDatabase(ddl);
    await MigrationRunner(db.laconic).run();
    await db.laconic.statement('delete from foxy.activity_log');
  });
  tearDownAll(() async {
    bus.destroy();
    await db.close();
  });

  test(
    'Switching worlds hides the original activity and blocks stale handles',
    () async {
      final log = await record(ActivityActionType.create, () async {
        await repo.storeSpellCustomAttr(attr(100, 1));
      });
      expect(log.worldDatabase, db.effectiveConfig.database);
      expect(await logs.countActivityLogs(), 1);
      await connectIntegrationWorldDatabase(ddl, schema: 'foxy_it_other_world');
      // Even identical values must not make this a valid rollback target.
      await repo.storeSpellCustomAttr(attr(100, 1));
      expect(await logs.getActivityLogs(), isEmpty);
      expect(await logs.countActivityLogs(), 0);
      await expectLater(
        rollback.execute(log, texts: FoxyTexts.chinese),
        throwsA(isA<ActivityDatabaseException>()),
      );
      await expectLater(
        exporter.execute([
          log,
        ], options: ActivitySqlExportOptions(texts: FoxyTexts.chinese)),
        throwsA(isA<ActivityDatabaseException>()),
      );
      expect((await repo.getSpellCustomAttr(100))!.attributes, 1);
    },
  );

  test(
    'Legacy logs stay readable and cannot be replayed against this world',
    () async {
      await db.laconic.statement(
        'alter table foxy.activity_log drop column world_database',
      );
      await db.laconic.statement(
        "delete from foxy.migrations where name = 'migration_202612140000'",
      );
      await db.laconic.statement(
        "insert into foxy.activity_log (module, action_type, entity_name, details) "
        "values ('spell_custom_attr', 'delete', 'Legacy', ?)",
        [
          const ActivityLogDetails([
            ActivityRowChange(
              table: 'spell_custom_attr',
              beforeKey: {'spell_id': 100},
              afterKey: null,
              beforeRow: {'spell_id': 100, 'attributes': 1},
            ),
          ]).toJson(),
        ],
      );
      await MigrationRunner(db.laconic).run();
      final log = (await logs.getActivityLogs()).single;
      expect(log.details!.rows.single.beforeRow!['attributes'], 1);
      expect(log.worldDatabase, isNull);
      await expectLater(
        rollback.execute(log, texts: FoxyTexts.chinese),
        throwsA(isA<ActivityDatabaseException>()),
      );
      expect(await repo.countSpellCustomAttrs(), 0);
    },
  );

  test(
    'Undoing a multi-row update rolls back earlier writes on conflict',
    () async {
      await repo.storeSpellCustomAttr(attr(1, 1));
      await repo.storeSpellCustomAttr(attr(2, 1));
      final log = await record(ActivityActionType.update, () async {
        await repo.updateSpellCustomAttr(1, attr(1, 2));
        await repo.updateSpellCustomAttr(2, attr(2, 2));
      });
      await repo.updateSpellCustomAttr(1, attr(1, 3));
      await expectLater(
        rollback.execute(log, texts: FoxyTexts.chinese),
        throwsA(isA<ActivityConflictException>()),
      );
      expect((await repo.getSpellCustomAttr(1))!.attributes, 3);
      expect((await repo.getSpellCustomAttr(2))!.attributes, 2);
      await repo.updateSpellCustomAttr(1, attr(1, 2));
      await db.laconic.statement(
        "update spell_custom_attr set note = 'keep' where spell_id = 1",
      );
      await rollback.execute(log, texts: FoxyTexts.chinese);
      expect((await repo.getSpellCustomAttr(1))!.attributes, 1);
      expect((await repo.getSpellCustomAttr(2))!.attributes, 1);
      final rows = await db.laconic.select(
        'select note from spell_custom_attr where spell_id = 1',
      );
      expect(rows.single['note'], 'keep');
    },
  );

  test(
    'A copy keeps its stored snapshot after edits, key changes and deletion',
    () async {
      final created = await record(ActivityActionType.copy, () async {
        await repo.storeSpellCustomAttr(attr(200, 7));
      });
      expect(created.details!.rows.single.afterRow, {
        'spell_id': 200,
        'attributes': 7,
        'note': null,
      });
      await repo.updateSpellCustomAttr(200, attr(200, 8));
      await expectLater(
        rollback.execute(created, texts: FoxyTexts.chinese),
        throwsA(isA<ActivityConflictException>()),
      );
      expect((await repo.getSpellCustomAttr(200))!.attributes, 8);
      final moved = await record(
        ActivityActionType.update,
        () => repo.updateSpellCustomAttr(200, attr(201, 9)),
      );
      await repo.destroySpellCustomAttr(201);
      final patch = await exporter.execute([
        moved,
        created,
      ], options: ActivitySqlExportOptions(texts: FoxyTexts.chinese));
      expect(patch.skippedCount, 0);
      expect(patch.sql, contains('VALUES (200, 7, NULL)'));
      expect(
        patch.sql,
        contains('UPDATE `spell_custom_attr` SET `spell_id` = 201'),
      );
      expect(patch.statementCount, 3);
    },
  );

  test(
    'Undoing a creation and its inverse restores the captured row',
    () async {
      final log = await record(ActivityActionType.create, () async {
        await repo.storeSpellCustomAttr(attr(100, 1));
      });
      final inverse = bus.on<EntityWrittenEvent>().first;
      await rollback.execute(log, texts: FoxyTexts.chinese);
      expect(await repo.getSpellCustomAttr(100), isNull);
      final restored = bus.on<EntityWrittenEvent>().first;
      await rollback.execute((await inverse).log, texts: FoxyTexts.chinese);
      expect((await repo.getSpellCustomAttr(100))!.attributes, 1);
      expect(
        (await restored).log.details!.rows.single.afterRow,
        log.details!.rows.single.afterRow,
      );
    },
  );
}
