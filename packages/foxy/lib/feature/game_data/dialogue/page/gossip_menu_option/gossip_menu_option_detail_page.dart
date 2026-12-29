import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_menu_option_detail_view.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class GossipMenuOptionDetailPage extends StatefulWidget {
  final GossipMenuOptionKey? gossipMenuOptionKey;

  const GossipMenuOptionDetailPage({super.key, this.gossipMenuOptionKey});

  @override
  State<GossipMenuOptionDetailPage> createState() =>
      _GossipMenuOptionDetailPageState();
}

class _GossipMenuOptionDetailPageState
    extends State<GossipMenuOptionDetailPage> {
  final viewModel = GetIt.instance.get<GossipMenuOptionDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity != null && entity.optionText.isNotEmpty
            ? entity.optionText
            : null;
        return FoxyDetailPageLayout(
          title: RouterMenu.gossipMenuOption.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.menuId}:${key.optionId}',
          recordName: recordName,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [GossipMenuOptionDetailView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.gossipMenuOptionKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
