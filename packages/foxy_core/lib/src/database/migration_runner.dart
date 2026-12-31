import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/migration/migration_202604260000.dart';
import 'package:foxy_core/src/database/migration/migration_202604260001.dart';
import 'package:foxy_core/src/database/migration/migration_202604270000.dart';
import 'package:foxy_core/src/database/migration/migration_202604280000.dart';
import 'package:foxy_core/src/database/migration/migration_202605010000.dart';
import 'package:foxy_core/src/database/migration/migration_202607190000.dart';
import 'package:foxy_core/src/database/migration/migration_202608030000.dart';
import 'package:foxy_core/src/database/migration/migration_202608090000.dart';
import 'package:foxy_core/src/database/migration/migration_202608090001.dart';
import 'package:foxy_core/src/database/migration/migration_202608090002.dart';
import 'package:foxy_core/src/database/migration/migration_202611230000.dart';
import 'package:foxy_core/src/database/migration/migration_202611290000.dart';
import 'package:foxy_core/src/database/migration/migration_202611300000.dart';
import 'package:foxy_core/src/database/migration/migration_202611300001.dart';
import 'package:foxy_core/src/database/migration/migration_202611300002.dart';
import 'package:foxy_core/src/database/migration/migration_202611300003.dart';
import 'package:foxy_core/src/database/migration/migration_202611300004.dart';
import 'package:foxy_core/src/database/migration/migration_202611300005.dart';
import 'package:foxy_core/src/database/migration/migration_202612030000.dart';
import 'package:foxy_core/src/database/migration/migration_202612140000.dart';
import 'package:foxy_core/src/database/migration/migration_202612210000.dart';
import 'package:foxy_core/src/database/migration/migration_202612220000.dart';
import 'package:foxy_core/src/database/migration/migration_202612220001.dart';
import 'package:foxy_core/src/database/migration/migration_202612220002.dart';
import 'package:foxy_core/src/database/migration/migration_202612220003.dart';
import 'package:foxy_core/src/database/migration/migration_202612250000.dart';
import 'package:foxy_core/src/database/migration/migration_202612310000.dart';
import 'package:foxy_core/src/logging/logger_util.dart';
import 'package:laconic/laconic.dart';

abstract class Migration {
  String get name;
  Future<void> migrate(Laconic laconic);
}

class MigrationRunner {
  final Laconic laconic;

  const MigrationRunner(this.laconic);

