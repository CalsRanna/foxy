import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/creature_loot_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class CreatureLootTemplateDetailPage extends StatefulWidget {
  final CreatureLootTemplateKey? creatureLootTemplateKey;

  const CreatureLootTemplateDetailPage({
    super.key,
    this.creatureLootTemplateKey,
  });

  @override
  State<CreatureLootTemplateDetailPage> createState() =>
      _CreatureLootTemplateDetailPageState();
}

class _CreatureLootTemplateDetailPageState
    extends State<CreatureLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<CreatureLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.creatureLootTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null
              ? null
              : '#${key.entry}:${key.item}:${key.reference}:${key.groupId}',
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
      await viewModel.initSignals(key: widget.creatureLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
