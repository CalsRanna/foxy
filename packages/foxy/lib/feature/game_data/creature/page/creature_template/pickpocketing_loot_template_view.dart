import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/pickpocketing_loot_template_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Pickpocketing loot tab
class PickpocketingLootTemplateView extends StatefulWidget {
  final int linkKey;

  const PickpocketingLootTemplateView({super.key, required this.linkKey});

  @override
  State<PickpocketingLootTemplateView> createState() =>
      _PickpocketingLootTemplateViewState();
}

class _PickpocketingLootTemplateViewState
    extends State<PickpocketingLootTemplateView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PickpocketingLootTemplateLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant PickpocketingLootTemplateView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.linkKey != widget.linkKey && widget.linkKey > 0) {
      viewModel.setLinkKey(widget.linkKey);
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.linkKey > 0) {
      viewModel.initSignals(linkKey: widget.linkKey);
    }
  }

  /// Dialog form (vertical layout)
  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.entry,
              child: FoxyNumberInput<int>(
                controller: viewModel.entryController,
                placeholder: 'Entry',
              ),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: viewModel.referenceController.controller,
              builder: (_, value, _) {
                final hasReference = (int.tryParse(value.text.trim()) ?? 0) > 0;
                return FoxyFormItem(
                  label: hasReference
                      ? context.t.modules.creatureTemplate.fields.item
                      : context.t.modules.creatureTemplate.fields.lootItemId,
                  child: hasReference
                      ? FoxyNumberInput<int>(
                          controller: viewModel.itemController,
                          placeholder: 'Item',
                        )
                      : FoxyEntityPicker(
                          delegate: ItemEntityPickerDelegates.itemTemplate,
                          controller: viewModel.itemController,
                          placeholder: 'Item',
                        ),
                );
              },
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.reference,
              child: FoxyEntityPicker(
                delegate: LootEntityPickerDelegates.referenceLoot,
                controller: viewModel.referenceController,
                placeholder: 'Reference',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.chance,
              child: FoxyNumberInput<double>(
                controller: viewModel.chanceController,
                placeholder: 'Chance',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.questRequired,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureTemplate.fields.questRequired,
                controller: viewModel.questRequiredController,
                options: CreatureEnums.booleanOptions,
                placeholder: 'QuestRequired',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.lootMode,
              child: FoxyFlagPicker(
                controller: viewModel.lootModeController,
                flags: CreatureFlags.lootModeFlagOptions,
                title: context.t.modules.creatureTemplate.fields.lootMode,
                placeholder: 'LootMode',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.groupId,
              child: FoxyNumberInput<int>(
                controller: viewModel.groupIdController,
                placeholder: 'GroupId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.minCount,
              child: FoxyNumberInput<int>(
                controller: viewModel.minCountController,
                placeholder: 'MinCount',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.maxCount,
              child: FoxyNumberInput<int>(
                controller: viewModel.maxCountController,
                placeholder: 'MaxCount',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.comment,
              child: FoxyStringInput(
                controller: viewModel.commentController,
                placeholder: 'Comment',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefPickpocketingLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.itemId,
            width: 120,
            cell: (_, loot) => Text(
              loot.reference != 0 ? '${loot.item} (R)' : loot.item.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.itemName,
            cell: (context, loot) {
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                loot.itemQuality,
              );
              return loot.reference != 0
                  ? Text(
                      context.t.modules.creatureTemplate.quoteDropTemplate(
                        '${loot.reference}',
                      ),
                      style: TextStyle(
                        color: FoxyTheme.colorsOf(context).mutedForeground,
                      ),
                    )
                  : FoxyIconText(
                      iconPath: loot.itemIcon,
                      name: loot.displayName,
                      nameColor: qualityColor,
                    );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.chance,
            width: 120,
            cell: (_, loot) => Text('${loot.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.count,
            width: 120,
            cell: (_, loot) => Text('${loot.minCount}-${loot.maxCount}'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.quest,
            width: 120,
            cell: (_, loot) => Text(
              loot.questRequired
                  ? context.t.modules.creatureTemplate.yes
                  : context.t.modules.creatureTemplate.no,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.group,
            width: 120,
            cell: (_, loot) => Text(loot.groupId.toString()),
          ),
        ],
        onRowDoubleTap: (loot) async {
          viewModel.selectedKey.value = loot.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (loot, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = loot.key;
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () {
              viewModel.selectedKey.value = loot.key;
              _destroy(viewModel.selectedKey.value!);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(PickpocketingLootTemplateKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PickpocketingLootTemplateKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
        );
      }
      return false;
    }
  }

  /// Shows the add dialog
  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.createFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.addDrop,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  /// Shows the edit dialog
  void _showEditDialog() {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.editFall,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(),
      ),
    );
  }
}
