import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_quest_item_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_quest_item_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Quest-item tab
class CreatureQuestItemView extends StatefulWidget {
  final int creatureId;

  const CreatureQuestItemView({super.key, required this.creatureId});

  @override
  State<CreatureQuestItemView> createState() => _CreatureQuestItemViewState();
}

class _CreatureQuestItemViewState extends State<CreatureQuestItemView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureQuestItemLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return _buildTable();
      },
    );
  }

  @override
  void didUpdateWidget(covariant CreatureQuestItemView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
      viewModel.setLinkKey(widget.creatureId);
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
    viewModel.initSignals(linkKey: widget.creatureId);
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
              label: context.t.modules.creatureTemplate.fields.creatureEntry,
              child: FoxyNumberInput<int>(
                controller: viewModel.creatureEntryController,
                placeholder: 'CreatureEntry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.idx,
              child: FoxyNumberInput<int>(
                controller: viewModel.idxController,
                placeholder: 'Idx',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.itemId,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
                controller: viewModel.itemIdController,
                placeholder: 'ItemId',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: viewModel.verifiedBuildController,
                placeholder: 'VerifiedBuild',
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
      table: FoxyDataTable<BriefCreatureQuestItemEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.labelIndex,
            width: 120,
            cell: (_, questItem) => Text(questItem.idx.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.itemName,
            cell: (context, questItem) => FoxyIconText(
              iconPath: questItem.itemIcon,
              name: questItem.displayName,
              nameColor: FoxyTheme.itemQualityColorOf(
                context,
                questItem.itemQuality,
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.build,
            width: 120,
            cell: (_, questItem) => Text(questItem.verifiedBuild.toString()),
          ),
        ],
        onRowDoubleTap: (questItem) async {
          viewModel.selectedKey.value = questItem.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (questItem, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = questItem.key;
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () {
              viewModel.selectedKey.value = questItem.key;
              _copy(viewModel.selectedKey.value!);
            },
            onDelete: () {
              viewModel.selectedKey.value = questItem.key;
              _destroy(viewModel.selectedKey.value!);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureQuestItemKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(CreatureQuestItemKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(CreatureQuestItemKey key) async {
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
        title: context.t.modules.creatureTemplate.titles.newTaskItems,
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
  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.editTaskItems,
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
