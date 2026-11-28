import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/spell/spell_area_view.dart';
import 'package:foxy/page/spell/spell_bonus_data_view.dart';
import 'package:foxy/page/spell/spell_custom_attr_view.dart';
import 'package:foxy/page/spell/spell_group_view.dart';
import 'package:foxy/page/spell/spell_linked_spell_view.dart';
import 'package:foxy/page/spell/spell_loot_template_view.dart';
import 'package:foxy/page/spell/spell_rank_view.dart';
import 'package:foxy/page/spell/spell_view.dart';
import 'package:foxy/view_model/spell_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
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
        const tabs = [
          Text('基本信息'),
          Text('奖励系数'),
          Text('自定义属性'),
          Text('区域技能'),
          Text('技能组'),
          Text('链接技能'),
          Text('技能排行'),
          Text('技能掉落'),
        ];
        return FoxyDetailPageLayout(
          title: '法术详情',
          recordKey: key == null ? null : '#$key',
          recordName: spell?.nameLangZhCN,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SpellView(key: ValueKey('main-$key'), viewModel: viewModel),
              SpellBonusDataView(
                key: ValueKey('bonus-$spellId'),
                spellId: spellId,
              ),
              SpellCustomAttrView(
                key: ValueKey('custom-$spellId'),
                spellId: spellId,
              ),
              _scrollable(
                SpellAreaView(key: ValueKey('area-$spellId'), spellId: spellId),
              ),
              _scrollable(
                SpellGroupView(
                  key: ValueKey('group-$spellId'),
                  spellId: spellId,
                ),
              ),
              _scrollable(
                SpellLinkedSpellView(
                  key: ValueKey('linked-$spellId'),
                  spellId: spellId,
                ),
              ),
              _scrollable(
                SpellRankView(key: ValueKey('rank-$spellId'), spellId: spellId),
              ),
              _scrollable(
                SpellLootTemplateView(
                  key: ValueKey('loot-$spellId'),
                  spellId: spellId,
                ),
              ),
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

  Widget _scrollable(Widget child) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: child,
    );
  }
}
