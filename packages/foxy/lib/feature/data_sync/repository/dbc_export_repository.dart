import 'package:foxy_core/foxy_core.dart';

class DbcExportRepository with RepositoryMixin {
  Future<int> countRows(String tableName) async {
    final definition = DbcDefinitions.byTable[tableName];
    if (definition == null) {
      throw StateError('unregistered DBC export table: $tableName');
    }
    return laconic.table(definition.qualifiedTableName).count();
  }
}
