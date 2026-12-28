import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300000 implements Migration {
  @override
  String get name => 'migration_202611300000';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '广播文本',
        'description':
            '管理共享的广播文本（broadcast_text）及其多语言男女文本与表情动作，供对话、NPC 文本与生物台词引用。',
        'icon': 'megaphone',
        'router_menu': 'broadcastText',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 34,
      },
      {
        'name': '生物台词',
        'description':
            '管理生物说话、喊叫与首领表情台词（creature_text）及其本地化内容，与 SmartAI 和生物详情页联动。',
        'icon': 'messagesSquare',
        'router_menu': 'creatureText',
        'category': 'database',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 35,
      },
    ]);
  }
}
