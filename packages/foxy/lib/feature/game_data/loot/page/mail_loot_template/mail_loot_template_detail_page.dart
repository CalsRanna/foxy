import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/page/mail_loot_template/mail_loot_template_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class MailLootTemplateDetailPage extends StatefulWidget {
  final MailLootTemplateKey? mailLootTemplateKey;

  const MailLootTemplateDetailPage({super.key, this.mailLootTemplateKey});

  @override
  State<MailLootTemplateDetailPage> createState() =>
      _MailLootTemplateDetailPageState();
}

class _MailLootTemplateDetailPageState
    extends State<MailLootTemplateDetailPage> {
  final viewModel = GetIt.instance.get<MailLootTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.mailLootTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entry}:${key.item}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [MailLootTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.mailLootTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
