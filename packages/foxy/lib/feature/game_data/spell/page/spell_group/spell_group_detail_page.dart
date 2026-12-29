import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/spell/page/spell_group/spell_group_member_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell_group/spell_group_stack_rule_view.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_group_stack_rule_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SpellGroupDetailPage extends StatefulWidget {
  final int? spellGroupKey;

  const SpellGroupDetailPage({super.key, this.spellGroupKey});

  @override
  State<SpellGroupDetailPage> createState() => _SpellGroupDetailPageState();

  static Set<int> disabledTabIndexes(int? groupId, int tabCount) {
    if (groupId != null && groupId > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _SpellGroupDetailPageState extends State<SpellGroupDetailPage> {
  final viewModel = GetIt.instance.get<SpellGroupStackRuleDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.members),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final groupId = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.spellGroup.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SpellGroupStackRuleView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              SpellGroupMemberView(groupId: groupId),
            ],
            disabledIndexes: SpellGroupDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.spellGroupKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
