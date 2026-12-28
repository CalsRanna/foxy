import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300003 implements Migration {
  @override
  String get name => 'migration_202611300003';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '阵营',
        'description': '管理 Faction.dbc 阵营声望体系，配置种族/职业初始声望、声望标志与父阵营联动。',
        'icon': 'flag',
        'router_menu': 'dbcFaction',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 43,
      },
      {
        'name': '阵营模板',
        'description':
            '管理 FactionTemplate.dbc 阵营敌友关系，配置阵营分组掩码、PvP 标志与显式友好/敌对阵营。',
        'icon': 'shield',
        'router_menu': 'dbcFactionTemplate',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 44,
      },
      {
        'name': '路径点',
        'description': '管理 waypoint_data 生物巡逻路线节点，配置三维坐标、朝向、移动方式、停留时间与触发动作。',
        'icon': 'route',
        'router_menu': 'waypointData',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 45,
      },
      {
        'name': '刷新池',
        'description': '管理 pool_template 及其生物、物体、子池与任务成员，控制稀有怪、矿草与日常任务轮换上限。',
        'icon': 'network',
        'router_menu': 'poolTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 46,
      },
    ]);
  }
}
