import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_addon_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GameObjectAddonView extends StatelessWidget {
  final GameObjectAddonLinkedDetailViewModel viewModel;

  const GameObjectAddonView({super.key, required this.viewModel});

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
                      label: context.t.modules.gameObject.fields.guid,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.guidController,
                        placeholder: 'guid',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.invisibilityType,
                      child: FoxyEnumPicker<int>(
                        title: context
                            .t
                            .modules
                            .gameObject
                            .fields
                            .invisibilityType,
                        options: GameObjectConstants.invisibilityTypeOptions,
                        controller: viewModel.invisibilityTypeController,
                        placeholder: 'invisibilityType',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.invisibilityValue,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.invisibilityValueController,
                        placeholder: 'invisibilityValue',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.gameObject.titles.parentRotate,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.parentRotation0,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.parentRotation0Controller,
                        placeholder: 'parent_rotation0',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.parentRotation1,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.parentRotation1Controller,
                        placeholder: 'parent_rotation1',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.parentRotation2,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.parentRotation2Controller,
                        placeholder: 'parent_rotation2',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.gameObject.fields.parentRotation3,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.parentRotation3Controller,
                        placeholder: 'parent_rotation3',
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
