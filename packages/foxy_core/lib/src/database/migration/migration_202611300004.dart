import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300004 implements Migration {
  @override
  String get name => 'migration_202611300004';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '节日',
        'description': '管理 Holidays.dbc 客户端日历节日配置，维护阶段时长、触发日期编码与日历纹理。',
        'icon': 'calendar',
        'router_menu': 'holiday',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 47,
      },
      {
        'name': '世界事件',
        'description': '管理 game_event 及其生物、物体、任务、节日商人、刷新池、季节任务与前置事件等核心子表。',
        'icon': 'calendarClock',
        'router_menu': 'gameEvent',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 48,
      },
    ]);
  }
}
