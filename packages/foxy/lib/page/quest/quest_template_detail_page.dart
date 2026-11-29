import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/quest/creature_quest_ender_view.dart';
import 'package:foxy/page/quest/creature_quest_starter_view.dart';
import 'package:foxy/page/quest/game_object_quest_ender_view.dart';
import 'package:foxy/page/quest/game_object_quest_starter_view.dart';
import 'package:foxy/page/quest/quest_details_view.dart';
import 'package:foxy/page/quest/quest_offer_reward_view.dart';
import 'package:foxy/page/quest/quest_request_items_view.dart';
import 'package:foxy/page/quest/quest_template_addon_view.dart';
import 'package:foxy/page/quest/quest_template_view.dart';
import 'package:foxy/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class QuestTemplateDetailPage extends StatefulWidget {
  final int? questTemplateKey;

  const QuestTemplateDetailPage({super.key, this.questTemplateKey});

  @override
  State<QuestTemplateDetailPage> createState() =>
      _QuestTemplateDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _QuestTemplateDetailPageState extends State<QuestTemplateDetailPage> {
  final viewModel = GetIt.instance.get<QuestTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final questId = key ?? 0;
        const tabs = [
          Text('任务模板'),
          Text('模板补充'),
          Text('接取表情'),
          Text('提交物品'),
          Text('发放奖励'),
          Text('开始生物'),
          Text('结束生物'),
          Text('开始物体'),
          Text('结束物体'),
        ];
        return FoxyDetailPageLayout(
          title: '任务详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.logTitle,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              QuestTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              QuestTemplateAddonView(
                key: ValueKey('addon-$questId'),
                questId: questId,
              ),
              QuestDetailsView(
                key: ValueKey('details-$questId'),
                questId: questId,
              ),
              QuestRequestItemsView(
                key: ValueKey('request-$questId'),
                questId: questId,
              ),
              QuestOfferRewardView(
                key: ValueKey('reward-$questId'),
                questId: questId,
              ),
              _scrollable(
                CreatureQuestStarterView(
                  key: ValueKey('creature-start-$questId'),
                  questId: questId,
                ),
              ),
              _scrollable(
                CreatureQuestEnderView(
                  key: ValueKey('creature-end-$questId'),
                  questId: questId,
                ),
              ),
              _scrollable(
                GameObjectQuestStarterView(
                  key: ValueKey('gameobject-start-$questId'),
                  questId: questId,
                ),
              ),
              _scrollable(
                GameObjectQuestEnderView(
                  key: ValueKey('gameobject-end-$questId'),
                  questId: questId,
                ),
              ),
            ],
            disabledIndexes: QuestTemplateDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.questTemplateKey);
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
