import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/spell_group/spell_group_member_view.dart';
import 'package:foxy/page/spell_group/spell_group_stack_rule_view.dart';
import 'package:foxy/view_model/spell_group_stack_rule_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
    const tabs = [Text('叠加规则'), Text('组成员')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final groupId = key ?? 0;
        return FoxyDetailPageLayout(
          title: '法术组详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.description,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SpellGroupStackRuleView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: SpellGroupMemberView(
                  key: ValueKey('member-$groupId'),
                  groupId: groupId,
                ),
              ),
            ],
            disabledIndexes: SpellGroupDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.spellGroupKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
