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
import 'package:foxy_core/foxy_core.dart';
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
    const tabs = [
      Text('基本信息'),
      Text('事件生物'),
      Text('事件物体'),
      Text('生物任务'),
      Text('物体任务'),
      Text('事件商品'),
      Text('刷新池'),
      Text('季节任务'),
      Text('前置事件'),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final eventEntry = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.gameEvent.detailLabel,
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
            disabledTooltip: '请先保存基本信息',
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
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
