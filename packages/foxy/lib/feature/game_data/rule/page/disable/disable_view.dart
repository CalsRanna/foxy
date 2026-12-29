import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class DisableView extends StatelessWidget {
  final DisableDetailViewModel viewModel;

  const DisableView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) {
          final sourceType = viewModel.selectedSourceType.value;
          final flagOptions = DisableConstants.flagsForSourceType(sourceType);
          return SingleChildScrollView(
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
                          label: context.t.modules.disable.fields.sourceType,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.disable.fields.sourceType,
                            controller: viewModel.sourceTypeController,
                            options: DisableConstants.sourceTypes,
                            placeholder: 'sourceType',
                          ),
                        ),
                        FoxyFormItem(
                          label: _entryLabel(context, sourceType),
                          child: _buildEntryField(sourceType),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.disable.fields.flags,
                          child: flagOptions.isNotEmpty
                              ? FoxyFlagPicker(
                                  title: context
                                      .t
                                      .modules
                                      .disable
                                      .titles
                                      .disableSign,
                                  controller:
                                      viewModel.flagsController.flagController,
                                  flags: flagOptions,
                                  placeholder: 'flags',
                                )
                              : FoxyNumberInput<int>(
                                  controller: viewModel
                                      .flagsController
                                      .numberController,
                                  placeholder: 'flags',
                                ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: sourceType == 0
                              ? context.t.modules.disable.fields.params0
                              : context.t.modules.disable.fields.params02,
                          child: FoxyStringInput(
                            controller: viewModel.params0Controller,
                            placeholder: 'params_0',
                          ),
                        ),
                        FoxyFormItem(
                          label: sourceType == 0
                              ? context.t.modules.disable.fields.params1
                              : context.t.modules.disable.fields.params12,
                          child: FoxyStringInput(
                            controller: viewModel.params1Controller,
                            placeholder: 'params_1',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.disable.fields.comment,
                          child: FoxyStringInput(
                            controller: viewModel.commentController,
                            placeholder: 'comment',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEntryField(int sourceType) {
    return switch (sourceType) {
      0 => FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      1 => FoxyEntityPicker(
        delegate: QuestEntityPickerDelegates.questTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      2 || 6 || 8 => FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.map,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      7 => FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.gameObjectTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      9 => FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.gameEvent,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      10 => FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      _ => FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    };
  }

  String _entryLabel(BuildContext context, int sourceType) =>
      switch (sourceType) {
        0 => context.t.modules.disable.fields.spellId,
        1 => context.t.modules.disable.fields.questId,
        2 || 6 || 8 => context.t.modules.disable.fields.mapId,
        3 => context.t.modules.disable.fields.fieldId,
        4 => context.t.modules.disable.fields.conditionsOfAchievementId,
        5 => context.t.modules.disable.fields.outdoorPvpId,
        7 => context.t.modules.disable.fields.gameObjectId,
        9 => context.t.modules.disable.fields.gameEventId,
        10 => context.t.modules.disable.fields.entry,
        _ => context.t.modules.disable.fields.objectiveId,
      };
}
