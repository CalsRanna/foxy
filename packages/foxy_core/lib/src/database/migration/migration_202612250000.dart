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

    // Remove duplicate router_menu rows left behind by interrupted legacy seed
    // runs, keeping the earliest row (lowest id) for each menu.
    final rows = await laconic
        .table('foxy.features')
        .select(['id', 'router_menu'])
        .orderBy('id')
        .get();
    final seenMenus = <String>{};
    final duplicateIds = <Object>[];
    for (final row in rows) {
      final map = row.toMap();
      final menu = map['router_menu'] as String?;
      final id = map['id'];
      if (menu == null || id == null) continue;
      if (!seenMenus.add(menu)) {
        duplicateIds.add(id);
      }
    }
    if (duplicateIds.isNotEmpty) {
      await laconic.table('foxy.features').whereIn('id', duplicateIds).delete();
    }

    await laconic.statement(
      'alter table foxy.features add unique key features_router_menu_unique (router_menu)',
    );
  }
}
