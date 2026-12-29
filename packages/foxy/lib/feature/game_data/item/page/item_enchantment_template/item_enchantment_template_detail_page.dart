import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_enchantment_template/item_enchantment_template_view.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class ItemEnchantmentTemplateDetailPage extends StatefulWidget {
  final ItemEnchantmentTemplateKey? itemEnchantmentTemplateKey;

  const ItemEnchantmentTemplateDetailPage({
    super.key,
    this.itemEnchantmentTemplateKey,
  });

  @override
  State<ItemEnchantmentTemplateDetailPage> createState() =>
      _ItemEnchantmentTemplateDetailPageState();
}

class _ItemEnchantmentTemplateDetailPageState
    extends State<ItemEnchantmentTemplateDetailPage> {
  final viewModel = GetIt.instance
      .get<ItemEnchantmentTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.itemEnchantmentTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entry}:${key.ench}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [ItemEnchantmentTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.itemEnchantmentTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
