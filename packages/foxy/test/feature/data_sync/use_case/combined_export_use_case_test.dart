import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/worker/dbc_export_worker.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/data_sync/worker/mpq_export_worker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:path/path.dart' as p;

import '../support/fake_dbc_export_repository.dart';

/// End-to-end tests of the combined DBC+MPQ export: a real [DbcSyncUtil]
/// with scripted workers so the temp-dir handoff (DBC phase → copy phase →
/// pack phase) and the final cleanup are exercised without a database.
void main() {
  late Directory tempDir;
  late Directory dbcDir;
  late Directory mpqDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_combined_');
    dbcDir = Directory(p.join(tempDir.path, 'dbc'))..createSync();
    mpqDir = Directory(p.join(tempDir.path, 'mpq'))..createSync();
  });

  tearDown(() {
    tempDir.deleteSync(recursive: true);
  });

  /// Scripted DBC export worker: writes a real .dbc file into its output
  /// directory (the temp dir), so the copy phase has something to copy and
  /// the pack phase has something to pack.
  Future<void> dbcWorker(DbcExportWorkerArgs args) async {
    final cancelPort = ReceivePort();
    final sub = cancelPort.listen((_) {});
    args.sendPort.send(('control', cancelPort.sendPort));
    args.sendPort.send(('status', 'scanning', 'ok', null));
    await DbcFileWriter().write(
      schema: DbcDefinitions.byTable['dbc_spell_duration']!.schema,
      rows: const [
        {'ID': 1, 'Duration': 1, 'DurationPerLevel': 0, 'MaxDuration': 1},
      ],
      outputDirectory: args.outputDirectory,
    );
    args.sendPort.send(('warning', <String>['SpellDuration.dbc']));
    args.sendPort.send(('count', 'SpellDuration.dbc', 1, 1, 1, 1));
    final errors = <Map<String, String?>>[
      if (args.tableNames.contains('dbc_spell_icon'))
        {
          'tableName': 'dbc_spell_icon',
          'fileName': 'SpellIcon.dbc',
          'stage': 'writing',
          'message': 'read failed',
        },
    ];
    args.sendPort.send(('result', 1, 0, errors, false));
    await sub.cancel();
    cancelPort.close();
  }

  /// Scripted pack worker: packs with the real [MpqFilePacker.packDbcFiles] so the
  /// produced archive is verifiable. Throws when the DBC file written by the
  /// DBC phase is missing — a failure here surfaces as a worker error, i.e.
  /// the reuse of the temp dir is asserted through the result.
  Future<void> packWorker(MpqPackWorkerArgs args) async {
    final cancelPort = ReceivePort();
    final sub = cancelPort.listen((_) {});
    args.sendPort.send(('control', cancelPort.sendPort));
    if (!await File(p.join(args.directory, 'SpellDuration.dbc')).exists()) {
      throw StateError('pack input directory missing SpellDuration.dbc');
    }
    final packed = await MpqFilePacker.packDbcFiles(
      directory: args.directory,
      mpqFilePath: args.mpqFilePath,
      isCancelled: () => false,
      onStatus: (stage, message) =>
          args.sendPort.send(('status', stage, message, null)),
      onProgress: (fileName, completedFiles, totalFiles, processed, total) =>
          args.sendPort.send((
            'count',
            fileName,
            completedFiles,
            totalFiles,
            processed,
            total,
          )),
    );
    args.sendPort.send(('result', packed, 0, <Map<String, String?>>[], false));
    await sub.cancel();
    cancelPort.close();
  }

  /// The combined use case with the scripted workers wired in.
  CombinedExportUseCase buildUseCase() {
    final util = DbcSyncUtil(
      exportWorkerEntry: dbcWorker,
      mpqPackWorkerEntry: packWorker,
    );
    return CombinedExportUseCase(
      repository: FakeDbcExportRepository(),
      dbcSyncUtil: util,
      mysqlConfigProvider: () => _testMysqlConfig,
    );
  }

  test('Combined export reuses a temporary directory, copies DBC files, packages an MPQ, and cleans up', () async {
    final useCase = buildUseCase();
    final mpqPath = p.join(mpqDir.path, 'patch-zhCN-5.MPQ');

    final result = await useCase.execute(
      CombinedExportInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        dbcOutputDirectory: dbcDir.path,
        mpqFilePath: mpqPath,
      ),
    );

    expect(result.success, isTrue, reason: '${result.errors}');
    expect(result.completed, 1, reason: 'pack 必须打包到 DBC 阶段写出的文件（复用临时目录，不重新读库）');
    expect(
      await File(p.join(dbcDir.path, 'SpellDuration.dbc')).exists(),
      isTrue,
      reason: 'DBC 文件必须已拷贝到目标目录',
    );
    expect(await File(mpqPath).exists(), isTrue, reason: 'MPQ 必须已生成');

    // The temporary directory is removed after export.
    final leftovers = Directory.systemTemp
        .listSync()
        .whereType<Directory>()
        .where((dir) => dir.path.contains('foxy_dbc_export_'));
    expect(leftovers, isEmpty, reason: '导出结束后临时目录必须删除');
  });

  test('A cancelled worker cannot commit its staged files', () async {
    final useCase = ExportDbcUseCase(
      repository: FakeDbcExportRepository(),
      dbcSyncUtil: DbcSyncUtil(
        exportWorkerEntry: (args) async {
          await File(p.join(args.outputDirectory, 'SpellDuration.dbc'))
              .writeAsString('staged');
          args.sendPort.send(('result', 1, 0, <Map<String, String?>>[], true));
        },
      ),
      mysqlConfigProvider: () => _testMysqlConfig,
    );
    final result = await useCase.execute(
      ExportDbcInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        outputDirectory: dbcDir.path,
      ),
    );
    expect(result.cancelled, isTrue);
    expect(result.completed, 0);
    expect(dbcDir.listSync(), isEmpty);
  });

  test('Standalone export preserves row order warnings', () async {
    final useCase = ExportDbcUseCase(
      repository: FakeDbcExportRepository(),
      dbcSyncUtil: DbcSyncUtil(exportWorkerEntry: dbcWorker),
      mysqlConfigProvider: () => _testMysqlConfig,
    );
    final result = await useCase.execute(
      ExportDbcInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        outputDirectory: dbcDir.path,
      ),
    );
    expect(result.warnings.single.fileName, 'SpellDuration.dbc');

    // A directory occupying the target path forces a committing error.
    final target = p.join(dbcDir.path, 'SpellDuration.dbc');
    await File(target).delete();
    await Directory(target).create();
    final failed = await useCase.execute(
      ExportDbcInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        outputDirectory: dbcDir.path,
      ),
    );
    expect(failed.errors.single.stage, DbcSyncStage.committing);
    expect(failed.completed, 0);
    expect(failed.warnings.single.fileName, 'SpellDuration.dbc');
  });

  test(
    'Standalone export honors cancellation before copying and permits a retry',
    () async {
      final util = DbcSyncUtil(exportWorkerEntry: dbcWorker);
      final useCase = ExportDbcUseCase(
        repository: FakeDbcExportRepository(),
        dbcSyncUtil: util,
        mysqlConfigProvider: () => _testMysqlConfig,
      );
      final target = File(p.join(dbcDir.path, 'SpellDuration.dbc'));
      await target.writeAsString('old');
      final definitions = [DbcDefinitions.byTable['dbc_spell_duration']!];
      Future<void>? pending;
      final cancelled = await useCase.execute(
        ExportDbcInput(
          definitions: definitions,
          outputDirectory: dbcDir.path,
          onProgress: (event) {
            if (event is DbcSyncStatus &&
                event.stage == DbcSyncStage.committing) {
              pending = useCase.cancel();
            }
          },
        ),
      );
      await pending;
      expect(cancelled.cancelled, isTrue);
      expect(cancelled.completed, 0);
      expect(await target.readAsString(), 'old');
      final retried = await useCase.execute(
        ExportDbcInput(definitions: definitions, outputDirectory: dbcDir.path),
      );
      expect(retried.success, isTrue);
      expect(retried.warnings.single.fileName, 'SpellDuration.dbc');
    },
  );

  test('Packing does not overwrite the skipped DBC count', () async {
    final util = DbcSyncUtil(
      exportWorkerEntry: (args) async {
        args.sendPort.send(('result', 0, 1, <Map<String, String?>>[], false));
      },
    );
    final path = p.join(mpqDir.path, 'patch.mpq');
    final result =
        await CombinedExportUseCase(
          repository: FakeDbcExportRepository(),
          dbcSyncUtil: util,
          mysqlConfigProvider: () => _testMysqlConfig,
        ).execute(
          CombinedExportInput(
            definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
            dbcOutputDirectory: dbcDir.path,
            mpqFilePath: path,
          ),
        );
    expect(result.skipped, 1);
    expect(result.completed, 0);
    expect(await File(path).exists(), isFalse);
  });

  test('Canceling DBC export skips packaging, marks the result canceled, and cleans up temporary files', () async {
    final util = DbcSyncUtil(
      exportWorkerEntry: (DbcExportWorkerArgs args) async {
        final cancelPort = ReceivePort();
        final sub = cancelPort.listen((_) {});
        args.sendPort.send(('control', cancelPort.sendPort));
        args.sendPort.send(('result', 0, 0, <Map<String, String?>>[], true));
        await sub.cancel();
        cancelPort.close();
      },
      mpqPackWorkerEntry: packWorker,
    );
    final useCase = CombinedExportUseCase(
      repository: FakeDbcExportRepository(),
      dbcSyncUtil: util,
      mysqlConfigProvider: () => _testMysqlConfig,
    );

    final result = await useCase.execute(
      CombinedExportInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        dbcOutputDirectory: dbcDir.path,
        mpqFilePath: p.join(mpqDir.path, 'patch-zhCN-5.MPQ'),
      ),
    );

    expect(result.cancelled, isTrue);
    expect(
      await File(p.join(mpqDir.path, 'patch-zhCN-5.MPQ')).exists(),
      isFalse,
      reason: 'DBC 阶段取消后不得继续打包',
    );
    final leftovers = Directory.systemTemp
        .listSync()
        .whereType<Directory>()
        .where((dir) => dir.path.contains('foxy_dbc_export_'));
    expect(leftovers, isEmpty);
  });

  for (final existing in [false, true]) {
    test(
      'Partial export copies successful DBCs without publishing an MPQ (existing $existing)',
      () async {
        final useCase = buildUseCase();
        final patch = File(p.join(mpqDir.path, 'patch-zhCN-5.MPQ'));
        if (existing) await patch.writeAsString('previous patch');
        final result = await useCase.execute(
          CombinedExportInput(
            definitions: [
              DbcDefinitions.byTable['dbc_spell_duration']!,
              DbcDefinitions.byTable['dbc_spell_icon']!,
            ],
            dbcOutputDirectory: dbcDir.path,
            mpqFilePath: patch.path,
          ),
        );

        expect(result.success, isFalse);
        expect(result.completed, 1);
        expect(result.errors.single.fileName, 'SpellIcon.dbc');
        expect(
          await File(p.join(dbcDir.path, 'SpellDuration.dbc')).exists(),
          isTrue,
        );
        if (existing) {
          expect(await patch.readAsBytes(), 'previous patch'.codeUnits);
        } else {
          expect(mpqDir.listSync(), isEmpty);
        }
      },
    );
  }

  test('A DBC copy failure leaves the existing MPQ untouched', () async {
    final patch = File(p.join(mpqDir.path, 'patch.mpq'));
    await patch.writeAsString('previous patch');
    await Directory(p.join(dbcDir.path, 'SpellDuration.dbc')).create();

    final result = await buildUseCase().execute(
      CombinedExportInput(
        definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
        dbcOutputDirectory: dbcDir.path,
        mpqFilePath: patch.path,
      ),
    );

    expect(result.errors.single.stage, DbcSyncStage.committing);
    expect(result.completed, 0);
    expect(result.warnings.single.fileName, 'SpellDuration.dbc');
    expect(await patch.readAsBytes(), 'previous patch'.codeUnits);
  });

  test('An MPQ file name must end in .mpq', () async {
    final useCase = buildUseCase();
    await expectLater(
      useCase.execute(
        CombinedExportInput(
          definitions: [DbcDefinitions.byTable['dbc_spell_duration']!],
          dbcOutputDirectory: dbcDir.path,
          mpqFilePath: p.join(mpqDir.path, 'patch.txt'),
        ),
      ),
      throwsA(isA<ValidationException>()),
    );
  });
}

const _testMysqlConfig = MysqlConfig(database: 'acore_world', password: '');
