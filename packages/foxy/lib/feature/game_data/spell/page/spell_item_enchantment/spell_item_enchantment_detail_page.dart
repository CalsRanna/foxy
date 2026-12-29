import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_enchant_proc_data_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_item_enchantment_view.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_item_enchantment_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SpellItemEnchantmentDetailPage extends StatefulWidget {
  final int? spellItemEnchantmentKey;

  const SpellItemEnchantmentDetailPage({
    super.key,
    this.spellItemEnchantmentKey,
  });

  @override
  State<SpellItemEnchantmentDetailPage> createState() =>
      _SpellItemEnchantmentDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _SpellItemEnchantmentDetailPageState
    extends State<SpellItemEnchantmentDetailPage> {
  final viewModel = GetIt.instance.get<SpellItemEnchantmentDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.procSettings),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final enchantmentId = key ?? 0;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.nameLangZhCN.isNotEmpty
                  ? entity.nameLangZhCN
                  : entity.nameLangEnUS);
        return FoxyDetailPageLayout(
          title: RouterMenu.spellItemEnchantment.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SpellItemEnchantmentView(viewModel: viewModel),
              SpellEnchantProcDataView(enchantmentId: enchantmentId),
            ],
            disabledIndexes: SpellItemEnchantmentDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.spellItemEnchantmentKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
