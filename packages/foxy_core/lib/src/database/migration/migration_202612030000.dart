import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612030000 implements Migration {
  @override
  String get name => 'migration_202612030000';

  @override
  Future<void> migrate(Laconic laconic) async {
    // EmotesTextData.dbc is 100% owned by EmotesText.dbc slots and is now
    // edited directly inside the emoteText detail page.
    await laconic
        .table('foxy.features')
        .where('router_menu', 'emoteTextData')
        .delete();

    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': 'NPC 商人',
        'description': '按生物、物品或扩展价格全局检索与维护 npc_vendor 售卖列表，并可直达所属生物。',
        'icon': 'store',
        'router_menu': 'npcVendor',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 49,
      },
      {
        'name': '对话选项',
        'description': '全局检索与编辑 gossip_menu_option 菜单选项，同时覆盖无主行的孤立菜单。',
        'icon': 'messageSquarePlus',
        'router_menu': 'gossipMenuOption',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 50,
      },
      {
        'name': '击杀掉落',
        'description': '按模板 ID 或物品反查并维护 creature_loot_template，便于管理多生物共享掉落模板。',
        'icon': 'skull',
        'router_menu': 'creatureLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 51,
      },
      {
        'name': '偷窃掉落',
        'description':
            '按模板 ID 或物品反查并维护 pickpocketing_loot_template，便于管理多生物共享偷窃模板。',
        'icon': 'handCoins',
        'router_menu': 'pickpocketingLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 52,
      },
      {
        'name': '剥皮掉落',
        'description': '按模板 ID 或物品反查并维护 skinning_loot_template，便于管理多生物共享剥皮模板。',
        'icon': 'scissors',
        'router_menu': 'skinningLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 53,
      },
      {
        'name': '物体掉落',
        'description':
            '按模板 ID 或物品反查并维护 gameobject_loot_template，便于管理多游戏对象共享掉落模板。',
        'icon': 'packageOpen',
        'router_menu': 'gameObjectLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 54,
      },
    ]);
  }
}
