import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/achievement/achievement_criteria_view.dart';
import 'package:foxy/feature/game_data/world/page/achievement/achievement_reward_view.dart';
import 'package:foxy/feature/game_data/world/page/achievement/achievement_view.dart';
import 'package:foxy/feature/game_data/world/view_model/achievement_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class AchievementDetailPage extends StatefulWidget {
  final int? achievementKey;

  const AchievementDetailPage({super.key, this.achievementKey});

  @override
  State<AchievementDetailPage> createState() => _AchievementDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _AchievementDetailPageState extends State<AchievementDetailPage> {
  final viewModel = GetIt.instance.get<AchievementDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.criteria),
      Text(context.t.tabs.rewards),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final achievementId = key ?? 0;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.titleLangZhCN.isNotEmpty
                  ? entity.titleLangZhCN
                  : entity.titleLangEnUS);
        return FoxyDetailPageLayout(
          title: RouterMenu.achievement.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              AchievementView(key: ValueKey('main-$key'), viewModel: viewModel),
              AchievementCriteriaView(achievementId: achievementId),
              AchievementRewardView(achievementId: achievementId),
            ],
            disabledIndexes: AchievementDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.achievementKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
