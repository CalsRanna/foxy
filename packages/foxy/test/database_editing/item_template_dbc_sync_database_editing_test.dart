import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/repository/activity_log_repository.dart';
import 'package:foxy/repository/dbc_item_repository.dart';
import 'package:foxy/repository/item_template_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';
import 'package:foxy/use_case/item_template/copy_item_template_use_case.dart';
import 'package:foxy/use_case/item_template/destroy_item_template_use_case.dart';
import 'package:foxy/use_case/item_template/save_item_template_use_case.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  setUp(() {
    GetIt.instance.registerSingleton(EventBus(sync: true));
  });

  tearDown(() async {
    GetIt.instance.get<EventBus>().destroy();
    await GetIt.instance.reset();
  });

  test('ItemTemplateRepository writes stay scoped to item_template without touching foxy.dbc_item', () async {
    final env = _build();
    await env.repository.storeItemTemplate(_candidate());
    await env.repository.updateItemTemplate(56807, _candidate());
    await env.repository.destroyItemTemplate(56807);

    expect(_dbcQueries(env.queries), isEmpty);
  });

  test('Creating an item via SaveItemTemplateUseCase writes all eight mapped columns to foxy.dbc_item', () async {
    final env = _build();
    final candidate = _candidate();

    final storedKey = await env.saveUseCase.execute(
      SaveItemTemplateInput(originalKey: null, candidate: candidate),
    );
    expect(storedKey, 56807);

    final dbcWrites = _dbcWriteQueries(env.queries);
    expect(dbcWrites, hasLength(1));
    expect(dbcWrites.single.sql.toLowerCase(), contains('insert'));
    expect(dbcWrites.single.bindings, [56807, 16, 8, -1, 0, 58830, 0, 2]);
  });

  test(
    'An existing DBC row is updated without inserting a duplicate',
    () async {
      final env = _build(
        selectResult: [
          {'ID': 56807},
        ],
      );

      await env.saveUseCase.execute(
        SaveItemTemplateInput(originalKey: null, candidate: _candidate()),
      );

      final dbcWrites = _dbcWriteQueries(env.queries);
      expect(dbcWrites, hasLength(1));
      expect(dbcWrites.single.sql.toLowerCase(), contains('update'));
      expect(dbcWrites.single.bindings, [
        56807,
        16,
        8,
        -1,
        0,
        58830,
        0,
        2,
        56807,
      ]);
    },
  );

  test('Saving a changed display ID updates the DBC row', () async {
    final env = _build(
      selectResult: [
        {'ID': 56807},
      ],
    );

    await env.saveUseCase.execute(
      SaveItemTemplateInput(
        originalKey: 56807,
        candidate: _candidate().copyWith(displayId: 70000),
      ),
    );

    final dbcWrites = _dbcWriteQueries(env.queries);
    expect(dbcWrites, hasLength(1));
    expect(dbcWrites.single.sql.toLowerCase(), contains('update'));
    expect(dbcWrites.single.bindings, [
      56807,
      16,
      8,
      -1,
      0,
      70000,
      0,
      2,
      56807,
    ]);
  });

  test(
    'Changing entry deletes the old DBC row and writes the new ID',
    () async {
      final env = _build(
        selectResult: [
          {'ID': 56807},
        ],
      );

      await env.saveUseCase.execute(
        SaveItemTemplateInput(
          originalKey: 50000,
          candidate: _candidate().copyWith(entry: 56807),
        ),
      );

      final dbcWrites = _dbcWriteQueries(env.queries);
      expect(dbcWrites, hasLength(2));
      expect(dbcWrites[0].sql.toLowerCase(), contains('delete'));
      expect(dbcWrites[0].bindings, [50000]);
      expect(dbcWrites[1].sql.toLowerCase(), contains('update'));
      expect(dbcWrites[1].bindings, [56807, 16, 8, -1, 0, 58830, 0, 2, 56807]);
    },
  );

  test('Copying an item via CopyItemTemplateUseCase also syncs the copied row to foxy.dbc_item', () async {
    final env = _build(
      selectFor: (sql) {
        if (sql.contains('dbc_item')) return const [];
        if (sql.contains('max(')) {
          return const [
            {'max_id': 56807},
          ];
        }
        return [_candidate().toJson()];
      },
    );

    final copiedKey = await env.copyUseCase.execute(56807);
    expect(copiedKey, 56808);

    final dbcWrites = _dbcWriteQueries(env.queries);
    expect(dbcWrites, hasLength(1));
    expect(dbcWrites.single.sql.toLowerCase(), contains('insert'));
    expect(dbcWrites.single.bindings, [56808, 16, 8, -1, 0, 58830, 0, 2]);
  });

  test('Deleting an item also deletes its DBC row', () async {
    final env = _build();

    await env.destroyUseCase.execute(56807);

    final dbcWrites = _dbcWriteQueries(env.queries);
    expect(dbcWrites, hasLength(1));
    expect(dbcWrites.single.sql.toLowerCase(), contains('delete'));
    expect(dbcWrites.single.bindings, [56807]);
  });

  test('Deleting an item succeeds when its DBC row is missing', () async {
    final env = _build(
      affectingRowsFor: (sql) => sql.contains('dbc_item') ? 0 : 1,
    );

    await env.destroyUseCase.execute(56807);
  });

  test(
    'Best-effort DBC synchronization failures do not prevent an item save',
    () async {
      final env = _build(selectThrowsFor: (sql) => sql.contains('dbc_item'));

      final storedKey = await env.saveUseCase.execute(
        SaveItemTemplateInput(originalKey: null, candidate: _candidate()),
      );
      expect(storedKey, 56807);
      // The existence-check select is recorded even though it throws; the
      // sync must stop there and never reach a dbc_item insert.
      final dbcQueries = _dbcQueries(env.queries);
      expect(dbcQueries, hasLength(1));
      expect(dbcQueries.single.sql.toLowerCase(), contains('select'));
    },
  );
}

