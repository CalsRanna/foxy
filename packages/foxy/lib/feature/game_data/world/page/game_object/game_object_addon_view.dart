import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_addon_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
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
      onSave: () => _persist(context),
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
                        label: 'GUID',
                        child: FoxyNumberInput<int>(
                          controller: viewModel.guidController,
                          placeholder: 'guid',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '隐形类型',
                        child: FoxyEnumPicker<int>(
                          title: '隐形类型',
                          options: GameObjectConstants.invisibilityTypeOptions,
                          controller: viewModel.invisibilityTypeController,
                          placeholder: 'invisibilityType',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '隐形值',
                        child: FoxyNumberInput<int>(
                          controller: viewModel.invisibilityValueController,
                          placeholder: 'invisibilityValue',
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '父级旋转',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(
                      child: FoxyFormItem(
                        label: '旋转 X',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.parentRotation0Controller,
                          placeholder: 'parent_rotation0',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '旋转 Y',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.parentRotation1Controller,
                          placeholder: 'parent_rotation1',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '旋转 Z',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.parentRotation2Controller,
                          placeholder: 'parent_rotation2',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '旋转 W',
                        child: FoxyNumberInput<double>(
                          controller: viewModel.parentRotation3Controller,
                          placeholder: 'parent_rotation3',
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

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
