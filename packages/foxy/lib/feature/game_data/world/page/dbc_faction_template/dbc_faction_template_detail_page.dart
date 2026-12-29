import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/dbc_faction_template/dbc_faction_template_view.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DbcFactionTemplateDetailPage extends StatefulWidget {
  final int? dbcFactionTemplateKey;
  final int? initialFaction;

  const DbcFactionTemplateDetailPage({
    super.key,
    this.dbcFactionTemplateKey,
    this.initialFaction,
  });

  @override
  State<DbcFactionTemplateDetailPage> createState() =>
      _DbcFactionTemplateDetailPageState();
}

class _DbcFactionTemplateDetailPageState
    extends State<DbcFactionTemplateDetailPage> {
  final viewModel = GetIt.instance.get<DbcFactionTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null || entity.faction == 0
            ? null
            : context.t.modules.dbcFactionTemplate.array('${entity.faction}');
        return FoxyDetailPageLayout(
          title: RouterMenu.dbcFactionTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [DbcFactionTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.dbcFactionTemplateKey);
      if (!mounted) return;
      if (widget.dbcFactionTemplateKey == null &&
          widget.initialFaction != null &&
          widget.initialFaction! > 0) {
        viewModel.factionController.init(widget.initialFaction!);
      }
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
