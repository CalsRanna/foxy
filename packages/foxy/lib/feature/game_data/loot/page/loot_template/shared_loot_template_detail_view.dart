import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_detail_view_model.dart';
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

/// Shared detail form view and list-column builder for the 4 standalone
/// `*_loot_template` modules (`creature`, `pickpocketing`, `skinning`,
/// `gameobject`).
class SharedLootTemplateDetailView extends StatelessWidget {
  final SharedLootDetailViewModel viewModel;

  const SharedLootTemplateDetailView({super.key, required this.viewModel});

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
      label: '掉落模板 ID',
      child: FoxyNumberInput<int>(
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

  static List<FoxyTableColumn<SharedLootBriefRow>> buildColumns() {
    return [
      FoxyTableColumn.fixed(
        label: '模板 ID',
        width: 120,
        cell: (_, row) => Text(row.entry.toString()),
      ),
      FoxyTableColumn.flex(
        label: '物品/行标识',
        cell: (context, row) {
          if (row.reference > 0) {
            return Text(
              '(R) 引用掉落模板 #${row.reference}',
              style: TextStyle(
                color: FoxyTheme.colorsOf(context).mutedForeground,
              ),
            );
          }
          final color = FoxyTheme.itemQualityColorOf(context, row.itemQuality);
          if (row.displayName.isEmpty) {
            return Text(row.item.toString(), style: TextStyle(color: color));
          }
          return FoxyIconText(
            iconPath: row.itemIcon,
            name: '${row.displayName} (${row.item})',
            nameColor: color,
          );
        },
      ),
      FoxyTableColumn.fixed(
        label: '引用模板',
        width: 120,
        cell: (_, row) =>
            Text(row.reference > 0 ? row.reference.toString() : '-'),
      ),
      FoxyTableColumn.fixed(
        label: '几率',
        width: 120,
        cell: (_, row) => Text('${row.chance.toStringAsFixed(2)}%'),
      ),
      FoxyTableColumn.fixed(
        label: '组 ID',
        width: 120,
        cell: (_, row) => Text(row.groupId.toString()),
      ),
      FoxyTableColumn.fixed(
        label: '数量范围',
        width: 120,
        cell: (_, row) => Text('${row.minCount} - ${row.maxCount}'),
      ),
    ];
  }
}
