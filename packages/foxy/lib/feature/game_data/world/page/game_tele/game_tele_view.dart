import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_tele_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GameTeleView extends StatelessWidget {
  final GameTeleDetailViewModel viewModel;

  const GameTeleView({super.key, required this.viewModel});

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
                      label: context.t.modules.gameTele.fields.id,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.idController,
                        placeholder: 'id',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.name,
                      child: FoxyStringInput(
                        controller: viewModel.nameController,
                        placeholder: 'name',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.map,
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.mapController,
                        placeholder: 'map',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.gameTele.titles.targetCoordinates,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.positionX,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.positionXController,
                        placeholder: 'position_x',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.positionY,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.positionYController,
                        placeholder: 'position_y',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.positionZ,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.positionZController,
                        placeholder: 'position_z',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.gameTele.fields.orientation,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.orientationController,
                        placeholder: 'orientation',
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
