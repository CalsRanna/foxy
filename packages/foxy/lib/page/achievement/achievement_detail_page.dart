import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/achievement/achievement_criteria_view.dart';
import 'package:foxy/page/achievement/achievement_reward_view.dart';
import 'package:foxy/page/achievement/achievement_view.dart';
import 'package:foxy/view_model/achievement_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
    const tabs = [Text('成就'), Text('达成条件'), Text('成就奖励')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final achievementId = key ?? 0;
        return FoxyDetailPageLayout(
          title: '成就详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.titleLangZhCN,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              AchievementView(key: ValueKey('main-$key'), viewModel: viewModel),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: AchievementCriteriaView(
                  key: ValueKey('criteria-$achievementId'),
                  achievementId: achievementId,
                ),
              ),
              AchievementRewardView(
                key: ValueKey('reward-$achievementId'),
                achievementId: achievementId,
              ),
            ],
            disabledIndexes: AchievementDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.achievementKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
