import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_quest_view.dart';
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_tavern_view.dart';
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_teleport_view.dart';
import 'package:foxy/feature/game_data/world/page/area_trigger/area_trigger_view.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class AreaTriggerDetailPage extends StatefulWidget {
  final int? areaTriggerKey;

  const AreaTriggerDetailPage({super.key, this.areaTriggerKey});

  @override
  State<AreaTriggerDetailPage> createState() => _AreaTriggerDetailPageState();
}

class _AreaTriggerDetailPageState extends State<AreaTriggerDetailPage> {
  final viewModel = GetIt.instance.get<AreaTriggerDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;

        return FoxyDetailPageLayout(
          title: RouterMenu.areaTrigger.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          child: FoxyTab(
            tabs: [
              Text(context.t.common.basicInfo),
              Text(context.t.tabs.destination),
              Text(context.t.tabs.questRelations),
              Text(context.t.tabs.inn),
            ],
            contents: [
              AreaTriggerView(viewModel: viewModel),
              AreaTriggerTeleportView(triggerId: key ?? 0),
              AreaTriggerQuestView(triggerId: key ?? 0),
              AreaTriggerTavernView(triggerId: key ?? 0),
            ],
            disabledIndexes: key == null || key <= 0 ? {1, 2, 3} : {},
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
      await viewModel.initSignals(key: widget.areaTriggerKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
