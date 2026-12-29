import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/fishing_loot_template/fishing_loot_template_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class FishingLootTemplateDetailPage extends StatefulWidget {
  final FishingLootTemplateKey? fishingLootTemplateKey;
  final int? initialEntry;

  const FishingLootTemplateDetailPage({
    super.key,
    this.fishingLootTemplateKey,
    this.initialEntry,
  });

  @override
  State<FishingLootTemplateDetailPage> createState() =>
      _FishingLootTemplateDetailPageState();
}

class _FishingLootTemplateDetailPageState
    extends State<FishingLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<FishingLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.fishingLootTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entry}:${key.item}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [FishingLootTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.fishingLootTemplateKey);
      if (widget.fishingLootTemplateKey == null &&
          widget.initialEntry != null &&
          widget.initialEntry! > 0) {
        viewModel.entryController.init(widget.initialEntry!);
      }
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
