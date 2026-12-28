import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/instance_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context.t.modules.instanceTemplate.fields.map,
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.mapController,
                        placeholder: 'map',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.instanceTemplate.fields.parent,
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.parentController,
                        placeholder: 'parent',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.instanceTemplate.fields.allowMount,
                      child: FoxyEnumPicker<int>(
                        title: context
                            .t
                            .modules
                            .instanceTemplate
                            .fields
                            .allowMount,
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
                      label: context.t.modules.instanceTemplate.fields.script,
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
