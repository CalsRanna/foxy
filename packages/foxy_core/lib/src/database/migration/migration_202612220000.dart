import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612220000 implements Migration {
  @override
  String get name => 'migration_202612220000';

  @override
  Future<void> migrate(Laconic laconic) async {
    await laconic
        .table('foxy.features')
        .where('router_menu', 'creatureTemplate')
        .where('name', '生物')
        .update({'name': '生物模板'});
    await laconic
        .table('foxy.features')
        .where('router_menu', 'gameObjectTemplate')
        .where('name', '游戏对象')
        .update({'name': '游戏对象模板'});
  }
}
