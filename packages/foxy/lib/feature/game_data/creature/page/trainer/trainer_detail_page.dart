import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_spell_view.dart';
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/trainer_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class TrainerDetailPage extends StatefulWidget {
  final int? trainerKey;

  const TrainerDetailPage({super.key, this.trainerKey});

  @override
  State<TrainerDetailPage> createState() => _TrainerDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _TrainerDetailPageState extends State<TrainerDetailPage> {
  final viewModel = GetIt.instance.get<TrainerDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [Text('基本信息'), Text('教授技能')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final trainerId = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.trainer.detailLabel,
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.greeting,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              TrainerView(key: ValueKey('main-$key'), viewModel: viewModel),
              TrainerSpellView(trainerId: trainerId),
            ],
            disabledIndexes: TrainerDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
            disabledTooltip: '请先保存基本信息',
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
      await viewModel.initSignals(key: widget.trainerKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
