import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class MailLootTemplateView extends StatelessWidget {
  final MailLootTemplateDetailViewModel viewModel;

  const MailLootTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SignalBuilder(builder: (_) => _buildBody()),
    );
  }

  Widget _buildBody() {
    final entryInput = FoxyFormItem(
      label: '邮件模板 ID',
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.mailTemplate,
        placeholder: 'Entry',
        controller: viewModel.entryController,
      ),
    );
    final itemInput = FoxyFormItem(
      label: viewModel.hasReference.value ? '引用行标识' : '掉落物品',
      child: viewModel.hasReference.value
          ? FoxyNumberInput<int>(
              placeholder: 'Item',
              controller: viewModel.itemController,
            )
          : FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              controller: viewModel.itemController,
              placeholder: 'Item',
            ),
    );
    final referenceInput = FoxyFormItem(
      label: '引用模板 ID',
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.referenceLoot,
        placeholder: 'Reference',
        controller: viewModel.referenceController,
      ),
    );
    final chanceInput = FoxyFormItem(
      label: '掉落几率(%)',
      child: FoxyNumberInput<double>(
        placeholder: 'Chance',
        controller: viewModel.chanceController,
      ),
    );
    final questRequiredInput = FoxyFormItem(
      label: '需要任务',
      child: FoxyEnumPicker<int>(
        title: '需要任务',
        controller: viewModel.questRequiredController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'QuestRequired',
      ),
    );
    final lootModeInput = FoxyFormItem(
      label: '掉落模式',
      child: FoxyFlagPicker(
        placeholder: 'LootMode',
        controller: viewModel.lootModeController,
        flags: CreatureFlags.lootModeFlagOptions,
        title: '掉落模式',
      ),
    );
    final groupIdInput = FoxyFormItem(
      label: '组 ID',
      child: FoxyNumberInput<int>(
        placeholder: 'GroupId',
        controller: viewModel.groupIdController,
      ),
    );
    final minCountInput = FoxyFormItem(
      label: '最小数量',
      child: FoxyNumberInput<int>(
        placeholder: 'MinCount',
        controller: viewModel.minCountController,
      ),
    );
    final maxCountInput = FoxyFormItem(
      label: '最大数量',
      child: FoxyNumberInput<int>(
        placeholder: 'MaxCount',
        controller: viewModel.maxCountController,
      ),
    );
    final commentInput = FoxyFormItem(
      label: '备注',
      child: FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: 'Comment',
      ),
    );

    return SingleChildScrollView(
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
                  Expanded(child: entryInput),
                  Expanded(child: itemInput),
                  Expanded(child: referenceInput),
                  Expanded(child: chanceInput),
                ],
              ),
              Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  Expanded(child: questRequiredInput),
                  Expanded(child: lootModeInput),
                  Expanded(child: groupIdInput),
                  const Expanded(child: SizedBox()),
                ],
              ),
              Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  Expanded(child: minCountInput),
                  Expanded(child: maxCountInput),
                  Expanded(child: commentInput),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ],
          ),
        ],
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
