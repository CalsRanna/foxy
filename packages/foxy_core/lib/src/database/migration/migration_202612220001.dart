import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612220001 implements Migration {
  @override
  String get name => 'migration_202612220001';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '生物实例',
        'description': '按 GUID、模板、地图或区域查找生物刷新点，编辑坐标、刷新时间与附加属性。',
        'icon': 'crosshair',
        'router_menu': 'creature',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 55,
      },
    ]);
  }
}
