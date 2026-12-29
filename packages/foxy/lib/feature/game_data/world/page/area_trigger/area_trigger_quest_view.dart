import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_quest_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class AreaTriggerQuestView extends StatefulWidget {
  final int triggerId;

  const AreaTriggerQuestView({super.key, required this.triggerId});

  @override
  State<AreaTriggerQuestView> createState() => _AreaTriggerQuestViewState();
}

class _AreaTriggerQuestViewState extends State<AreaTriggerQuestView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<AreaTriggerQuestLinkedDetailViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.id,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.idController,
                        placeholder: 'id',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.quest,
                      child: FoxyEntityPicker(
                        delegate: QuestEntityPickerDelegates.questTemplate,
                        controller: viewModel.questController,
                        placeholder: 'quest',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AreaTriggerQuestView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.triggerId != widget.triggerId && widget.triggerId > 0) {
      viewModel.setLinkKey(widget.triggerId);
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
    if (widget.triggerId > 0) {
      viewModel.initSignals(linkKey: widget.triggerId);
    }
  }
}
