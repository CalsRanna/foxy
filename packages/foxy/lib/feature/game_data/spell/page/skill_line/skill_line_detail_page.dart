import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_ability_view.dart';
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_view.dart';
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_race_class_info_view.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SkillLineDetailPage extends StatefulWidget {
  final int? skillLineKey;

  const SkillLineDetailPage({super.key, this.skillLineKey});

  @override
  State<SkillLineDetailPage> createState() => _SkillLineDetailPageState();

  static Set<int> disabledTabIndexes(int? id, int tabCount) {
    if (id != null && id > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _SkillLineDetailPageState extends State<SkillLineDetailPage> {
  final viewModel = GetIt.instance.get<SkillLineDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.linkedSpells),
      Text(context.t.tabs.raceAndClassRestrictions),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final skillLineId = key ?? 0;
        final entity = viewModel.entity.value;
        final recordName = entity == null
            ? null
            : (entity.displayNameLangZhCN.isNotEmpty
                  ? entity.displayNameLangZhCN
                  : entity.displayNameLangEnUS);
        return FoxyDetailPageLayout(
          title: RouterMenu.skillLine.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SkillLineView(viewModel: viewModel),
              SkillLineAbilityView(skillLineId: skillLineId),
              SkillRaceClassInfoView(skillLineId: skillLineId),
            ],
            disabledIndexes: SkillLineDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.skillLineKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
