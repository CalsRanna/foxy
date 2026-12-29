import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_spell_view.dart';
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/trainer_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.taughtSkills),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final trainerId = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.trainer.detailTitle(context.t),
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
      await viewModel.initSignals(key: widget.trainerKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
