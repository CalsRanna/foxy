import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/creature_quest_ender_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/creature_quest_starter_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/game_object_quest_ender_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/game_object_quest_starter_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_details_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_offer_reward_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_request_items_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_template_addon_view.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_template_view.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
        final tabs = [
          Text(context.t.common.basicInfo),
          Text(context.t.tabs.addon),
          Text(context.t.tabs.offerEmotes),
          Text(context.t.tabs.completionDialogue),
          Text(context.t.tabs.rewardDialogue),
          Text(context.t.tabs.fetchingNpc),
          Text(context.t.tabs.deliveryNpc),
          Text(context.t.tabs.startingObjects),
          Text(context.t.tabs.endingObjects),
        ];
        return FoxyDetailPageLayout(
          title: RouterMenu.questTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.logTitle,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              QuestTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              QuestTemplateAddonView(questId: questId),
              QuestDetailsView(questId: questId),
              QuestRequestItemsView(questId: questId),
              QuestOfferRewardView(questId: questId),
              CreatureQuestStarterView(questId: questId),
              CreatureQuestEnderView(questId: questId),
              GameObjectQuestStarterView(questId: questId),
              GameObjectQuestEnderView(questId: questId),
            ],
            disabledIndexes: QuestTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
            disabledTooltip: context.t.common.saveFirst,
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
