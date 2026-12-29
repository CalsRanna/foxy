import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/page/broadcast_text/broadcast_text_view.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/broadcast_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class BroadcastTextDetailPage extends StatefulWidget {
  final int? broadcastTextKey;

  const BroadcastTextDetailPage({super.key, this.broadcastTextKey});

  @override
  State<BroadcastTextDetailPage> createState() =>
      _BroadcastTextDetailPageState();
}

class _BroadcastTextDetailPageState extends State<BroadcastTextDetailPage> {
  final viewModel = GetIt.instance.get<BroadcastTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.broadcastText.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: entity?.displayText,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [BroadcastTextView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.broadcastTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
