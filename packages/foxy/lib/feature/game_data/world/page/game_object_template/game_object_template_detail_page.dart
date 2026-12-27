import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/entity_quest_relation_view.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/entity_smart_script_view.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_list_page.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_loot_template_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_quest_item_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_addon_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_view.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameObjectTemplateDetailPage extends StatefulWidget {
  final int? gameObjectTemplateKey;

  const GameObjectTemplateDetailPage({super.key, this.gameObjectTemplateKey});

  @override
  State<GameObjectTemplateDetailPage> createState() =>
      _GameObjectTemplateDetailPageState();

  static Set<int> disabledTabIndexes(
    int? entry,
    int tabCount, {
    GameObjectTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0) {
      return {for (var index = 1; index < tabCount; index++) index};
    }
    return {if (lootTemplateId(template) <= 0) 3};
  }

  static Map<int, String> disabledTabTooltips(
    int? entry, {
    GameObjectTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0 || lootTemplateId(template) > 0) {
      return const {};
    }
    final isLootType = template?.type == 3 || template?.type == 25;
    return {3: isLootType ? '请先在「基本信息」中配置掉落模板（Data1）' : '仅宝箱和鱼点类型支持对象掉落'};
  }

  /// Resolves `gameobject_loot_template.Entry` from [template].
  ///
  /// Only Chest (`type == 3`) and FishingHole (`type == 25`) objects reference
  /// a loot template, stored in `Data1`.
  static int lootTemplateId(GameObjectTemplateEntity? template) {
    if (template == null) return 0;
    if (template.type != 3 && template.type != 25) return 0;
    return template.data1 > 0 ? template.data1 : 0;
  }
}

class _GameObjectTemplateDetailPageState
    extends State<GameObjectTemplateDetailPage> {
  final viewModel = GetIt.instance.get<GameObjectTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final template = viewModel.entity.value;
        final entry = key;
        final lootId = GameObjectTemplateDetailPage.lootTemplateId(template);
        const tabs = [
          Text('基本信息'),
          Text('附加属性'),
          Text('任务物品'),
          Text('对象掉落'),
          Text('SmartAI 脚本'),
          Text('关联任务'),
          Text('刷新实例'),
        ];
        return FoxyDetailPageLayout(
          title: RouterMenu.gameObjectTemplate.detailLabel,
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: template?.name,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              GameObjectTemplateView(viewModel: viewModel),
              GameObjectTemplateAddonView(gameObjectId: entry ?? 0),
              GameObjectQuestItemView(gameObjectId: entry ?? 0),
              GameObjectLootTemplateView(linkKey: lootId),
              EntitySmartScriptView(entryOrGuid: entry ?? 0, sourceType: 1),
              EntityQuestRelationView(entityId: entry ?? 0, isGameObject: true),
              GameObjectListView(
                key: ValueKey('spawns-$entry'),
                templateId: entry ?? 0,
              ),
            ],
            disabledIndexes: GameObjectTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
              template: template,
            ),
            disabledTooltip: '请先保存基本信息',
            disabledTooltips: GameObjectTemplateDetailPage.disabledTabTooltips(
              key,
              template: template,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.gameObjectTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
