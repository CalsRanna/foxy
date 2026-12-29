import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/page/instance_template/instance_template_view.dart';
import 'package:foxy/feature/game_data/world/view_model/instance_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class InstanceTemplateDetailPage extends StatefulWidget {
  final int? instanceTemplateKey;

  const InstanceTemplateDetailPage({super.key, this.instanceTemplateKey});

  @override
  State<InstanceTemplateDetailPage> createState() =>
      _InstanceTemplateDetailPageState();
}

class _InstanceTemplateDetailPageState
    extends State<InstanceTemplateDetailPage> {
  final viewModel = GetIt.instance.get<InstanceTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.instanceTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: entity?.script,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [InstanceTemplateView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.instanceTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
