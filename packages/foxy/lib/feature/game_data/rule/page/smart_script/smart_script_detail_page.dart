import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_view.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SmartScriptDetailPage extends StatefulWidget {
  final SmartScriptKey? scriptKey;
  final int? initialEntryOrGuid;
  final int? initialSourceType;

  const SmartScriptDetailPage({
    super.key,
    this.scriptKey,
    this.initialEntryOrGuid,
    this.initialSourceType,
  });

  @override
  State<SmartScriptDetailPage> createState() => _SmartScriptDetailPageState();
}

class _SmartScriptDetailPageState extends State<SmartScriptDetailPage> {
  final viewModel = GetIt.instance.get<SmartScriptDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.smartScript.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#${key.entryOrGuid}:${key.id}',
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [SmartScriptView(viewModel: viewModel)],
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
      await viewModel.initSignals(
        key: widget.scriptKey,
        initialEntryOrGuid: widget.initialEntryOrGuid ?? 0,
        initialSourceType: widget.initialSourceType ?? 0,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
