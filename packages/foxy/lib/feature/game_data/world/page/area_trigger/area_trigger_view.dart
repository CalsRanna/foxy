import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

class AreaTriggerView extends StatelessWidget {
  final AreaTriggerDetailViewModel viewModel;

  const AreaTriggerView({super.key, required this.viewModel});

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
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '编号',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.entryController,
                        placeholder: 'entry',
                      ),
                    ),
                    FoxyFormItem(
                      label: '地图',
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.mapController,
                        placeholder: 'map',
                      ),
                    ),
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: 'X 坐标',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.xController,
                        placeholder: 'x',
                      ),
                    ),
                    FoxyFormItem(
                      label: 'Y 坐标',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.yController,
                        placeholder: 'y',
                      ),
                    ),
                    FoxyFormItem(
                      label: 'Z 坐标',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.zController,
                        placeholder: 'z',
                      ),
                    ),
                    FoxyFormItem(
                      label: '朝向',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.orientationController,
                        placeholder: 'orientation',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '触发范围',
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '半径',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.radiusController,
                        placeholder: 'radius',
                      ),
                    ),
                    FoxyFormItem(
                      label: '长度',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.lengthController,
                        placeholder: 'length',
                      ),
                    ),
                    FoxyFormItem(
                      label: '宽度',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.widthController,
                        placeholder: 'width',
                      ),
                    ),
                    FoxyFormItem(
                      label: '高度',
                      child: FoxyNumberInput<double>(
                        controller: viewModel.heightController,
                        placeholder: 'height',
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
