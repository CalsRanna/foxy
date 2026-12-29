import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_creature_quest_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_creature_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_game_object_quest_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_game_object_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_npc_vendor_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_pool_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_prerequisite_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_seasonal_quest_relation_view.dart';
import 'package:foxy/feature/game_data/world/page/game_event/game_event_view.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameEventDetailPage extends StatefulWidget {
  final int? gameEventKey;

  const GameEventDetailPage({super.key, this.gameEventKey});

  @override
  State<GameEventDetailPage> createState() => _GameEventDetailPageState();

  static Set<int> disabledTabIndexes(int? eventEntry, int tabCount) {
    if (eventEntry != null && eventEntry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _GameEventDetailPageState extends State<GameEventDetailPage> {
  final viewModel = GetIt.instance.get<GameEventDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.eventCreatures),
      Text(context.t.tabs.eventObjects),
      Text(context.t.tabs.creatureQuests),
      Text(context.t.tabs.objectQuests),
      Text(context.t.tabs.eventItems),
      Text(context.t.tabs.spawnPool),
      Text(context.t.tabs.seasonalQuests),
      Text(context.t.tabs.prerequisites),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final eventEntry = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.gameEvent.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              GameEventView(key: ValueKey('main-$key'), viewModel: viewModel),
              GameEventCreatureView(eventEntry: eventEntry),
              GameEventGameObjectView(eventEntry: eventEntry),
              GameEventCreatureQuestView(eventEntry: eventEntry),
              GameEventGameObjectQuestView(eventEntry: eventEntry),
              GameEventNpcVendorView(eventEntry: eventEntry),
              GameEventPoolView(eventEntry: eventEntry),
              GameEventSeasonalQuestRelationView(eventEntry: eventEntry),
              GameEventPrerequisiteView(eventEntry: eventEntry),
            ],
            disabledIndexes: GameEventDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.gameEventKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
