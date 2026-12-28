import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class PlayerCreateInfoView extends StatelessWidget {
  final PlayerCreateInfoDetailViewModel viewModel;

  const PlayerCreateInfoView({super.key, required this.viewModel});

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
                      label: context.t.modules.playerCreateInfo.fields.race,
                      child: FoxyEnumPicker<int>(
                        title: context.t.modules.playerCreateInfo.fields.race,
                        controller: viewModel.raceController,
                        options: PlayerCreateInfoConstants.playerRaceOptions,
                        placeholder: 'race',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.playerCreateInfo.fields.labelClass,
                      child: FoxyEnumPicker<int>(
                        title: context
                            .t
                            .modules
                            .playerCreateInfo
                            .fields
                            .labelClass,
                        controller: viewModel.classController,
                        options: PlayerCreateInfoConstants.playerClassOptions,
                        placeholder: 'class',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.playerCreateInfo.fields.map,
                      child: FoxyEntityPicker(
                        placeholder: 'map',
                        controller: viewModel.mapController,
                        delegate:
                            ReferenceEntityPickerDelegates.playerCreateMap,
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.playerCreateInfo.fields.zone,
                      child: FoxyEntityPicker(
                        placeholder: 'zone',
                        controller: viewModel.zoneController,
                        delegate: WorldEntityPickerDelegates.areaTable,
                      ),
                    ),
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label:
                          context.t.modules.playerCreateInfo.fields.positionx,
                      child: FoxyNumberInput<double>(
                        placeholder: 'position_x',
                        controller: viewModel.positionXController,
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.playerCreateInfo.fields.positiony,
                      child: FoxyNumberInput<double>(
                        placeholder: 'position_y',
                        controller: viewModel.positionYController,
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.playerCreateInfo.fields.positionz,
                      child: FoxyNumberInput<double>(
                        placeholder: 'position_z',
                        controller: viewModel.positionZController,
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.playerCreateInfo.fields.orientation,
                      child: FoxyNumberInput<double>(
                        placeholder: 'orientation',
                        controller: viewModel.orientationController,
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
}
