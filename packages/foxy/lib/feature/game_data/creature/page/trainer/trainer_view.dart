import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/trainer_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class TrainerView extends StatelessWidget {
  final TrainerDetailViewModel viewModel;

  const TrainerView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'Id',
        controller: viewModel.idController,
      ),
    );
    final typeInput = FoxyFormItem(
      label: '类型',
      child: FoxyEnumPicker<int>(
        title: '训练师类型',
        controller: viewModel.typeController,
        options: TrainerConstants.trainerTypeOptions,
        placeholder: 'Type',
      ),
    );
    final requirementInput = _buildRequirementInput();
    final verifiedBuildInput = FoxyFormItem(
      label: '验证版本',
      child: FoxyNumberInput<int>(
        placeholder: 'VerifiedBuild',
        controller: viewModel.verifiedBuildController,
      ),
    );
    final greetingInput = FoxyFormItem(
      label: '问候语',
      child: SignalBuilder(
        builder: (_) => FoxyLocalePicker(
          entry: viewModel.persistedKey.value,
          controller: viewModel.greetingController,
          delegate: CreatureLocalePickerDelegates.trainerGreeting,
          placeholder: 'Greeting',
          title: '问候语',
        ),
      ),
    );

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
                    Expanded(child: idInput),
                    Expanded(child: typeInput),
                    Expanded(child: requirementInput),
                    Expanded(child: verifiedBuildInput),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: greetingInput),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementInput() {
    return ListenableBuilder(
      listenable: viewModel.typeController.controller,
      builder: (context, child) {
        final type = viewModel.typeController.collect();
        final label = TrainerConstants.requirementLabel(type);
        if (type == 0 || type == 3) {
          return FoxyFormItem(
            label: label,
            child: FoxyEnumPicker<int>(
              title: label,
              controller: viewModel.requirementController.enumController,
              options: TrainerConstants.trainerClassRequirementOptions,
              placeholder: 'Requirement',
            ),
          );
        }
        if (type == 1) {
          return FoxyFormItem(
            label: label,
            child: FoxyEnumPicker<int>(
              title: label,
              controller: viewModel.requirementController.enumController,
              options: TrainerConstants.trainerRaceRequirementOptions,
              placeholder: 'Requirement',
            ),
          );
        }
        if (type == 2) {
          return FoxyFormItem(
            label: label,
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              controller: viewModel.requirementController.numberController,
              placeholder: 'Requirement',
            ),
          );
        }
        return FoxyFormItem(
          label: label,
          child: FoxyNumberInput<int>(
            controller: viewModel.requirementController.numberController,
            placeholder: 'Requirement',
          ),
        );
      },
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
