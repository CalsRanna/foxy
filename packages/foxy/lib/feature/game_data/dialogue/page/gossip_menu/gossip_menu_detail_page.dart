import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_option_view.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_view.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GossipMenuDetailPage extends StatefulWidget {
  final GossipMenuKey? gossipMenuKey;

  const GossipMenuDetailPage({super.key, this.gossipMenuKey});

  @override
  State<GossipMenuDetailPage> createState() => _GossipMenuDetailPageState();
}

class _GossipMenuDetailPageState extends State<GossipMenuDetailPage> {
  final viewModel = GetIt.instance.get<GossipMenuDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.gossipMenu.detailLabel,
          persistedKey: key,
          recordKey: key == null ? null : '#${key.menuId}:${key.textId}',
          child: FoxyTab(
            tabs: const [Text('基本信息'), Text('选项')],
            contents: [
              GossipMenuView(viewModel: viewModel),
              GossipMenuOptionView(menuId: key?.menuId ?? 0),
            ],
            disabledIndexes: key == null ? const {1} : const {},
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
      await viewModel.initSignals(key: widget.gossipMenuKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
