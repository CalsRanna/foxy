import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_tele_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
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
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(
                      child: FoxyFormItem(
                        label: '编号',
                        child: FoxyNumberInput<int>(
                          controller: viewModel.idController,
                          placeholder: 'id',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '名称',
                        child: FoxyStringInput(
                          controller: viewModel.nameController,
                          placeholder: 'name',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '地图',
                        child: FoxyEntityPicker(
                          delegate: ReferenceEntityPickerDelegates.map,
                          controller: viewModel.mapController,
                          placeholder: 'map',
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '目标坐标',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(
                      child: FoxyFormItem(
                        label: 'X 坐标',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.positionXController,
                          placeholder: 'position_x',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: 'Y 坐标',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.positionYController,
                          placeholder: 'position_y',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: 'Z 坐标',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.positionZController,
                          placeholder: 'position_z',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '朝向',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.orientationController,
                          placeholder: 'orientation',
                        ),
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