({
  List<LaconicQuery> queries,
  ItemTemplateRepository repository,
  SaveItemTemplateUseCase saveUseCase,
  CopyItemTemplateUseCase copyUseCase,
  DestroyItemTemplateUseCase destroyUseCase,
})
_build({
  List<Map<String, Object?>> selectResult = const [],
  List<Map<String, Object?>> Function(String sql)? selectFor,
  bool Function(String sql)? selectThrowsFor,
  int Function(String sql)? affectingRowsFor,
}) {
  final queries = <LaconicQuery>[];
  final laconic = Laconic(
    _RecordingDriver(
      selectResult: selectResult,
      selectFor: selectFor,
      selectThrowsFor: selectThrowsFor,
      affectingRowsFor: affectingRowsFor,
    ),
    listen: queries.add,
  );
  final repository = _TestItemTemplateRepository(laconic);
  final dbcItemRepository = _TestDbcItemRepository(laconic);
  final activityLogService = ActivityLogService(_FakeActivityLogRepository());
  return (
    queries: queries,
    repository: repository,
    saveUseCase: SaveItemTemplateUseCase(
      itemTemplateRepository: repository,
      dbcItemRepository: dbcItemRepository,
      activityLogService: activityLogService,
    ),
    copyUseCase: CopyItemTemplateUseCase(
      itemTemplateRepository: repository,
      dbcItemRepository: dbcItemRepository,
      activityLogService: activityLogService,
    ),
    destroyUseCase: DestroyItemTemplateUseCase(
      itemTemplateRepository: repository,
      dbcItemRepository: dbcItemRepository,
      activityLogService: activityLogService,
    ),
  );
}

ItemTemplateEntity _candidate() {
  return const ItemTemplateEntity(
    entry: 56807,
    className: 16,
    subclass: 8,
    soundOverrideSubclass: -1,
    material: 0,
    displayId: 58830,
    inventoryType: 0,
    sheath: 2,
  );
}

List<LaconicQuery> _dbcQueries(List<LaconicQuery> queries) {
  return queries.where((q) => q.sql.contains('dbc_item')).toList();
}

List<LaconicQuery> _dbcWriteQueries(List<LaconicQuery> queries) {
  return _dbcQueries(queries)
      .where((q) => !q.sql.trimLeft().toLowerCase().startsWith('select'))
      .toList();
}

final class _FakeActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}

class _RecordingDriver implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();
  final int affectedRows = 1;
  final List<Map<String, Object?>> selectResult;
  final List<Map<String, Object?>> Function(String sql)? selectFor;
  final bool Function(String sql)? selectThrowsFor;
  final int Function(String sql)? affectingRowsFor;

  _RecordingDriver({
    this.selectResult = const [],
    this.selectFor,
    this.selectThrowsFor,
    this.affectingRowsFor,
  });

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final fn = affectingRowsFor;
    return fn != null ? fn(sql) : affectedRows;
  }

  @override
  Future<void> close() async {}

  @override
  Future<int> insertAndGetId(
    String sql, [
    List<Object?> params = const [],
  ]) async => 1;

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final fn = selectThrowsFor;
    if (fn != null && fn(sql)) throw StateError('simulated sync failure');
    final rows = selectFor?.call(sql) ?? selectResult;
    return [for (final row in rows) LaconicResult.fromMap(row)];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {}

  @override
  Future<T> transaction<T>(Future<T> Function() action) => action();
}

class _TestDbcItemRepository extends DbcItemRepository {
  @override
  final Laconic laconic;

  _TestDbcItemRepository(this.laconic);
}

class _TestItemTemplateRepository extends ItemTemplateRepository {
  @override
  final Laconic laconic;

  _TestItemTemplateRepository(this.laconic);
}
