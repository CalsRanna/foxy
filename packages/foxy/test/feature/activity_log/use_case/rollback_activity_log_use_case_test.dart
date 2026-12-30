import 'package:foxy/feature/activity_log/use_case/rollback_activity_log_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:test/test.dart';

void main() {
  group('RollbackActivityLogUseCase', () {
    test('checkEligibility rejects missing details and legacy deletes without snapshots', () {
      final noDetails = ActivityLogEntity(
        id: 1,
        module: 'game_tele',
        actionType: ActivityActionType.update,
        entityName: 'Spot',
        createdAt: DateTime.utc(2026, 11, 30),
      );
      expect(
        RollbackActivityLogUseCase.checkEligibility(noDetails).canRollback,
        isFalse,
      );

      final legacyDelete = ActivityLogEntity(
        id: 2,
        worldDatabase: 'world',
        module: 'game_tele',
        actionType: ActivityActionType.delete,
        entityName: 'Spot',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: {'id': 1},
            afterKey: null,
          ),
        ]),
      );
      expect(
        RollbackActivityLogUseCase.checkEligibility(legacyDelete).canRollback,
        isFalse,
      );

      final modernDelete = ActivityLogEntity(
        id: 3,
        worldDatabase: 'world',
        module: 'game_tele',
        actionType: ActivityActionType.delete,
        entityName: 'Spot',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: {'id': 1},
            afterKey: null,
            beforeRow: {'id': 1, 'name': 'Stormwind'},
          ),
        ]),
      );
      expect(
        RollbackActivityLogUseCase.checkEligibility(modernDelete).canRollback,
        isTrue,
      );
      final unscoped = ActivityLogEntity(
        module: modernDelete.module,
        entityName: modernDelete.entityName,
        actionType: modernDelete.actionType,
        createdAt: modernDelete.createdAt,
        details: modernDelete.details,
      );
      expect(
        RollbackActivityLogUseCase.checkEligibility(unscoped).canRollback,
        isFalse,
      );
      final legacyInsert = modernDelete.copyWith(
        actionType: ActivityActionType.create,
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: null,
            afterKey: {'id': 1},
          ),
        ]),
      );
      expect(
        RollbackActivityLogUseCase.checkEligibility(legacyInsert).canRollback,
        isFalse,
      );
    });

    test('Reverts multi-row changes in reverse order inside one transaction and logs inverse event', () async {
      final driver = _RollbackDriver();
      final bus = EventBus(sync: true);
      final published = <ActivityLogEntity>[];
      final sub = bus.on<EntityWrittenEvent>().listen(
        (event) => published.add(event.log),
      );
      addTearDown(() async {
        await sub.cancel();
        bus.destroy();
      });

      final activity = ActivityLogEntity(
        id: 42,
        worldDatabase: 'world',
        module: 'game_tele',
        actionType: ActivityActionType.update,
        entityName: 'Spot',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: {'id': 10},
            afterKey: {'id': 11},
            changes: {
              'id': ActivityFieldChange(10, 11),
              'name': ActivityFieldChange('OldName', 'NewName'),
            },
          ),
          ActivityRowChange(
            table: 'disables',
            beforeKey: null,
            afterKey: {'sourceType': 0, 'entry': 100},
            afterRow: {'sourceType': 0, 'entry': 100, 'flags': 1},
          ),
        ]),
      );

      final useCase = RollbackActivityLogUseCase(
        laconic: Laconic(driver),
        eventBus: bus,
      );
      await useCase.execute(activity, texts: FoxyTexts.chinese);

      expect(driver.transactionDepth, 0);
      expect(driver.beginCount, 1);
      expect(driver.commitCount, 1);
      expect(driver.rollbackCount, 0);
      expect(driver.writes, hasLength(2));
      // Second row (insert into disables) is reverted first via DELETE.
      expect(driver.writes[0].sql, startsWith('delete from `disables`'));
      expect(driver.writes[0].params, [0, 100]);
      // First row (update game_tele) is reverted second via UPDATE.
      expect(driver.writes[1].sql, startsWith('update `game_tele` set'));
      expect(driver.writes[1].params, [10, 'OldName', 11]);
      expect(published, hasLength(1));
      expect(published.single.entityName, '撤销 #42 Spot');
      expect(published.single.actionType, ActivityActionType.update);
    });

    test(
      'Reverts a captured delete by re-inserting beforeRow snapshot',
      () async {
        final driver = _RollbackDriver();
        final bus = EventBus(sync: true);
        final published = <ActivityLogEntity>[];
        final sub = bus.on<EntityWrittenEvent>().listen(
          (event) => published.add(event.log),
        );
        addTearDown(() async {
          await sub.cancel();
          bus.destroy();
        });

        final activity = ActivityLogEntity(
          id: 50,
          worldDatabase: 'world',
          module: 'game_tele',
          actionType: ActivityActionType.delete,
          entityName: 'Stormwind',
          createdAt: DateTime.utc(2026, 11, 30),
          details: const ActivityLogDetails([
            ActivityRowChange(
              table: 'game_tele',
              beforeKey: {'id': 5},
              afterKey: null,
              beforeRow: {'id': 5, 'name': 'Stormwind', 'map': 0},
            ),
          ]),
        );

        final useCase = RollbackActivityLogUseCase(
          laconic: Laconic(driver),
          eventBus: bus,
        );
        await useCase.execute(activity, texts: FoxyTexts.english);

        expect(driver.commitCount, 1);
        expect(driver.writes.single.sql, startsWith('insert into `game_tele`'));
        expect(driver.writes.single.params, [5, 'Stormwind', 0]);
        expect(published.single.actionType, ActivityActionType.create);
        expect(published.single.entityName, 'Undo #50 Stormwind');
      },
    );

    test('Rolls back transaction when target row no longer exists', () async {
      final driver = _RollbackDriver(affectedRows: 0);
      final bus = EventBus(sync: true);
      final published = <ActivityLogEntity>[];
      final sub = bus.on<EntityWrittenEvent>().listen(
        (event) => published.add(event.log),
      );
      addTearDown(() async {
        await sub.cancel();
        bus.destroy();
      });

      final activity = ActivityLogEntity(
        id: 60,
        worldDatabase: 'world',
        module: 'game_tele',
        actionType: ActivityActionType.create,
        entityName: 'Missing',
        createdAt: DateTime.utc(2026, 11, 30),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: null,
            afterKey: {'id': 999},
            afterRow: {'id': 999, 'name': 'Missing'},
          ),
        ]),
      );

      final useCase = RollbackActivityLogUseCase(
        laconic: Laconic(driver),
        eventBus: bus,
      );
      await expectLater(
        useCase.execute(activity, texts: FoxyTexts.chinese),
        throwsA(isA<RecordNotFoundException>()),
      );
      expect(driver.rollbackCount, 1);
      expect(driver.commitCount, 0);
      expect(published, isEmpty);
    });
  });
}

