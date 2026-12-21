import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_registry.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempDir;
  late Directory dbcDir;
  late Directory mpqDir;
  late _CapturingDbcSyncUtil syncUtil;
  late _FakeRegistry registry;

  const activeConfig = MysqlConfig(
    host: '127.0.0.1',
    port: 43306,
    database: 'active_world',
    username: 'active_user',
    password: 'active_password',
    useSsl: false,
  );

  setUp(() async {
    await Database.instance.close();
    tempDir = Directory.systemTemp.createTempSync('foxy_sync_cfg_');
    dbcDir = Directory(p.join(tempDir.path, 'dbc'))..createSync();
    mpqDir = Directory(p.join(tempDir.path, 'mpq'))..createSync();
    syncUtil = _CapturingDbcSyncUtil();
    registry = _FakeRegistry();
  });

  tearDown(() async {
    await Database.instance.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'All four data-sync use cases throw when database is not connected',
    () async {
      final configUtil = _MemoryConfigUtil({
        'host': 'stale.example.com',
        'port': '3306',
        'database': 'stale_world',
      });
      final definitions = [DbcDefinitions.byTable['dbc_spell_duration']!];
      final mpqPath = p.join(mpqDir.path, 'patch-zhCN-5.mpq');

      final importUseCase = ImportDbcUseCase(
        configUtil: configUtil,
        dbcSyncUtil: syncUtil,
      );
      await expectLater(
        importUseCase.execute(ImportDbcInput(directory: dbcDir.path)),
        throwsA(isA<DatabaseNotConnectedException>()),
      );
      expect(configUtil.data.containsKey('dbc_dir'), isFalse);

      final exportUseCase = ExportDbcUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await expectLater(
        exportUseCase.execute(
          ExportDbcInput(
            definitions: definitions,
            outputDirectory: dbcDir.path,
          ),
        ),
        throwsA(isA<DatabaseNotConnectedException>()),
      );

      final mpqUseCase = MpqExportUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await expectLater(
        mpqUseCase.execute(
          MpqExportInput(definitions: definitions, mpqFilePath: mpqPath),
        ),
        throwsA(isA<DatabaseNotConnectedException>()),
      );

      final combinedUseCase = CombinedExportUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await expectLater(
        combinedUseCase.execute(
          CombinedExportInput(
            definitions: definitions,
            dbcOutputDirectory: dbcDir.path,
            mpqFilePath: mpqPath,
          ),
        ),
        throwsA(isA<DatabaseNotConnectedException>()),
      );
    },
  );

  test('Quick Jump finds newly imported spells without reconnecting', () async {
    await Database.instance.connect(activeConfig);
    final getIt = GetIt.instance;
    addTearDown(() => getIt.reset());
    DI.ensureInitialized();
    getIt.pushNewScope();
    getIt.registerSingleton<ConfigUtil>(_MemoryConfigUtil({}));
    getIt.registerSingleton<DbcSyncUtil>(syncUtil);
    await getIt.resetLazySingleton<ImportDbcUseCase>();
    final search = GlobalEntitySearchUseCase.custom(
      loadCatalog: () async => TableCatalog([
        if (syncUtil.lastImportConfig != null)
          const TableInfo(
            database: 'foxy',
            name: 'dbc_spell',
            columns: [
              ColumnInfo(name: 'ID'),
              ColumnInfo(name: 'Name_lang_enUS'),
            ],
          ),
      ]),
      query: (sql, [params = const []]) async => [
        {'id': 133, 'name': 'Fireball'},
      ],
    );
    getIt.registerSingleton(search);
    expect(await search.search('133'), isEmpty);
    await getIt.get<ImportDbcUseCase>().execute(
      ImportDbcInput(directory: dbcDir.path),
    );
    expect((await search.search('133')).map((hit) => hit.name), ['Fireball']);
  });

  test(
    'All four data-sync use cases pass Database.instance.effectiveConfig',
    () async {
      await Database.instance.connect(activeConfig);
      final configUtil = _MemoryConfigUtil({
        'host': 'stale.example.com',
        'port': '3306',
        'database': 'stale_world',
        'username': 'stale_user',
        'password': 'stale_password',
      });
      final definitions = [DbcDefinitions.byTable['dbc_spell_duration']!];
      final mpqPath = p.join(mpqDir.path, 'patch-zhCN-5.mpq');

      final importUseCase = ImportDbcUseCase(
        configUtil: configUtil,
        dbcSyncUtil: syncUtil,
      );
      await importUseCase.execute(ImportDbcInput(directory: dbcDir.path));
      expect(syncUtil.lastImportConfig, same(activeConfig));
      expect(configUtil.data['dbc_dir'], dbcDir.path);

      final exportUseCase = ExportDbcUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await exportUseCase.execute(
        ExportDbcInput(definitions: definitions, outputDirectory: dbcDir.path),
      );
      expect(syncUtil.lastExportConfig, same(activeConfig));

      final mpqUseCase = MpqExportUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await mpqUseCase.execute(
        MpqExportInput(definitions: definitions, mpqFilePath: mpqPath),
      );
      expect(syncUtil.lastMpqConfig, same(activeConfig));

      syncUtil.lastExportConfig = null;
      final combinedUseCase = CombinedExportUseCase(
        registry: registry,
        dbcSyncUtil: syncUtil,
      );
      await combinedUseCase.execute(
        CombinedExportInput(
          definitions: definitions,
          dbcOutputDirectory: dbcDir.path,
          mpqFilePath: mpqPath,
        ),
      );
      expect(syncUtil.lastExportConfig, same(activeConfig));
    },
  );
}

