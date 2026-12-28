import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612220002 implements Migration {
  @override
  String get name => 'migration_202612220002';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '游戏对象实例',
        'description': '按游戏对象模板 ID 查找刷新点，编辑坐标、旋转、刷新时间与附加属性。',
        'icon': 'mapPinned',
        'router_menu': 'gameObject',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 56,
      },
    ]);
  }
}
