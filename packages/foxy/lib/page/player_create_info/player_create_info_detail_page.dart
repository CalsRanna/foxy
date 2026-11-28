import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/player_create_info_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/player_create_info/player_create_info_action_view.dart';
import 'package:foxy/page/player_create_info/player_create_info_cast_spell_view.dart';
import 'package:foxy/page/player_create_info/player_create_info_item_view.dart';
import 'package:foxy/page/player_create_info/player_create_info_skill_view.dart';
import 'package:foxy/page/player_create_info/player_create_info_spell_custom_view.dart';
import 'package:foxy/page/player_create_info/player_create_info_view.dart';
import 'package:foxy/view_model/player_create_info_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
      const tabs = [
        Text('出生信息'),
        Text('动作按钮'),
        Text('起始物品'),
        Text('初始技能'),
        Text('自定义法术'),
        Text('登录施法'),
      ];
      return FoxyDetailPageLayout(
        title: '出生信息详情',
        recordKey: key == null ? null : '种族 ${key.race} · 职业 ${key.class_}',
        isNew: key == null,
        child: FoxyTab(
          tabs: tabs,
          contents: [
            PlayerCreateInfoView(viewModel: viewModel),
            _scrollable(
              PlayerCreateInfoActionView(
                race: key?.race,
                playerClass: key?.class_,
              ),
            ),
            _scrollable(
              PlayerCreateInfoItemView(
                race: key?.race,
                playerClass: key?.class_,
              ),
            ),
            _scrollable(
              PlayerCreateInfoSkillView(
                race: key?.race,
                playerClass: key?.class_,
              ),
            ),
            _scrollable(
              PlayerCreateInfoSpellCustomView(
                race: key?.race,
                playerClass: key?.class_,
              ),
            ),
            _scrollable(
              PlayerCreateInfoCastSpellView(
                race: key?.race,
                playerClass: key?.class_,
              ),
            ),
          ],
          disabledIndexes: PlayerCreateInfoDetailPage.disabledTabIndexes(
            key,
            tabs.length,
          ),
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
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Widget _scrollable(Widget child) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: child,
    );
  }
}
