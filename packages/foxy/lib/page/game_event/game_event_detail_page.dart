import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/game_event/game_event_creature_quest_view.dart';
import 'package:foxy/page/game_event/game_event_creature_view.dart';
import 'package:foxy/page/game_event/game_event_game_object_quest_view.dart';
import 'package:foxy/page/game_event/game_event_game_object_view.dart';
import 'package:foxy/page/game_event/game_event_npc_vendor_view.dart';
import 'package:foxy/page/game_event/game_event_pool_view.dart';
import 'package:foxy/page/game_event/game_event_prerequisite_view.dart';
import 'package:foxy/page/game_event/game_event_seasonal_quest_relation_view.dart';
import 'package:foxy/page/game_event/game_event_view.dart';
import 'package:foxy/view_model/game_event_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
      Text('基础信息'),
      Text('事件生物'),
      Text('事件物体'),
      Text('生物任务'),
      Text('物体任务'),
      Text('节日商人'),
      Text('刷新池'),
      Text('季节任务'),
      Text('前置事件'),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final eventEntry = key ?? 0;
        return FoxyDetailPageLayout(
          title: '世界事件详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              GameEventView(key: ValueKey('main-$key'), viewModel: viewModel),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventCreatureView(
                  key: ValueKey('creature-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventGameObjectView(
                  key: ValueKey('gameobject-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventCreatureQuestView(
                  key: ValueKey('creature-quest-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventGameObjectQuestView(
                  key: ValueKey('gameobject-quest-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventNpcVendorView(
                  key: ValueKey('vendor-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventPoolView(
                  key: ValueKey('pool-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventSeasonalQuestRelationView(
                  key: ValueKey('seasonal-quest-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: GameEventPrerequisiteView(
                  key: ValueKey('prereq-$eventEntry'),
                  eventEntry: eventEntry,
                ),
              ),
            ],
            disabledIndexes: GameEventDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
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
