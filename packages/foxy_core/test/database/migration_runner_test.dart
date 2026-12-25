import 'dart:io';
import 'dart:isolate';

import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:test/test.dart';

void main() {
  group('MigrationRunner', () {
    late List<String> versions;

    setUpAll(() async {
      // Derive the inventory independently of the runner's registration list.
      final directory = await Isolate.resolvePackageUri(
        Uri.parse('package:foxy_core/src/database/migration/'),
      );
      final files = Directory.fromUri(directory!).listSync().whereType<File>();
      final migrationFile = RegExp(r'^(migration_\d{12})\.dart$');
      versions = [
        for (final file in files)
          if (migrationFile.firstMatch(file.uri.pathSegments.last)
              case final match?)
            match[1]!,
      ]..sort();
    });

    test('Previously shipped migrations remain available for upgrades', () {
      // Fixed historical baseline. New migrations are covered by the inventory.
      expect(
        versions,
        containsAll([
          'migration_202604260000',
          'migration_202604260001',
          'migration_202604270000',
          'migration_202604280000',
          'migration_202605010000',
          'migration_202607190000',
          'migration_202608030000',
          'migration_202608090000',
          'migration_202608090001',
          'migration_202608090002',
          'migration_202611230000',
          'migration_202611290000',
          'migration_202611300000',
          'migration_202611300001',
          'migration_202611300002',
          'migration_202611300003',
          'migration_202611300004',
          'migration_202611300005',
          'migration_202612030000',
          'migration_202612140000',
          'migration_202612210000',
          'migration_202612220000',
          'migration_202612220001',
          'migration_202612220002',
          'migration_202612220003',
        ]),
      );
    });

    test('Initial migration creates the database and tables and records each migration in order', () async {
      final driver = _FakeDriver();
      await MigrationRunner(Laconic(driver)).run();

      expect(
        driver.sqlLog,
        contains(contains('create database if not exists')),
      );
      // Database creation must explicitly pin utf8mb4, otherwise old
      // servers default to latin1 and migrations inserting non-ASCII text
      // fail with 1366.
      expect(
        driver.sqlLog.firstWhere((sql) => sql.contains('create database')),
        contains('character set utf8mb4'),
      );
      // New databases default to utf8mb4; self-healing skips ALTER
      // DATABASE (no DDL).
      expect(
        driver.sqlLog.where((sql) => sql.contains('alter database')),
        isEmpty,
      );
      expect(driver.sqlLog, contains(contains('create table if not exists')));
      expect(driver.appliedMigrations, orderedEquals(versions));
      // With an empty information_schema driver, 202607190000 takes the
      // "column missing → skip" branch and produces no DROP COLUMN;
      // 202608030000 skips ALTER for never-imported DBC tables.
      expect(driver.sqlLog, isNot(contains(contains('drop column entity_id'))));
      expect(
        driver.sqlLog,
        isNot(contains(startsWith('alter table foxy.`dbc_'))),
      );
      expect(
        driver.sqlLog,
        containsAllInOrder([
          'alter table foxy.activity_log add column details longtext null',
          'alter table foxy.activity_log add column world_database varchar(64) collate utf8mb4_bin null',
        ]),
      );
      // Record order = create database → create table → migrations.
      final createDatabaseIndex = driver.sqlLog.indexWhere(
        (sql) => sql.contains('create database'),
      );
      final createTableIndex = driver.sqlLog.indexWhere(
        (sql) => sql.contains('create table'),
      );
      expect(createDatabaseIndex, lessThan(createTableIndex));
    });

    test('Rerunning skips migrations that were already applied', () async {
      final driver = _FakeDriver();
      final runner = MigrationRunner(Laconic(driver));
      await runner.run();
      final firstRun = driver.appliedMigrations.toList();
      driver.sqlLog.clear();

      await runner.run();

      final writes = RegExp(
        r'^\s*(insert|update|delete|replace|alter|drop|truncate)\b',
        caseSensitive: false,
      );
      expect(driver.appliedMigrations, firstRun);
      expect(driver.sqlLog.where(writes.hasMatch), isEmpty);
    });

    test('Bootstrap converts existing non-utf8mb4 tables and completes the migrations', () async {
      final driver = _FakeDriver(latin1Tables: ['features', 'activity_log']);
      await MigrationRunner(Laconic(driver)).run();

      // A legacy latin1 database triggers ALTER DATABASE, one CONVERT
      // statement per latin1 legacy table, and none for utf8mb4 tables.
      expect(
        driver.sqlLog,
        contains(contains('alter database foxy character set utf8mb4')),
      );
      final converts = driver.sqlLog.where(
        (sql) => sql.contains('convert to character set utf8mb4'),
      );
      expect(
        converts,
        unorderedEquals([contains('`features`'), contains('`activity_log`')]),
      );
      // Existing legacy tables do not affect migration execution.
      expect(driver.appliedMigrations, orderedEquals(versions));
    });

    test(
      'A failed migration stops the run and is retried before later migrations',
      () async {
        const failed = 'migration_202607190000';
        const dropColumn =
            'alter table foxy.activity_log drop column entity_id';
        final driver = _FakeDriver(
          failOnSql: dropColumn,
          hasEntityIdColumn: true,
        );
        final runner = MigrationRunner(Laconic(driver));
        await expectLater(runner.run(), throwsStateError);
        expect(driver.sqlLog.last, dropColumn);
        expect(
          driver.appliedMigrations,
          orderedEquals(versions.takeWhile((version) => version != failed)),
        );

        driver.failOnSql = null;
        driver.sqlLog.clear();
        await runner.run();

        expect(driver.sqlLog, contains(dropColumn));
        expect(driver.appliedMigrations, orderedEquals(versions));
      },
    );
  });
}

