import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_addon_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_formation_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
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

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _CreatureDetailPageState extends State<CreatureDetailPage> {
  final viewModel = GetIt.instance.get<CreatureDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [Text('基本信息'), Text('附加属性'), Text('生物编队')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: '生物实例详情',
          recordKey: key == null ? null : '#$key',
          recordName: key == null ? null : '模板 #${viewModel.entity.value?.id}',
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              CreatureView(key: ValueKey('main-$key'), viewModel: viewModel),
              CreatureAddonView(key: ValueKey('addon-$key'), guid: key ?? 0),
              CreatureFormationView(
                key: ValueKey('formation-$key'),
                guid: key ?? 0,
              ),
            ],
            disabledIndexes: CreatureDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.creatureKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
