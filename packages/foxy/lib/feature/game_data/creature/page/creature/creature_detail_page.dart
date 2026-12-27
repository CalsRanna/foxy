import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_addon_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_formation_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_movement_override_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_list_page.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/entity_smart_script_view.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class CreatureDetailPage extends StatefulWidget {
  final int? creatureKey;

  const CreatureDetailPage({super.key, this.creatureKey});

  @override
  State<CreatureDetailPage> createState() => _CreatureDetailPageState();

  static Set<int> disabledTabIndexes(
    int? id,
    int tabCount, {
    required int pathId,
  }) {
    if (id != null && id > 0) return {if (pathId <= 0) 3};
    return {for (var index = 1; index < tabCount; index++) index};
  }

  static Map<int, String> disabledTabTooltips(int? id, {required int pathId}) {
    if (id == null || id <= 0) return const {};
    return {if (pathId <= 0) 3: '请先在「附加属性」中配置路径编号'};
  }
}

class _CreatureDetailPageState extends State<CreatureDetailPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureDetailViewModel>();
  final addon = GetIt.instance.get<CreatureAddonLinkedDetailViewModel>();
  late final VoidCallback _unsubscribeKey;

  @override
  ReadonlySignal<String?> get dialogError => addon.refreshError;

  @override
  Widget build(BuildContext context) {
    const tabs = [
      Text('基本信息'),
      Text('附加属性'),
      Text('移动覆盖'),
      Text('路径点'),
      Text('生物编队'),
      Text('SmartAI 脚本'),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final pathId = addon.editingKey.value == key
            ? addon.entity.value?.pathId ?? 0
            : 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.creature.detailLabel,
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: key == null ? null : '模板 #${viewModel.entity.value?.id}',
          child: FoxyTab(
            tabs: tabs,
            contents: [
              CreatureView(key: ValueKey('main-$key'), viewModel: viewModel),
              CreatureAddonView(key: ValueKey('addon-$key'), viewModel: addon),
              CreatureMovementOverrideView(spawnId: key ?? 0),
              WaypointDataListView(
                key: ValueKey('waypoints-$key-$pathId'),
                pathId: pathId,
              ),
              CreatureFormationView(
                key: ValueKey('formation-$key'),
                guid: key ?? 0,
              ),
              EntitySmartScriptView(entryOrGuid: -(key ?? 0), sourceType: 0),
            ],
            disabledIndexes: CreatureDetailPage.disabledTabIndexes(
              key,
              tabs.length,
              pathId: pathId,
            ),
            disabledTooltip: '请先保存基本信息',
            disabledTooltips: CreatureDetailPage.disabledTabTooltips(
              key,
              pathId: pathId,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _unsubscribeKey();
    addon.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _unsubscribeKey = viewModel.persistedKey.subscribe((key) {
      if (key != null && key > 0) addon.setLinkKey(key);
    });
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.creatureKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
