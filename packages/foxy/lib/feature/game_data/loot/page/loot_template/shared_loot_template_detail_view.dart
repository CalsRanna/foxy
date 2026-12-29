import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/model/loot_template_row.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_form.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Shared detail form view and list-column builder for the 4 standalone
/// `*_loot_template` modules (`creature`, `pickpocketing`, `skinning`,
/// `gameobject`).
class SharedLootTemplateDetailView extends StatelessWidget {
  final LootTemplateForm viewModel;

  const SharedLootTemplateDetailView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(builder: (_) => _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    final entryInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.entry,
      child: FoxyNumberInput<int>(
        placeholder: 'Entry',
        controller: viewModel.entryController,
      ),
    );
    final itemInput = FoxyFormItem(
      label: viewModel.hasReference.value
          ? context.t.modules.lootTemplate.fields.item
          : context.t.modules.lootTemplate.fields.lootItemId,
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
      label: context.t.modules.lootTemplate.fields.reference,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.referenceLoot,
        placeholder: 'Reference',
        controller: viewModel.referenceController,
      ),
    );
    final chanceInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.chance,
      child: FoxyNumberInput<double>(
        placeholder: 'Chance',
        controller: viewModel.chanceController,
      ),
    );
    final questRequiredInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.questRequired,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.lootTemplate.fields.questRequired,
        controller: viewModel.questRequiredController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'QuestRequired',
      ),
    );
    final lootModeInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.lootMode,
      child: FoxyFlagPicker(
        placeholder: 'LootMode',
        controller: viewModel.lootModeController,
        flags: CreatureFlags.lootModeFlagOptions,
        title: context.t.modules.lootTemplate.fields.lootMode,
      ),
    );
    final groupIdInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.groupId,
      child: FoxyNumberInput<int>(
        placeholder: 'GroupId',
        controller: viewModel.groupIdController,
      ),
    );
    final minCountInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.minCount,
      child: FoxyNumberInput<int>(
        placeholder: 'MinCount',
        controller: viewModel.minCountController,
      ),
    );
    final maxCountInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.maxCount,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxCount',
        controller: viewModel.maxCountController,
      ),
    );
    final commentInput = FoxyFormItem(
      label: context.t.modules.lootTemplate.fields.comment,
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
            title: context.t.common.basicInfo,
            children: [
              FoxyFormRow.detail(
                children: [entryInput, itemInput, referenceInput, chanceInput],
              ),
              FoxyFormRow.detail(
                children: [questRequiredInput, lootModeInput, groupIdInput],
              ),
              FoxyFormRow.detail(
                children: [minCountInput, maxCountInput, commentInput],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static List<FoxyTableColumn<LootTemplateRow<K>>>
  buildColumns<K extends Object>(BuildContext context) {
    return [
      FoxyTableColumn.fixed(
        label: context.t.modules.lootTemplate.columns.templateId,
        width: 120,
        cell: (_, row) => Text(row.entry.toString()),
      ),
      FoxyTableColumn.flex(
        label: context.t.modules.lootTemplate.columns.itemLineMarking,
        cell: (context, row) {
          if (row.reference > 0) {
            return Text(
              context.t.modules.lootTemplate.rQuoteFallingTemplate(
                '${row.reference}',
              ),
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
        label: context.t.modules.lootTemplate.columns.referenceTemplates,
        width: 120,
        cell: (_, row) =>
            Text(row.reference > 0 ? row.reference.toString() : '-'),
      ),
      FoxyTableColumn.fixed(
        label: context.t.modules.lootTemplate.columns.chance,
        width: 120,
        cell: (_, row) => Text('${row.chance.toStringAsFixed(2)}%'),
      ),
      FoxyTableColumn.fixed(
        label: context.t.modules.lootTemplate.columns.groupId,
        width: 120,
        cell: (_, row) => Text(row.groupId.toString()),
      ),
      FoxyTableColumn.fixed(
        label: context.t.modules.lootTemplate.columns.numberRange,
        width: 120,
        cell: (_, row) => Text('${row.minCount} - ${row.maxCount}'),
      ),
    ];
  }
}
