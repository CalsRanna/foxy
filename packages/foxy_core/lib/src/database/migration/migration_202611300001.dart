import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300001 implements Migration {
  @override
  String get name => 'migration_202611300001';

  @override
  Future<void> migrate(Laconic laconic) async {
    await MigrationRunner.insertFeaturesIfMissing(laconic, [
      {
        'name': '随机属性',
        'description':
            '管理 ItemRandomProperties.dbc 随机属性名称（16 语种）与附魔槽位，供随机附魔池引用。',
        'icon': 'shuffle',
        'router_menu': 'itemRandomProperties',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 36,
      },
      {
        'name': '随机后缀',
        'description':
            '管理 ItemRandomSuffix.dbc 随机后缀名称（16 语种）、附魔与权重比例，供随机附魔池引用。',
        'icon': 'tag',
        'router_menu': 'itemRandomSuffix',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 37,
      },
      {
        'name': '物品外观',
        'description': '管理 ItemDisplayInfo.dbc 物品图标、模型、几何组、特效与护甲贴图，支持实时图标预览。',
        'icon': 'shirt',
        'router_menu': 'itemDisplayInfo',
        'category': 'dbc',
        'is_pinned': 0,
        'is_favorite': 0,
        'sort_order': 38,
      },
    ]);
  }
}
