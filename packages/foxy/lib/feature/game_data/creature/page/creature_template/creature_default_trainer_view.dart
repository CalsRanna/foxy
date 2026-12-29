import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_default_trainer_linked_detail_view_model.dart';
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

/// Default trainer binding tab (`creature_default_trainer`).
class CreatureDefaultTrainerView extends StatefulWidget {
  final int creatureId;

  const CreatureDefaultTrainerView({super.key, required this.creatureId});

  @override
  State<CreatureDefaultTrainerView> createState() =>
      _CreatureDefaultTrainerViewState();
}

class _CreatureDefaultTrainerViewState extends State<CreatureDefaultTrainerView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureDefaultTrainerLinkedDetailViewModel>();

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
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: context
                    .t
                    .modules
                    .creatureTemplate
                    .titles
                    .defaultTrainerBinding,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .creatureId,
                        child: FoxyNumberInput<int>(
                          controller: viewModel.creatureIdController,
                          placeholder: 'CreatureId',
                        ),
                      ),
                      FoxyFormItem(
                        label:
                            context.t.modules.creatureTemplate.fields.trainerId,
                        child: FoxyEntityPicker(
                          delegate: CreatureEntityPickerDelegates.trainer,
                          controller: viewModel.trainerIdController,
                          placeholder: 'TrainerId',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant CreatureDefaultTrainerView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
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
      await viewModel.initSignals(linkKey: widget.creatureId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
