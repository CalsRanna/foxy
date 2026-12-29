import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/page/page_text/page_text_view.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage(name: 'PageTextDetailRoute')
class PageTextDetailPage extends StatefulWidget {
  final int? pageTextKey;

  const PageTextDetailPage({super.key, this.pageTextKey});

  @override
  State<PageTextDetailPage> createState() => _PageTextDetailPageState();
}

class _PageTextDetailPageState extends State<PageTextDetailPage> {
  final viewModel = GetIt.instance.get<PageTextDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.pageText.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.text,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [PageTextView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.pageTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
