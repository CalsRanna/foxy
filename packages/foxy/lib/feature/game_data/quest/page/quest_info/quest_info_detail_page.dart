import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/page/quest_info/quest_info_view.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_info_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class QuestInfoDetailPage extends StatefulWidget {
  final int? questInfoKey;

  const QuestInfoDetailPage({super.key, this.questInfoKey});

  @override
  State<QuestInfoDetailPage> createState() => _QuestInfoDetailPageState();
}

class _QuestInfoDetailPageState extends State<QuestInfoDetailPage> {
  final viewModel = GetIt.instance.get<QuestInfoDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.infoNameLangZhCN.isNotEmpty
                  ? entity.infoNameLangZhCN
                  : entity.infoNameLangEnUS);
        return FoxyDetailPageLayout(
          title: RouterMenu.questInfo.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: [Text(context.t.common.basicInfo)],
            contents: [QuestInfoView(viewModel: viewModel)],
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
      await viewModel.initSignals(key: widget.questInfoKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
