import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_requirement_view.dart';
import 'package:foxy/feature/game_data/world/page/dungeon_access_template/dungeon_access_template_view.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DungeonAccessTemplateDetailPage extends StatefulWidget {
  final int? dungeonAccessTemplateKey;

  const DungeonAccessTemplateDetailPage({
    super.key,
    this.dungeonAccessTemplateKey,
  });

  @override
  State<DungeonAccessTemplateDetailPage> createState() =>
      _DungeonAccessTemplateDetailPageState();
}

class _DungeonAccessTemplateDetailPageState
    extends State<DungeonAccessTemplateDetailPage> {
  final viewModel = GetIt.instance.get<DungeonAccessTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.dungeonAccessTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: entity?.comment,
          child: FoxyTab(
            tabs: [
              Text(context.t.common.basicInfo),
              Text(context.t.tabs.requirements),
            ],
            contents: [
              DungeonAccessTemplateView(viewModel: viewModel),
              DungeonAccessRequirementView(dungeonAccessId: key ?? 0),
            ],
            disabledIndexes: key == null || key <= 0 ? {1} : {},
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
      await viewModel.initSignals(key: widget.dungeonAccessTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
