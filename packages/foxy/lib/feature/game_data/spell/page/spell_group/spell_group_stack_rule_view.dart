import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_group_stack_rule_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SpellGroupStackRuleView extends StatelessWidget {
  final SpellGroupStackRuleDetailViewModel viewModel;

  const SpellGroupStackRuleView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final groupIdInput = FoxyFormItem(
      label: '组编号',
      child: FoxyNumberInput<int>(
        placeholder: 'group_id',
        controller: viewModel.groupIdController,
      ),
    );
    final stackRuleInput = FoxyFormItem(
      label: '叠加规则',
      child: FoxyEnumPicker<int>(
        title: '叠加规则',
        controller: viewModel.stackRuleController,
        options: SpellEnums.spellGroupStackRuleOptions,
        placeholder: 'stack_rule',
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: '描述',
      child: FoxyStringInput(
        placeholder: 'description',
        controller: viewModel.descriptionController,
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
                    Expanded(child: groupIdInput),
                    Expanded(child: stackRuleInput),
                    Expanded(child: descriptionInput),
                    const Expanded(child: SizedBox()),
                  ],
                ),
                SignalBuilder(
                  builder: (context) {
                    if (viewModel.hasStackRule.value ||
                        viewModel.persistedKey.value == null) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      '该法术组当前未配置叠加规则（仅存在于 spell_group），点击保存后将写入 spell_group_stack_rules。',
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        color: FoxyTheme.colorsOf(context).mutedForeground,
                      ),
                    );
                  },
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
