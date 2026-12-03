import 'package:flutter/material.dart';
import 'package:foxy/model/shared_loot_kind.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/shared_loot_global_list_view_model.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';

/// Shared dialog form and table column builder for the 4 global
/// `*_loot_template` lookup pages.
class SharedLootTemplateDialogForm extends StatelessWidget {
  final SharedLootGlobalListViewModel viewModel;

  const SharedLootTemplateDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxySpacing.md,
      children: [
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '掉落模板 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.entryController,
                  placeholder: 'Entry',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '物品 ID',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.itemTemplate,
                  controller: viewModel.itemController,
                  placeholder: 'Item',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联模板 ID',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.referenceLoot,
                  controller: viewModel.referenceController,
                  placeholder: 'Reference',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '掉落几率',
                child: FoxyNumberInput<double>(
                  controller: viewModel.chanceController,
                  placeholder: 'Chance',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需要任务',
                child: FoxyEnumPicker<int>(
                  title: '需要任务',
                  controller: viewModel.questRequiredController,
                  options: CreatureEnums.booleanOptions,
                  placeholder: 'QuestRequired',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '掉落模式',
                child: FoxyFlagPicker(
                  title: '掉落模式',
                  controller: viewModel.lootModeController,
                  flags: CreatureFlags.lootModeFlagOptions,
                  placeholder: 'LootMode',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '组 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.groupIdController,
                  placeholder: 'GroupId',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最小数量',
                child: FoxyNumberInput<int>(
                  controller: viewModel.minCountController,
                  placeholder: 'MinCount',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最大数量',
                child: FoxyNumberInput<int>(
                  controller: viewModel.maxCountController,
                  placeholder: 'MaxCount',
                ),
              ),
            ),
          ],
        ),
        FoxyFormItem(
          label: '备注',
          child: FoxyStringInput(
            controller: viewModel.commentController,
            placeholder: 'Comment',
          ),
        ),
      ],
    );
  }

  static List<FoxyTableColumn<SharedLootBriefRow>> buildColumns() {
    return [
      FoxyTableColumn.fixed(
        label: '模板 ID',
        width: 120,
        mono: true,
        cell: (_, row) => Text(row.entry.toString()),
      ),
      FoxyTableColumn.flex(
        label: '物品/行标识',
        cell: (context, row) {
          final color = ItemQualityColor.ofContext(context, row.itemQuality);
          if (row.reference != 0 || row.displayName.isEmpty) {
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
        label: '关联模板',
        width: 120,
        mono: true,
        cell: (_, row) =>
            Text(row.reference > 0 ? row.reference.toString() : '-'),
      ),
      FoxyTableColumn.fixed(
        label: '掉率(%)',
        width: 120,
        mono: true,
        cell: (_, row) => Text(row.chance.toString()),
      ),
      FoxyTableColumn.fixed(
        label: '组 ID',
        width: 120,
        mono: true,
        cell: (_, row) => Text(row.groupId.toString()),
      ),
      FoxyTableColumn.fixed(
        label: '数量范围',
        width: 120,
        mono: true,
        cell: (_, row) => Text('${row.minCount} ~ ${row.maxCount}'),
      ),
    ];
  }
}
