import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/instance_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class InstanceTemplateView extends StatelessWidget {
  final InstanceTemplateDetailViewModel viewModel;

  const InstanceTemplateView({super.key, required this.viewModel});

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
                      label: '副本地图',
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.mapController,
                        placeholder: 'map',
                      ),
                    ),
                    FoxyFormItem(
                      label: '父地图',
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.parentController,
                        placeholder: 'parent',
                      ),
                    ),
                    FoxyFormItem(
                      label: '允许骑乘',
                      child: FoxyEnumPicker<int>(
                        title: '允许骑乘',
                        options: CreatureEnums.booleanOptions,
                        controller: viewModel.allowMountController,
                        placeholder: 'allowMount',
                      ),
                    ),
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '脚本',
                      child: FoxyStringInput(
                        controller: viewModel.scriptController,
                        placeholder: 'script',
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