final class _CapturingDbcSyncUtil extends DbcSyncUtil {
  MysqlConfig? lastImportConfig;
  MysqlConfig? lastExportConfig;
  MysqlConfig? lastMpqConfig;

  @override
  Stream<DbcSyncProgress> export({
    required List<DbcDefinition> definitions,
    required String outputDirectory,
    required MysqlConfig mysqlConfig,
  }) {
    lastExportConfig = mysqlConfig;
    return Stream.value(
      const DbcSyncResult(
        operation: DbcSyncOperation.export,
        completed: 1,
        skipped: 0,
        errors: [],
      ),
    );
  }

  @override
  Stream<DbcSyncProgress> exportMpq({
    required List<DbcDefinition> definitions,
    required String mpqFilePath,
    required MysqlConfig mysqlConfig,
  }) {
    lastMpqConfig = mysqlConfig;
    return Stream.value(
      const DbcSyncResult(
        operation: DbcSyncOperation.export,
        completed: 1,
        skipped: 0,
        errors: [],
      ),
    );
  }

  @override
  Stream<DbcSyncProgress> exportMpqFromDirectory({
    required String directory,
    required String mpqFilePath,
  }) {
    return Stream.value(
      const DbcSyncResult(
        operation: DbcSyncOperation.export,
        completed: 1,
        skipped: 0,
        errors: [],
      ),
    );
  }

  @override
  Stream<DbcSyncProgress> import({
    required String directory,
    required MysqlConfig mysqlConfig,
  }) {
    lastImportConfig = mysqlConfig;
    return Stream.value(
      const DbcSyncResult(
        operation: DbcSyncOperation.import,
        completed: 1,
        skipped: 0,
        errors: [],
      ),
    );
  }
}

final class _FakeRegistry implements DbcExportRegistry {
  @override
  bool contains(String tableName) => true;

  @override
  Future<DbcExportCountResult> countRows(String tableName) async =>
      const DbcExportCountResult.success(1);

  @override
  Future<List<Map<String, dynamic>>> loadRows(String tableName) async => const [
    {'ID': 1},
  ];
}

final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil(this.data);

  @override
  String get configPath => 'memory:config.yaml';

  @override
  Future<Map<String, dynamic>> load() async => Map<String, dynamic>.of(data);

  @override
  Future<void> update(Map<String, dynamic> values) async {
    data.addAll(values);
  }
}
