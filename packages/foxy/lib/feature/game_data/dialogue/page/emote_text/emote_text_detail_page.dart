import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_data_sub_view.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_view.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class EmoteTextDetailPage extends StatefulWidget {
  final int? emoteTextKey;

  const EmoteTextDetailPage({super.key, this.emoteTextKey});

  @override
  State<EmoteTextDetailPage> createState() => _EmoteTextDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _EmoteTextDetailPageState extends State<EmoteTextDetailPage> {
  final viewModel = GetIt.instance.get<EmoteTextDetailViewModel>();
  int _activeTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = [Text(context.t.common.basicInfo), Text(context.t.tabs.text)];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        return FoxyDetailPageLayout(
          title: RouterMenu.emoteText.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.name,
          child: FoxyTab(
            tabs: tabs,
            onTabChanged: (index) {
              if (_activeTabIndex != index) {
                setState(() => _activeTabIndex = index);
              }
            },
            contents: [
              EmoteTextView(viewModel: viewModel),
              EmoteTextDataSubView(
                emoteTextViewModel: viewModel,
                active: _activeTabIndex == 1,
              ),
            ],
            disabledIndexes: EmoteTextDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
            disabledTooltip: context.t.common.saveFirst,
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
      await viewModel.initSignals(key: widget.emoteTextKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
