import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611290000 implements Migration {
  @override
  String get name => 'migration_202611290000';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '训练师',
        'description': '管理独立的训练师模板与本地化问候语，维护训练师教授的技能列表，供生物通过默认训练师关联复用。',
        'icon': 'graduationCap',
        'router_menu': 'trainer',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 28,
      },
      {
        'name': '法术组',
        'description': '管理法术分组叠加规则与法术组成员（支持嵌套子分组），用于配置光环互斥与叠加策略。',
        'icon': 'boxes',
        'router_menu': 'spellGroup',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 29,
      },
      {
        'name': '分解掉落',
        'description':
            '管理共享的装备分解掉落模板（disenchant_loot_template），供多件物品通过 DisenchantID 复用。',
        'icon': 'flame',
        'router_menu': 'disenchantLootTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 30,
      },
      {
        'name': '随机附魔',
        'description': '管理共享的物品随机附魔权重池（item_enchantment_template），供物品通过 RandomProperty 或 RandomSuffix 复用。',
        'icon': 'wandSparkles',
        'router_menu': 'itemEnchantmentTemplate',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 31,
      },
      {
        'name': 'NPC 文本',
        'description': '管理可被多个对话菜单共享复用的 NPC 文本（npc_text）及其多语言本地化内容与表情配置。',
        'icon': 'messageSquareText',
        'router_menu': 'npcText',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 32,
      },
      {
        'name': '表情文本',
        'description': '管理 EmotesTextData.dbc 表情文本字典与 16 语种本地化文本，供表情文本模板引用。',
        'icon': 'messageSquareQuote',
        'router_menu': 'emoteTextData',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 33,
      },
    ]);
  }
}
