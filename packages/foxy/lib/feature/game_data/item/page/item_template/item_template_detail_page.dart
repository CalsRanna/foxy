import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/milling_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/prospecting_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ItemTemplateDetailPage extends StatefulWidget {
  final int? itemTemplateKey;

  const ItemTemplateDetailPage({super.key, this.itemTemplateKey});

  @override
  State<ItemTemplateDetailPage> createState() => _ItemTemplateDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _ItemTemplateDetailPageState extends State<ItemTemplateDetailPage> {
  final viewModel = GetIt.instance.get<ItemTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.itemLoot),
      Text(context.t.tabs.prospectingLoot),
      Text(context.t.tabs.millingLoot),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final template = viewModel.entity.value;
        final entry = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.itemTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: template?.name,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              ItemTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              ItemLootTemplateView(linkKey: entry),
              ProspectingLootTemplateView(linkKey: entry),
              MillingLootTemplateView(linkKey: entry),
            ],
            disabledIndexes: ItemTemplateDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.itemTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
