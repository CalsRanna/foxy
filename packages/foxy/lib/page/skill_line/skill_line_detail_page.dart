import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/skill_line/skill_line_ability_view.dart';
import 'package:foxy/page/skill_line/skill_line_view.dart';
import 'package:foxy/page/skill_line/skill_race_class_info_view.dart';
import 'package:foxy/view_model/skill_line_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
    const tabs = [Text('基本信息'), Text('技能能力'), Text('种族职业')];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final skillLineId = key ?? 0;
        return FoxyDetailPageLayout(
          title: '专业技能详情',
          recordKey: key == null ? null : '#$key',
          recordName: viewModel.entity.value?.displayNameLangZhCN,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              SkillLineView(viewModel: viewModel),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: SkillLineAbilityView(
                  key: ValueKey('ability-$skillLineId'),
                  skillLineId: skillLineId,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: SkillRaceClassInfoView(
                  key: ValueKey('race-class-$skillLineId'),
                  skillLineId: skillLineId,
                ),
              ),
            ],
            disabledIndexes: SkillLineDetailPage.disabledTabIndexes(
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
      await viewModel.initSignals(key: widget.skillLineKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }
}
