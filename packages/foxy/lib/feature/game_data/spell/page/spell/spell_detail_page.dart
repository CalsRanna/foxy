import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_area_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_bonus_data_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_custom_attr_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_linked_spell_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_loot_template_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_proc_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_rank_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class SpellDetailPage extends StatefulWidget {
  final int? spellKey;

  const SpellDetailPage({super.key, this.spellKey});

  @override
  State<SpellDetailPage> createState() => _SpellDetailPageState();

  static Set<int> disabledTabIndexes(int? entry, int tabCount) {
    if (entry != null && entry > 0) return const {};
    return {for (var index = 1; index < tabCount; index++) index};
  }
}

class _SpellDetailPageState extends State<SpellDetailPage> {
  final viewModel = GetIt.instance.get<SpellDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final spell = viewModel.entity.value;
        final spellId = key ?? 0;
        final recordName = spell == null
            ? null
            : (spell.nameLangZhCN.isNotEmpty
                  ? spell.nameLangZhCN
                  : spell.nameLangEnUS);
        const tabs = [
          Text('基本信息'),
          Text('奖励系数'),
          Text('自定义属性'),
          Text('触发配置'),
          Text('区域技能'),
          Text('链接技能'),
          Text('技能排行'),
          Text('技能掉落'),
        ];
        return FoxyDetailPageLayout(
          title: '法术详情',
          recordKey: key == null ? null : '#$key',
          recordName: recordName,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SpellView(key: ValueKey('main-$key'), viewModel: viewModel),
              SpellBonusDataView(spellId: spellId),
              SpellCustomAttrView(spellId: spellId),
              SpellProcView(spellId: spellId),
              SpellAreaView(spellId: spellId),
              SpellLinkedSpellView(spellId: spellId),
              SpellRankView(spellId: spellId),
              SpellLootTemplateView(spellId: spellId),
            ],
            disabledIndexes: SpellDetailPage.disabledTabIndexes(
              key,
              tabs.length,
            ),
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
      await viewModel.initSignals(key: widget.spellKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
