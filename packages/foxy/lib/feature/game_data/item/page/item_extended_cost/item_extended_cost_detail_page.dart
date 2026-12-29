import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/page/item_extended_cost/item_extended_cost_view.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ItemExtendedCostDetailPage extends StatefulWidget {
  final int? itemExtendedCostKey;

  const ItemExtendedCostDetailPage({super.key, this.itemExtendedCostKey});

  @override
  State<ItemExtendedCostDetailPage> createState() =>
      _ItemExtendedCostDetailPageState();
}

class _ItemExtendedCostDetailPageState
    extends State<ItemExtendedCostDetailPage> {
  final viewModel = GetIt.instance.get<ItemExtendedCostDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.itemExtendedCost.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [ItemExtendedCostView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.itemExtendedCostKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
