import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611230000 implements Migration {
  @override
  String get name => 'migration_202611230000';

  @override
  Future<void> migrate(Laconic laconic) async {
    final columnCount = await laconic
        .table('information_schema.columns')
        .where('table_schema', Database.foxySchema)
        .where('table_name', 'activity_log')
        .where('column_name', 'details')
        .count();
    if (columnCount != 0) return;
    await laconic.statement(
      'alter table foxy.activity_log add column details longtext null',
    );
  }
}
