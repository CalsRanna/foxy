import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';

final class FakeDbcExportRepository extends DbcExportRepository {
  final int defaultCount;
  final Map<String, int> counts;

  FakeDbcExportRepository({this.defaultCount = 1, this.counts = const {}});

  @override
  Future<int> countRows(String tableName) async =>
      counts[tableName] ?? defaultCount;
}
