import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Creature-template addon tab
class CreatureTemplateAddonView extends StatelessWidget {
  final CreatureTemplateAddonLinkedDetailViewModel viewModel;

  const CreatureTemplateAddonView({super.key, required this.viewModel});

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
                title: context.t.common.basicInfo,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .addonCreatureId,
                        child: FoxyNumberInput<int>(
                          controller: viewModel.entryController,
                          placeholder: 'entry',
                        ),
                      ),
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.pathId,
                        child: FoxyEntityPicker(
                          delegate: CreatureEntityPickerDelegates.waypointData,
                          controller: viewModel.pathIdController,
                          placeholder: 'path_id',
                        ),
                      ),
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.mount,
                        child: FoxyEntityPicker(
                          delegate:
                              CreatureEntityPickerDelegates.creatureDisplayInfo,
                          controller: viewModel.mountController,
                          placeholder: 'mount',
                        ),
                      ),
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.emote,
                        child: FoxyEntityPicker(
                          delegate: DialogueEntityPickerDelegates.dbcEmote,
                          controller: viewModel.emoteController,
                          placeholder: 'emote',
                        ),
                      ),
                    ],
                  ),
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .visibilityDistanceType,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .visibilityDistanceType,
                          controller:
                              viewModel.visibilityDistanceTypeController,
                          options: CreatureEnums.visibilityDistanceTypeOptions,
                          placeholder: 'visibilityDistanceType',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              FoxyFormSection(
                title: context.t.modules.creatureTemplate.titles.overwriteData,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.bytes1,
                        child: FoxyNumberInput<int>(
                          controller: viewModel.bytes1Controller,
                          placeholder: 'bytes1',
                        ),
                      ),
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.bytes2,
                        child: FoxyNumberInput<int>(
                          controller: viewModel.bytes2Controller,
                          placeholder: 'bytes2',
                        ),
                      ),
                      FoxyFormItem(
                        label: context.t.modules.creatureTemplate.fields.auras,
                        child: FoxyStringInput(
                          controller: viewModel.aurasController,
                          placeholder: 'auras',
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
}
