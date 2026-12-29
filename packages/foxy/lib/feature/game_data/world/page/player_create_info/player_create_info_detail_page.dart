import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_action_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_cast_spell_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_item_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_skill_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_spell_custom_view.dart';
import 'package:foxy/feature/game_data/world/page/player_create_info/player_create_info_view.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class PlayerCreateInfoDetailPage extends StatefulWidget {
  final PlayerCreateInfoKey? playerCreateInfoKey;

  const PlayerCreateInfoDetailPage({super.key, this.playerCreateInfoKey});

  @override
  State<PlayerCreateInfoDetailPage> createState() =>
      _PlayerCreateInfoDetailPageState();

  static Set<int> disabledTabIndexes(PlayerCreateInfoKey? key, int tabCount) {
    if (key != null) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _PlayerCreateInfoDetailPageState
    extends State<PlayerCreateInfoDetailPage> {
  final viewModel = GetIt.instance.get<PlayerCreateInfoDetailViewModel>();

  @override
  Widget build(BuildContext context) => SignalBuilder(
    builder: (_) {
      final key = viewModel.persistedKey.value;
      final recordName = key == null
          ? null
          : '${context.t.definition(PlayerCreateInfoConstants.playerRaceOptions[key.race] ?? key.race.toString())}'
                ' · '
                '${context.t.definition(PlayerCreateInfoConstants.playerClassOptions[key.class_] ?? key.class_.toString())}';
      final tabs = [
        Text(context.t.common.basicInfo),
        Text(context.t.tabs.actionButtons),
        Text(context.t.tabs.startingItems),
        Text(context.t.tabs.startingSkills),
        Text(context.t.tabs.customSpells),
        Text(context.t.tabs.loginSpells),
      ];
      return FoxyDetailPageLayout(
        title: RouterMenu.playerCreateInfo.detailTitle(context.t),
        persistedKey: key,
        recordKey: key == null ? null : '#${key.race}:${key.class_}',
        recordName: recordName,
        child: FoxyTab(
          tabs: tabs,
          contents: [
            PlayerCreateInfoView(viewModel: viewModel),
            PlayerCreateInfoActionView(
              race: key?.race,
              playerClass: key?.class_,
            ),
            PlayerCreateInfoItemView(race: key?.race, playerClass: key?.class_),
            PlayerCreateInfoSkillView(
              race: key?.race,
              playerClass: key?.class_,
            ),
            PlayerCreateInfoSpellCustomView(
              race: key?.race,
              playerClass: key?.class_,
            ),
            PlayerCreateInfoCastSpellView(
              race: key?.race,
              playerClass: key?.class_,
            ),
          ],
          disabledIndexes: PlayerCreateInfoDetailPage.disabledTabIndexes(
            key,
            tabs.length,
          ),
          disabledTooltip: context.t.common.saveFirst,
        ),
      );
    },
  );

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
      await viewModel.initSignals(key: widget.playerCreateInfoKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