final class _RecordedWrite {
  final String sql;
  final List<Object?> params;

  const _RecordedWrite(this.sql, this.params);
}

final class _RollbackDriver implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();

  final int affectedRows;
  final writes = <_RecordedWrite>[];
  var beginCount = 0;
  var commitCount = 0;
  var rollbackCount = 0;
  var transactionDepth = 0;

  _RollbackDriver({this.affectedRows = 1});

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    writes.add(_RecordedWrite(sql, params));
    return affectedRows;
  }

  @override
  Future<void> close() async {}

  @override
  Future<int> insertAndGetId(String sql, [List<Object?> params = const []]) =>
      throw UnimplementedError();

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql == 'select database() as world_db') {
      return [
        LaconicResult.fromMap({'world_db': 'world'}),
      ];
    }
    if (sql.contains('`disables`')) {
      return [
        LaconicResult.fromMap({'sourceType': 0, 'entry': 100, 'flags': 1}),
      ];
    }
    if (params.first == 11) {
      return [
        LaconicResult.fromMap({'id': 11, 'name': 'NewName'}),
      ];
    }
    if (params.first == 999) return [];
    return [
      LaconicResult.fromMap({'id': 10, 'name': 'OldName'}),
    ];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    writes.add(_RecordedWrite(sql, params));
  }

  @override
  Future<T> transaction<T>(Future<T> Function() action) async {
    beginCount++;
    transactionDepth++;
    try {
      final result = await action();
      commitCount++;
      return result;
    } catch (_) {
      rollbackCount++;
      rethrow;
    } finally {
      transactionDepth--;
    }
  }
}
