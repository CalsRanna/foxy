import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/worker/dbc_export_worker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';
import 'package:path/path.dart' as p;
import 'package:warcrafty/warcrafty.dart';

import '../../../contract/database_editing/recording_driver.dart';

void main() {
  late Directory tempDir;
  late Directory outDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_export_worker_');
    outDir = Directory(p.join(tempDir.path, 'out'))..createSync();
  });

  tearDown(() {
    tempDir.deleteSync(recursive: true);
  });

  final duration = DbcDefinitions.byTable['dbc_spell_duration']!;
  final icon = DbcDefinitions.byTable['dbc_spell_icon']!;

  List<Map<String, dynamic>> durationRows() => [
    {'ID': 1, 'Duration': 1, 'DurationPerLevel': 0, 'MaxDuration': 1},
    {'ID': 2, 'Duration': 2, 'DurationPerLevel': 1, 'MaxDuration': 2},
  ];

  for (final scenario in [
    (column: true, order: 0, empty: false, warn: false),
    (column: true, order: null, empty: false, warn: true),
    (column: false, order: null, empty: false, warn: true),
    (column: true, order: null, empty: true, warn: false),
    (column: false, order: null, empty: true, warn: true),
  ]) {
    test('Load and check row order in two queries $scenario', () async {
      final driver = _ExportDriver(
        hasColumn: scenario.column,
        rows: [
          if (!scenario.empty)
            for (final row in durationRows())
              {...row, if (scenario.column) DbcRowOrder.column: scenario.order},
        ],
      );
      final reader = DbcExportWorker(Laconic(driver));
      final rows = await reader.loadRows(duration.tableName);
      expect(rows, scenario.empty ? isEmpty : equals(durationRows()));
      expect(
        reader.missingRowOrder,
        scenario.warn ? [duration.fileName] : isEmpty,
      );
      expect(driver.queries, [
        contains('information_schema.columns'),
        DbcExportWorker.selectSql(
          duration.tableName,
          hasRowOrder: scenario.column,
        ),
      ]);
    });
  }

  test('Cancel skips data and row order checks for remaining tables', () async {
    final driver = _ExportDriver(hasColumn: false, rows: durationRows());
    final reader = DbcExportWorker(Laconic(driver));
    var cancelled = false;
    final summary = await DbcExportWorker.writeFiles(
      definitions: [duration, icon],
      loadRows: reader.loadRows,
      outputDirectory: outDir.path,
      isCancelled: () => cancelled,
      onProgress: (_, _, _, _, _) {
        cancelled = true;
      },
    );
    expect(summary.completed, 1);
    expect(driver.queries, hasLength(2));
    expect(reader.missingRowOrder, [duration.fileName]);
  });

  test('Export SQL uses original row order and places newly added rows with null positions last', () {
    expect(
      DbcExportWorker.selectSql('dbc_talent', hasRowOrder: true),
      'select * from foxy.dbc_talent order by (__dbc_order is null) asc, '
      '__dbc_order asc, `ID` asc',
    );
  });

  test('Export SQL leaves older tables without row positions unsorted', () {
    expect(
      DbcExportWorker.selectSql('dbc_talent', hasRowOrder: false),
      'select * from foxy.dbc_talent',
    );
  });

  test(
    'DbcExportWorker.writeFiles writes files that can be read back',
    () async {
      final summary = await DbcExportWorker.writeFiles(
        definitions: [duration],
        loadRows: (_) async => durationRows(),
        outputDirectory: outDir.path,
        isCancelled: () => false,
      );

      expect(summary.completed, 1);
      expect(summary.skipped, 0);
      expect(summary.errors, isEmpty);

      final path = p.join(outDir.path, duration.fileName);
      final loader = DbcLoader(path, duration.schema.format);
      expect(loader.recordCount, 2);
    },
  );

  test(
    'DbcExportWorker.writeFiles skips empty tables without creating files',
    () async {
      final summary = await DbcExportWorker.writeFiles(
        definitions: [duration],
        loadRows: (_) async => [],
        outputDirectory: outDir.path,
        isCancelled: () => false,
      );

      expect(summary.completed, 0);
      expect(summary.skipped, 1);
      expect(
        await File(p.join(outDir.path, duration.fileName)).exists(),
        isFalse,
      );
    },
  );

  test('DbcExportWorker.writeFiles records individual table failures and continues with other tables', () async {
    final summary = await DbcExportWorker.writeFiles(
      definitions: [icon, duration],
      loadRows: (table) async {
        if (table == duration.tableName) return durationRows();
        // Missing TextureFilename → DbcFileWriter rejects the row.
        return [
          {'ID': 1},
        ];
      },
      outputDirectory: outDir.path,
      isCancelled: () => false,
    );

    expect(summary.completed, 1);
    expect(summary.skipped, 0);
    final error = summary.errors.single;
    expect(error['tableName'], icon.tableName);
    expect(error['fileName'], icon.fileName);
    expect(error['stage'], 'writing');
    expect(await File(p.join(outDir.path, duration.fileName)).exists(), isTrue);
    expect(await File(p.join(outDir.path, icon.fileName)).exists(), isFalse);
  });

  test(
    'DbcExportWorker.writeFiles checks cancellation between tables',
    () async {
      var cancelled = false;
      final loadedTables = <String>[];
      final summary = await DbcExportWorker.writeFiles(
        definitions: [duration, icon],
        loadRows: (table) async {
          loadedTables.add(table);
          return durationRows();
        },
        outputDirectory: outDir.path,
        isCancelled: () => cancelled,
        onProgress: (fileName, completed, total, _, _) {
          expect(fileName, duration.fileName);
          expect(completed, 1);
          expect(total, 2);
          cancelled = true;
        },
      );

      expect(cancelled, isTrue);
      expect(loadedTables, [duration.tableName]);
      expect(summary.completed, 1);
      expect(summary.skipped, 0);
      expect(summary.errors, isEmpty);
      expect(
        await File(p.join(outDir.path, duration.fileName)).exists(),
        isTrue,
      );
      expect(await File(p.join(outDir.path, icon.fileName)).exists(), isFalse);
    },
  );

  test(
    'DbcExportWorker.writeFiles throws when the output directory is missing',
    () async {
      await expectLater(
        DbcExportWorker.writeFiles(
          definitions: [duration],
          loadRows: (_) async => durationRows(),
          outputDirectory: p.join(outDir.path, 'missing'),
          isCancelled: () => false,
        ),
        throwsA(isA<FileSystemException>()),
      );
    },
  );
}

final class _ExportDriver extends RecordingDriver {
  final bool hasColumn;
  final List<Map<String, dynamic>> rows;
  final queries = <String>[];

  _ExportDriver({required this.hasColumn, required this.rows});

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    queries.add(sql);
    if (sql.contains('information_schema.columns')) {
      return [
        if (hasColumn)
          LaconicResult.fromMap({'column_name': DbcRowOrder.column}),
      ];
    }
    return rows.map(LaconicResult.fromMap).toList();
  }
}
