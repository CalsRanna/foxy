import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    final basicRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemEntry,
            child: FoxyNumberInput<int>(
              controller: vm.idController,
              placeholder: 'ID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.maxLevel,
            child: FoxyNumberInput<int>(
              controller: vm.maxLevelController,
              placeholder: 'MaxLevel',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.allowableClasses,
            child: FoxyFlagPicker(
              controller: vm.allowableClassesController,
              placeholder: 'AllowableClasses',
              flags: ItemFlags.allowableClassOptions,
              title: context.t.modules.questTemplate.fields.allowableClasses,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.sourceSpellID,
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              controller: vm.sourceSpellIdController,
              placeholder: 'SourceSpellID',
            ),
          ),
        ],
      ),
    ];

    final chainRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.prevQuestID,
            child: FoxyNumberInput<int>(
              controller: vm.prevQuestIdController,
              placeholder: 'PrevQuestID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.nextQuestID,
            child: FoxyEntityPicker(
              delegate: QuestEntityPickerDelegates.questTemplate,
              controller: vm.nextQuestIdController,
              placeholder: 'NextQuestID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.exclusiveGroup,
            child: FoxyNumberInput<int>(
              controller: vm.exclusiveGroupController,
              placeholder: 'ExclusiveGroup',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.breadcrumbForQuestId,
            child: FoxyEntityPicker(
              delegate: QuestEntityPickerDelegates.questTemplate,
              controller: vm.breadcrumbForQuestIdController,
              placeholder: 'BreadcrumbForQuestId',
            ),
          ),
        ],
      ),
    ];

    final requirementRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredSkillID,
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.skillLine,
              controller: vm.requiredSkillIdController,
              placeholder: 'RequiredSkillID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredSkillPoints,
            child: FoxyNumberInput<int>(
              controller: vm.requiredSkillPointsController,
              placeholder: 'RequiredSkillPoints',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredMinRepFaction,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              controller: vm.requiredMinRepFactionController,
              placeholder: 'RequiredMinRepFaction',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredMinRepValue,
            child: FoxyNumberInput<int>(
              controller: vm.requiredMinRepValueController,
              placeholder: 'RequiredMinRepValue',
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredMaxRepFaction,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              controller: vm.requiredMaxRepFactionController,
              placeholder: 'RequiredMaxRepFaction',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredMaxRepValue,
            child: FoxyNumberInput<int>(
              controller: vm.requiredMaxRepValueController,
              placeholder: 'RequiredMaxRepValue',
            ),
          ),
        ],
      ),
    ];

    final rewardRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardMailTemplateID,
            child: FoxyEntityPicker(
              delegate: ReferenceEntityPickerDelegates.mailTemplate,
              controller: vm.rewardMailTemplateIdController,
              placeholder: 'RewardMailTemplateID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardMailDelay,
            child: FoxyNumberInput<int>(
              controller: vm.rewardMailDelayController,
              placeholder: 'RewardMailDelay',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.providedItemCount,
            child: FoxyNumberInput<int>(
              controller: vm.providedItemCountController,
              placeholder: 'ProvidedItemCount',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.specialFlags,
            child: FoxyFlagPicker(
              controller: vm.specialFlagsController,
              placeholder: 'SpecialFlags',
              flags: QuestFlags.questSpecialFlagOptions,
              title: context.t.modules.questTemplate.titles.taskSpecialMarks,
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
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: context.t.common.basicInfo,
                children: basicRows,
              ),
              FoxyFormSection(
                title: context.t.modules.questTemplate.titles.missionChain,
                children: chainRows,
              ),
              FoxyFormSection(
                title: context.t.modules.questTemplate.titles.accessConditions,
                children: requirementRows,
              ),
              FoxyFormSection(
                title: context
                    .t
                    .modules
                    .questTemplate
                    .titles
                    .rewardsAndSpecialFlags,
                children: rewardRows,
              ),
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
