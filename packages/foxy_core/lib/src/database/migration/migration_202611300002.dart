import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300002 implements Migration {
  @override
  String get name => 'migration_202611300002';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '全局禁用',
        'description':
            '管理 disables 全局禁用配置，按类型屏蔽特定法术、任务、地图、战场、成就条件、VMAP 或 MMAP。',
        'icon': 'ban',
        'router_menu': 'disable',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 39,
      },
      {
        'name': '传送点',
        'description': '管理 game_tele 传送点坐标与朝向，供 GM .tele 指令快速传送。',
        'icon': 'compass',
        'router_menu': 'gameTele',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 40,
      },
      {
        'name': '钓鱼掉落',
        'description': '管理按区域配置的钓鱼掉落模板（fishing_loot_template），关联区域与物品掉落概率。',
        'icon': 'fish',
        'router_menu': 'fishingLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 41,
      },
      {
        'name': '邮件掉落',
        'description': '管理任务与成就奖励邮件的附件掉落模板（mail_loot_template），关联邮件模板与掉落物品。',
        'icon': 'mail',
        'router_menu': 'mailLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 42,
      },
    ]);
  }
}
