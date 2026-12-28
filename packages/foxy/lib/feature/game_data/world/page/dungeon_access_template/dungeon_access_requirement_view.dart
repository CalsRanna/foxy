import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_requirement_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

class DungeonAccessRequirementView extends StatefulWidget {
  final int dungeonAccessId;

  const DungeonAccessRequirementView({
    super.key,
    required this.dungeonAccessId,
  });

  @override
  State<DungeonAccessRequirementView> createState() =>
      _DungeonAccessRequirementViewState();
}

class _DungeonAccessRequirementViewState
    extends State<DungeonAccessRequirementView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<DungeonAccessRequirementLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant DungeonAccessRequirementView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dungeonAccessId != widget.dungeonAccessId &&
        widget.dungeonAccessId > 0) {
      viewModel.setLinkKey(widget.dungeonAccessId);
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
    if (widget.dungeonAccessId > 0) {
      viewModel.initSignals(linkKey: widget.dungeonAccessId);
    }
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: '准入模板',
              child: FoxyNumberInput<int>(
                controller: viewModel.dungeonAccessIdController,
                placeholder: 'dungeon_access_id',
              ),
            ),
            FoxyFormItem(
              label: '条件类型',
              child: FoxyEnumPicker<int>(
                title: '条件类型',
                options: DungeonAccessConstants.requirementTypes,
                controller: viewModel.requirementTypeController,
                placeholder: 'requirement_type',
              ),
            ),
            FoxyFormItem(
              label: '条件目标',
              fieldKey: 'requirement_id',
              child: ValueListenableBuilder<int?>(
                valueListenable: viewModel.requirementTypeController.controller,
                builder: (_, type, _) => switch (type) {
                  0 => FoxyEntityPicker(
                    delegate: WorldEntityPickerDelegates.achievement,
                    controller: viewModel.requirementIdController,
                    placeholder: 'requirement_id',
                  ),
                  1 => FoxyEntityPicker(
                    delegate: QuestEntityPickerDelegates.questTemplate,
                    controller: viewModel.requirementIdController,
                    placeholder: 'requirement_id',
                  ),
                  2 => FoxyEntityPicker(
                    delegate: ItemEntityPickerDelegates.itemTemplate,
                    controller: viewModel.requirementIdController,
                    placeholder: 'requirement_id',
                  ),
                  _ => FoxyNumberInput<int>(
                    controller: viewModel.requirementIdController,
                    placeholder: 'requirement_id',
                  ),
                },
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: '适用阵营',
              child: FoxyEnumPicker<int>(
                title: '适用阵营',
                options: DungeonAccessConstants.factions,
                controller: viewModel.factionController,
                placeholder: 'faction',
              ),
            ),
            FoxyFormItem(
              label: '优先级',
              child: FoxyNumberInput<int>(
                controller: viewModel.priorityController,
                placeholder: 'priority',
              ),
            ),
            FoxyFormItem(
              label: '仅检查队长',
              child: FoxyEnumPicker<int>(
                title: '仅检查队长',
                options: CreatureEnums.booleanOptions,
                controller: viewModel.leaderOnlyController,
                placeholder: 'leader_only',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: '提示文本',
              child: FoxyStringInput(
                controller: viewModel.requirementNoteController,
                placeholder: 'requirement_note',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: '备注',
              child: FoxyStringInput(
                controller: viewModel.commentController,
                placeholder: 'comment',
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
      table: FoxyDataTable<BriefDungeonAccessRequirementEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            width: 120,
            label: '条件类型',
            cell: (_, item) => Text(
              DungeonAccessConstants.requirementTypes[item.requirementType] ??
                  item.requirementType.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '目标编号',
            cell: (_, item) => Text(item.requirementId.toString()),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '适用阵营',
            cell: (_, item) => Text(
              DungeonAccessConstants.factions[item.faction] ??
                  item.faction.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '优先级',
            cell: (_, item) => Text(item.priority?.toString() ?? '-'),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '仅检查队长',
            cell: (_, item) => Text(
              CreatureEnums.booleanOptions[item.leaderOnly] ??
                  item.leaderOnly.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: '备注',
            cell: (_, item) =>
                Text(item.comment?.isNotEmpty == true ? item.comment! : '-'),
          ),
        ],
        onRowDoubleTap: (item) async {
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(item.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(DungeonAccessRequirementKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(DungeonAccessRequirementKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('创建失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: '新增准入条件',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog() {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: '编辑准入条件',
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
