import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy/feature/data_sync/use_case/dbc_export_shared.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';

void main() {
  test(
    'Counts tables in bounded batches and returns them in file name order',
    () async {
      final repository = _CountingRepository();

      final tables = await DbcExportShared.loadDbcExportTables(repository);

      final expectedNames = DbcDefinitions.all.map((d) => d.fileName).toList()
        ..sort();
      expect(tables.map((table) => table.definition.fileName), expectedNames);
      expect(repository.calls, DbcDefinitions.all.length);
      expect(repository.maxActive, DbcExportShared.countBatchSize);
      expect(repository.maxActive, greaterThan(1));
    },
  );

  test(
    'A failed count disables only that table and returns the remaining tables',
    () async {
      final failing = DbcDefinitions.all[3];
      final repository = _CountingRepository(
        failingTables: {failing.tableName},
      );

      final tables = await DbcExportShared.loadDbcExportTables(repository);

      final failed = tables.firstWhere((table) => table.definition == failing);
      expect(failed.countError, isNotNull);
      expect(failed.recordCount, isNull);
      expect(
        tables.where((table) => table.countError == null),
        hasLength(DbcDefinitions.all.length - 1),
      );
    },
  );

  test('The MPQ use case uses the shared export entry point', () async {
    final repository = _CountingRepository();
    final useCase = MpqExportUseCase(
      repository: repository,
      dbcSyncUtil: DbcSyncUtil(),
    );

    final tables = await useCase.loadTables();

    expect(tables, hasLength(DbcDefinitions.all.length));
    expect(repository.calls, DbcDefinitions.all.length);
  });
}

/// Counts `countRows` calls and tracks the peak in-flight count, so a
/// regression to sequential counting (peak 1) is caught.
final class _CountingRepository extends DbcExportRepository {
  final Set<String> failingTables;

  int calls = 0;
  int _active = 0;
  int maxActive = 0;
  _CountingRepository({this.failingTables = const {}});

  @override
  Future<int> countRows(String tableName) async {
    calls++;
    _active++;
    if (_active > maxActive) maxActive = _active;
    await Future<void>.delayed(const Duration(milliseconds: 1));
    _active--;
    if (failingTables.contains(tableName)) {
      throw StateError('count failed');
    }
    return 1;
  }
}
