import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_request_items_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class QuestRequestItemsView extends StatefulWidget {
  final int questId;
  const QuestRequestItemsView({super.key, required this.questId});

  @override
  State<QuestRequestItemsView> createState() => _QuestRequestItemsViewState();
}

class _QuestRequestItemsViewState extends State<QuestRequestItemsView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<QuestRequestItemsLinkedDetailViewModel>();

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
            label: context.t.modules.questTemplate.fields.verifiedBuild,
            child: FoxyNumberInput<int>(
              controller: vm.verifiedBuildController,
              placeholder: 'VerifiedBuild',
            ),
          ),
        ],
      ),
    ];

    final emoteTextRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteOnComplete,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emoteOnCompleteController,
              placeholder: 'EmoteOnComplete',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteOnIncomplete,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emoteOnIncompleteController,
              placeholder: 'EmoteOnIncomplete',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.completionText,
            child: SignalBuilder(
              builder: (_) => FoxyLocalePicker(
                entry: vm.editingKey.value,
                controller: vm.completionTextController,
                delegate: QuestLocalePickerDelegates.questRequestItems,
                placeholder: 'CompletionText',
                title: context.t.modules.questTemplate.fields.completionText,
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
                title: context
                    .t
                    .modules
                    .questTemplate
                    .titles
                    .emotesAndCompletionText,
                children: emoteTextRows,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant QuestRequestItemsView oldWidget) {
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
