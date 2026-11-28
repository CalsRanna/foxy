import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/game_object/game_object_loot_template_view.dart';
import 'package:foxy/page/game_object/game_object_quest_item_view.dart';
import 'package:foxy/page/game_object/game_object_template_addon_view.dart';
import 'package:foxy/page/game_object/game_object_template_view.dart';
import 'package:foxy/view_model/game_object_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameObjectTemplateDetailPage extends StatefulWidget {
  final int? gameObjectTemplateKey;

  const GameObjectTemplateDetailPage({super.key, this.gameObjectTemplateKey});

  @override
  State<GameObjectTemplateDetailPage> createState() =>
      _GameObjectTemplateDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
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
        final entry = key;
        const tabs = [Text('游戏对象模板'), Text('模板补充'), Text('任务物品'), Text('物品掉落')];
        return FoxyDetailPageLayout(
          title: '游戏对象详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.name,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              GameObjectTemplateView(viewModel: viewModel),
              GameObjectTemplateAddonView(
                key: ValueKey('addon-$entry'),
                gameObjectId: entry ?? 0,
              ),
              _scrollable(
                GameObjectQuestItemView(
                  key: ValueKey('quest-item-$entry'),
                  gameObjectId: entry ?? 0,
                ),
              ),
              _scrollable(
                GameObjectLootTemplateView(
                  key: ValueKey('loot-$entry'),
                  linkKey: entry ?? 0,
                ),
              ),
            ],
            disabledIndexes: GameObjectTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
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

  Widget _scrollable(Widget child) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: child,
    );
  }
}