/// Retain insertion order and duplicates so repeated writes remain observable.
final class _FakeDriver implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();

  String? failOnSql;

  /// Simulates whether 202607190000's probed activity_log.entity_id column
  /// exists.
  final bool hasEntityIdColumn;

  /// Simulates the legacy non-utf8mb4 table list scanned by the bootstrap
  /// _ensureUtf8mb4.
  final List<String> latin1Tables;
  final sqlLog = <String>[];
  final appliedMigrations = <String>[];

  _FakeDriver({
    this.failOnSql,
    this.hasEntityIdColumn = false,
    this.latin1Tables = const [],
  });

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    sqlLog.add(sql);
    _maybeFail(sql);
    _recordInsert(sql, params);
    return 1;
  }

  @override
  Future<void> close() async {}

  @override
  Future<int> insertAndGetId(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    sqlLog.add(sql);
    _maybeFail(sql);
    return 1;
  }

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    sqlLog.add(sql);
    _maybeFail(sql);
    if (sql.contains('migrations')) {
      // Applied-migration list: pluck fetches all names in one call.
      return [
        for (final name in appliedMigrations)
          LaconicResult.fromMap({'name': name}),
      ];
    }
    if (sql.contains('information_schema')) {
      if (sql.contains('schemata')) {
        // SCHEMATA probe: legacy non-utf8mb4 tables mean the database still
        // defaults to latin1; otherwise it is already utf8mb4. Result keys
        // follow the query aliases, not the server's information_schema
        // casing.
        return [
          LaconicResult.fromMap({
            'collation': latin1Tables.isEmpty
                ? 'utf8mb4_unicode_ci'
                : 'latin1_swedish_ci',
          }),
        ];
      }
      if (sql.contains('table_collation')) {
        // The bootstrap _ensureUtf8mb4 table scan (filter pushed into SQL):
        // only legacy non-utf8mb4 tables are returned.
        return [
          for (final table in latin1Tables)
            LaconicResult.fromMap({'name': table}),
        ];
      }
      // The columns probe (202607190000) follows config; the tables probe
      // (202608030000) always returns "table missing" → the migration
      // idles.
      final count =
          sql.contains('columns') &&
              params.contains('entity_id') &&
              hasEntityIdColumn
          ? 1
          : 0;
      return [
        LaconicResult.fromMap({'aggregate': count}),
      ];
    }
    return const [];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    sqlLog.add(sql);
    _maybeFail(sql);
    _recordInsert(sql, params);
  }

  @override
  Future<T> transaction<T>(Future<T> Function() action) => action();

  void _maybeFail(String sql) {
    if (failOnSql != null && sql.contains(failOnSql!)) {
      throw StateError('boom: $sql');
    }
  }

  /// laconic routes inserts without auto-increment columns through
  /// [statement]; both paths are recorded.
  void _recordInsert(String sql, List<Object?> params) {
    if (sql.toLowerCase().contains('migrations') &&
        sql.toLowerCase().contains('insert')) {
      appliedMigrations.add(params.first.toString());
    }
  }
}
