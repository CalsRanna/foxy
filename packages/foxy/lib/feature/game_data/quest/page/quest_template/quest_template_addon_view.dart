import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class QuestTemplateAddonView extends StatefulWidget {
  final int questId;
  const QuestTemplateAddonView({super.key, required this.questId});

  @override
  State<QuestTemplateAddonView> createState() => _QuestTemplateAddonViewState();
}

class _QuestTemplateAddonViewState extends State<QuestTemplateAddonView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<QuestTemplateAddonLinkedDetailViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '编号',
              child: FoxyNumberInput<int>(
                controller: vm.idController,
                placeholder: 'ID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '最大等级',
              child: FoxyNumberInput<int>(
                controller: vm.maxLevelController,
                placeholder: 'MaxLevel',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '允许职业',
              child: FoxyFlagPicker(
                controller: vm.allowableClassesController,
                placeholder: 'AllowableClasses',
                flags: ItemFlags.allowableClassOptions,
                title: '允许职业',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '来源法术',
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: vm.sourceSpellIdController,
                placeholder: 'SourceSpellID',
              ),
            ),
          ),
        ],
      ),
    ];

    final chainRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '前置任务',
              child: FoxyNumberInput<int>(
                controller: vm.prevQuestIdController,
                placeholder: 'PrevQuestID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '后续任务',
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                controller: vm.nextQuestIdController,
                placeholder: 'NextQuestID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '互斥组',
              child: FoxyNumberInput<int>(
                controller: vm.exclusiveGroupController,
                placeholder: 'ExclusiveGroup',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '指引目标任务',
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                controller: vm.breadcrumbForQuestIdController,
                placeholder: 'BreadcrumbForQuestId',
              ),
            ),
          ),
        ],
      ),
    ];

    final requirementRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '需要技能',
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.skillLine,
                controller: vm.requiredSkillIdController,
                placeholder: 'RequiredSkillID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要技能点数',
              child: FoxyNumberInput<int>(
                controller: vm.requiredSkillPointsController,
                placeholder: 'RequiredSkillPoints',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '最低声望阵营',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: vm.requiredMinRepFactionController,
                placeholder: 'RequiredMinRepFaction',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '最低声望值',
              child: FoxyNumberInput<int>(
                controller: vm.requiredMinRepValueController,
                placeholder: 'RequiredMinRepValue',
              ),
            ),
          ),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '最高声望阵营',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: vm.requiredMaxRepFactionController,
                placeholder: 'RequiredMaxRepFaction',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '最高声望值',
              child: FoxyNumberInput<int>(
                controller: vm.requiredMaxRepValueController,
                placeholder: 'RequiredMaxRepValue',
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final rewardRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '奖励邮件模板',
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.mailTemplate,
                controller: vm.rewardMailTemplateIdController,
                placeholder: 'RewardMailTemplateID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '邮件延迟(s)',
              child: FoxyNumberInput<int>(
                controller: vm.rewardMailDelayController,
                placeholder: 'RewardMailDelay',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '提供物品数量',
              child: FoxyNumberInput<int>(
                controller: vm.providedItemCountController,
                placeholder: 'ProvidedItemCount',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '特殊标志',
              child: FoxyFlagPicker(
                controller: vm.specialFlagsController,
                placeholder: 'SpecialFlags',
                flags: QuestFlags.questSpecialFlagOptions,
                title: '任务特殊标志',
              ),
            ),
          ),
        ],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(title: '基本信息', children: basicRows),
              FoxyFormSection(title: '任务链', children: chainRows),
              FoxyFormSection(title: '接取条件', children: requirementRows),
              FoxyFormSection(title: '奖励与特殊', children: rewardRows),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant QuestTemplateAddonView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.questId != widget.questId) {
      _initialize();
    }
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
      await viewModel.initSignals(linkKey: widget.questId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
