import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Main form view for standalone `npc_vendor` detail page.
class NpcVendorDetailView extends StatelessWidget {
  final NpcVendorDetailViewModel viewModel;

  const NpcVendorDetailView({super.key, required this.viewModel});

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
          children: [_buildBasicSection()],
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '生物模板 ID',
                child: FoxyEntityPicker(
                  delegate: CreatureEntityPickerDelegates.creatureTemplate,
                  controller: viewModel.entryController,
                  placeholder: 'entry',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '商品排序',
                child: FoxyNumberInput<int>(
                  controller: viewModel.slotController,
                  placeholder: 'slot',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '物品',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemTemplate,
                  controller: viewModel.itemController,
                  placeholder: 'item',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '库存上限',
                child: FoxyNumberInput<int>(
                  controller: viewModel.maxcountController,
                  placeholder: 'maxcount',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '补货间隔(s)',
                child: FoxyNumberInput<int>(
                  controller: viewModel.incrtimeController,
                  placeholder: 'incrtime',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '购买条件 ID',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemExtendedCost,
                  controller: viewModel.extendedCostController,
                  placeholder: 'ExtendedCost',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: viewModel.verifiedBuildController,
                  placeholder: 'VerifiedBuild',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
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
