import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/page/quest_faction_reward/quest_faction_reward_view.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class QuestFactionRewardDetailPage extends StatefulWidget {
  final int? questFactionRewardKey;

  const QuestFactionRewardDetailPage({super.key, this.questFactionRewardKey});

  @override
  State<QuestFactionRewardDetailPage> createState() =>
      _QuestFactionRewardDetailPageState();
}

class _QuestFactionRewardDetailPageState
    extends State<QuestFactionRewardDetailPage> {
  final viewModel = GetIt.instance.get<QuestFactionRewardDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.questFactionReward.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [QuestFactionRewardView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.questFactionRewardKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
