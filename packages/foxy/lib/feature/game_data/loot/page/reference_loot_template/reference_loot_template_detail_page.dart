import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/reference_loot_template/reference_loot_template_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/reference_loot_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class ReferenceLootTemplateDetailPage extends StatefulWidget {
  final ReferenceLootTemplateKey? referenceLootTemplateKey;

  const ReferenceLootTemplateDetailPage({
    super.key,
    this.referenceLootTemplateKey,
  });

  @override
  State<ReferenceLootTemplateDetailPage> createState() =>
      _ReferenceLootTemplateDetailPageState();
}

class _ReferenceLootTemplateDetailPageState
    extends State<ReferenceLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<ReferenceLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.referenceLootTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entry}:${key.item}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [ReferenceLootTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.referenceLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