  Future<void> run() async {
    try {
      await _run();
    } catch (error, stackTrace) {
      // Restricted accounts (world DB read/write only) already fail at
      // database/table creation during bootstrap; the log adds a permission
      // hint so users know extra grants on the foxy database are needed.
      LoggerUtil.instance.e(
        'Migration failed. Check that the database account has CREATE, ALTER, '
        'and RENAME privileges on the ${Database.foxySchema} database.',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> _ensureMigrationsTable() async {
    final tableCount = await laconic
        .table('information_schema.tables')
        .where('table_schema', Database.foxySchema)
        .where('table_name', 'migrations')
        .where('table_type', 'BASE TABLE')
        .count();
    if (tableCount == 0) {
      await laconic.statement(
        'create table if not exists foxy.migrations ('
        'name varchar(191) not null primary key, '
        'applied_at timestamp default current_timestamp'
        ') default charset=utf8mb4 collate=utf8mb4_unicode_ci',
      );
      return;
    }

    final nameColumnCount = await laconic
        .table('information_schema.columns')
        .where('table_schema', Database.foxySchema)
        .where('table_name', 'migrations')
        .where('column_name', 'name')
        .count();
    if (nameColumnCount == 0) {
      throw StateError(
        'Incompatible ${Database.foxySchema}.migrations table: '
        'missing required "name" column.',
      );
    }
  }

  /// Unifies the foxy database and all its tables to utf8mb4 (idempotent,
  /// run on every startup).
  ///
  /// Safety: the 1366 error guarantees non-utf8mb4 columns cannot contain
  /// non-ASCII data (Chinese cannot be written at all), so
  /// `CONVERT TO CHARACTER SET utf8mb4` cannot produce double mojibake;
  /// Chinese in utf8 (3-byte) columns converts losslessly.
  ///
  /// Steady-state optimization: if the database is already utf8mb4, skip
  /// ALTER DATABASE (no DDL); table scanning pushes the filter into SQL,
  /// so zero round-trips when no non-mb4 tables remain.
  Future<void> _ensureUtf8mb4() async {
    // Aliased keys: MySQL labels information_schema columns in uppercase
    // (DEFAULT_COLLATION_NAME) while MariaDB keeps them lowercase, so the
    // alias is the only stable name to read from the result row.
    final schemaRows = await laconic
        .table('information_schema.schemata')
        .select(['default_collation_name as collation'])
        .where('schema_name', Database.foxySchema)
        .get();
    final dbCollation = schemaRows.isEmpty
        ? null
        : schemaRows.first.toMap()['collation'] as String?;
    if (dbCollation == null || !dbCollation.startsWith('utf8mb4')) {
      await laconic.statement(
        'alter database ${Database.foxySchema} character set utf8mb4 collate utf8mb4_unicode_ci',
      );
    }
    final rows = await laconic
        .table('information_schema.tables')
        .select(['table_name as name'])
        .where('table_schema', Database.foxySchema)
        .where('table_type', 'BASE TABLE')
        .whereNotLike('table_collation', 'utf8mb4%')
        .get();
    for (final row in rows) {
      final tableName = row.toMap()['name'] as String;
      await laconic.statement(
        'alter table foxy.`$tableName` '
        'convert to character set utf8mb4 collate utf8mb4_unicode_ci',
      );
    }
  }

  Future<void> _run() async {
    // Bootstrap: ensure the foxy database and migrations table exist.
    // The charset must be explicitly pinned to utf8mb4: old servers
    // (MySQL 5.x one-click packs) default to latin1; without the explicit
    // declaration the foxy database/tables inherit latin1 and migrations
    // inserting non-ASCII text fail with 1366, blocking startup.
    await laconic.statement(
      'create database if not exists ${Database.foxySchema} '
      'character set utf8mb4 collate utf8mb4_unicode_ci',
    );
    await _ensureMigrationsTable();
    // Legacy self-healing: databases created before this fix may already
    // be latin1/utf8 (non-mb4). This must run before migrations — the
    // non-ASCII-inserting migrations come first in the list and would
    // deadlock with 1366 on latin1 tables, so migrations appended later
    // would never run.
    await _ensureUtf8mb4();

    // Run migrations in order: fetch all applied migrations in one query to
    // avoid one COUNT round-trip per migration.
    final rows =
        await laconic.table('foxy.migrations').pluck('name') as List<dynamic>;
    final applied = rows.cast<String>().toSet();
    final List<Migration> migrations = [
      Migration202604260000(),
      Migration202604260001(),
      Migration202604270000(),
      Migration202604280000(),
      Migration202605010000(),
      Migration202607190000(),
      Migration202608030000(),
      Migration202608090000(),
      Migration202608090001(),
      Migration202608090002(),
      Migration202611230000(),
      Migration202611290000(),
      Migration202611300000(),
      Migration202611300001(),
      Migration202611300002(),
      Migration202611300003(),
      Migration202611300004(),
      Migration202611300005(),
      Migration202612030000(),
      Migration202612140000(),
      Migration202612210000(),
      Migration202612220000(),
      Migration202612220001(),
      Migration202612220002(),
      Migration202612220003(),
      Migration202612250000(),
      Migration202612310000(),
    ];

    final knownNames = {for (final migration in migrations) migration.name};
    final unknownVersions = applied.difference(knownNames);
    if (unknownVersions.isNotEmpty) {
      LoggerUtil.instance.w(
        'Found unrecognized migration versions in '
        '${Database.foxySchema}.migrations: '
        '${(unknownVersions.toList()..sort()).join(', ')}',
      );
    }

    for (final migration in migrations) {
      if (applied.contains(migration.name)) continue;

      await migration.migrate(laconic);
      await laconic.table('foxy.migrations').insertOrIgnore([
        {'name': migration.name},
      ]);
    }
  }

  /// Inserts seed rows into `foxy.features` only for `router_menu` values
  /// that do not already exist, keeping seed migrations idempotent on retries
  /// or resumed upgrades.
  static Future<void> insertFeaturesIfMissing(
    Laconic laconic,
    List<Map<String, Object?>> rows,
  ) async {
    if (rows.isEmpty) return;
    final routerMenus = [
      for (final row in rows)
        if (row['router_menu'] case final String menu) menu,
    ];
    final Set<String> existing = routerMenus.isEmpty
        ? const <String>{}
        : (await laconic
                      .table('foxy.features')
                      .whereIn('router_menu', routerMenus)
                      .pluck('router_menu')
                  as List<dynamic>)
              .whereType<String>()
              .toSet();
    final missing = [
      for (final row in rows)
        if (!existing.contains(row['router_menu'])) row,
    ];
    if (missing.isEmpty) return;
    await laconic.table('foxy.features').insert(missing);
  }
}
