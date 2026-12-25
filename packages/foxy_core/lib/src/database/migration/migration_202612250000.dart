import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612250000 implements Migration {
  @override
  String get name => 'migration_202612250000';

  @override
  Future<void> migrate(Laconic laconic) async {
    final exists = await laconic
        .table('information_schema.statistics')
        .where('table_schema', Database.foxySchema)
        .where('table_name', 'features')
        .where('index_name', 'features_router_menu_unique')
        .count();
    if (exists != 0) return;
    await laconic.statement(
      'alter table foxy.features add unique key features_router_menu_unique (router_menu)',
    );
  }
}
