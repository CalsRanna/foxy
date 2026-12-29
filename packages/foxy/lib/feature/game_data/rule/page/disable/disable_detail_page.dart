import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';
import 'package:foxy/feature/game_data/rule/page/disable/disable_view.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class DisableDetailPage extends StatefulWidget {
  final DisableKey? disableKey;

  const DisableDetailPage({super.key, this.disableKey});

  @override
  State<DisableDetailPage> createState() => _DisableDetailPageState();
}

class _DisableDetailPageState extends State<DisableDetailPage> {
  final viewModel = GetIt.instance.get<DisableDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.disable.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.sourceType}:${key.entry}',
          recordName: entity?.comment,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [DisableView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.disableKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
