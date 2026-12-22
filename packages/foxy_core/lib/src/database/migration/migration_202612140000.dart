import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612140000 implements Migration {
  @override
  String get name => 'migration_202612140000';

  @override
  Future<void> migrate(Laconic laconic) async {
    final exists = await laconic
        .table('information_schema.columns')
        .where('table_schema', Database.foxySchema)
        .where('table_name', 'activity_log')
        .where('column_name', 'world_database')
        .count();
    if (exists != 0) return;
    // Historical logs cannot safely be attributed to the upgrading world.
    await laconic.statement(
      'alter table foxy.activity_log add column world_database '
      'varchar(64) collate utf8mb4_bin null',
    );
  }
}
