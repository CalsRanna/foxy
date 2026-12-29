import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class GameObjectLootTemplateDetailPage extends StatefulWidget {
  final GameObjectLootTemplateKey? gameObjectLootTemplateKey;

  const GameObjectLootTemplateDetailPage({
    super.key,
    this.gameObjectLootTemplateKey,
  });

  @override
  State<GameObjectLootTemplateDetailPage> createState() =>
      _GameObjectLootTemplateDetailPageState();
}

class _GameObjectLootTemplateDetailPageState
    extends State<GameObjectLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<GameObjectLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.gameObjectLootTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entry}:${key.item}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [SharedLootTemplateDetailView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.gameObjectLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
