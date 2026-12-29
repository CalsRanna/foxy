import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/area_table/area_table_fishing_loot_view.dart';
import 'package:foxy/feature/game_data/world/page/area_table/area_table_view.dart';
import 'package:foxy/feature/game_data/world/view_model/area_table_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class AreaTableDetailPage extends StatefulWidget {
  final int? areaTableKey;

  const AreaTableDetailPage({super.key, this.areaTableKey});

  @override
  State<AreaTableDetailPage> createState() => _AreaTableDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _AreaTableDetailPageState extends State<AreaTableDetailPage> {
  final viewModel = GetIt.instance.get<AreaTableDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.fishingLoot),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.areaNameLangZhCN.isNotEmpty
                  ? entity.areaNameLangZhCN
                  : entity.areaNameLangEnUS);
        return FoxyDetailPageLayout(
          title: RouterMenu.areaTable.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              AreaTableView(viewModel: viewModel),
              AreaTableFishingLootView(areaId: key ?? 0),
            ],
            disabledIndexes: AreaTableDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.areaTableKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
