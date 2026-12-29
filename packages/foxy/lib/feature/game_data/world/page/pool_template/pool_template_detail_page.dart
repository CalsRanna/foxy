import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_creature_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_game_object_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_pool_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_quest_view.dart';
import 'package:foxy/feature/game_data/world/page/pool_template/pool_template_view.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class PoolTemplateDetailPage extends StatefulWidget {
  final int? poolTemplateKey;

  const PoolTemplateDetailPage({super.key, this.poolTemplateKey});

  @override
  State<PoolTemplateDetailPage> createState() => _PoolTemplateDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _PoolTemplateDetailPageState extends State<PoolTemplateDetailPage> {
  final viewModel = GetIt.instance.get<PoolTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.creatures),
      Text(context.t.tabs.objects),
      Text(context.t.tabs.subpools),
      Text(context.t.tabs.quests),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final poolEntry = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.poolTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              PoolTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              PoolCreatureView(poolEntry: poolEntry),
              PoolGameObjectView(poolEntry: poolEntry),
              PoolPoolView(motherPool: poolEntry),
              PoolQuestView(poolEntry: poolEntry),
            ],
            disabledIndexes: PoolTemplateDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.poolTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
