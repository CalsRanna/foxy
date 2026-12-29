import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_details_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Quest accept emotes and delays sub-tab (`quest_details`).
class QuestDetailsView extends StatefulWidget {
  final int questId;

  const QuestDetailsView({super.key, required this.questId});

  @override
  State<QuestDetailsView> createState() => _QuestDetailsViewState();
}

class _QuestDetailsViewState extends State<QuestDetailsView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<QuestDetailsLinkedDetailViewModel>();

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

    final emoteRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emote1,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emote1Controller,
              placeholder: 'Emote1',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteDelay1,
            child: FoxyNumberInput<int>(
              controller: vm.emoteDelay1Controller,
              placeholder: 'EmoteDelay1',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emote2,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emote2Controller,
              placeholder: 'Emote2',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteDelay2,
            child: FoxyNumberInput<int>(
              controller: vm.emoteDelay2Controller,
              placeholder: 'EmoteDelay2',
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emote3,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emote3Controller,
              placeholder: 'Emote3',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteDelay3,
            child: FoxyNumberInput<int>(
              controller: vm.emoteDelay3Controller,
              placeholder: 'EmoteDelay3',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emote4,
            child: FoxyEntityPicker(
              delegate: DialogueEntityPickerDelegates.dbcEmote,
              controller: vm.emote4Controller,
              placeholder: 'Emote4',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.emoteDelay4,
            child: FoxyNumberInput<int>(
              controller: vm.emoteDelay4Controller,
              placeholder: 'EmoteDelay4',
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
        builder: (_) {
          viewModel.entity.value;
          return SingleChildScrollView(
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
                  title: context.t.modules.questTemplate.titles.offerEmotes,
                  children: emoteRows,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void didUpdateWidget(covariant QuestDetailsView oldWidget) {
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
