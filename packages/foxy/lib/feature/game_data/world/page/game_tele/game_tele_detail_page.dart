import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/game_tele/game_tele_view.dart';
import 'package:foxy/feature/game_data/world/view_model/game_tele_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class GameTeleDetailPage extends StatefulWidget {
  final int? gameTeleKey;

  const GameTeleDetailPage({super.key, this.gameTeleKey});

  @override
  State<GameTeleDetailPage> createState() => _GameTeleDetailPageState();
}

class _GameTeleDetailPageState extends State<GameTeleDetailPage> {
  final viewModel = GetIt.instance.get<GameTeleDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.gameTele.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: entity?.name,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [GameTeleView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.gameTeleKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
