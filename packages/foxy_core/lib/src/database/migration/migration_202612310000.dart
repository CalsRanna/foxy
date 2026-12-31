import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

/// Drops the legacy module name and description columns from foxy.features.
///
/// Module titles and descriptions now come from the localized RouterMenu
/// metadata. The stored columns only held historical Chinese seed defaults
/// that leaked into interfaces in other languages.
class Migration202612310000 implements Migration {
  @override
  String get name => 'migration_202612310000';

  @override
  Future<void> migrate(Laconic laconic) async {
    for (final column in const ['name', 'description']) {
      final exists = await laconic
          .table('information_schema.columns')
          .where('table_schema', Database.foxySchema)
          .where('table_name', 'features')
          .where('column_name', column)
          .count();
      if (exists == 0) continue;
      await laconic.statement('alter table foxy.features drop column $column');
    }
  }
}
