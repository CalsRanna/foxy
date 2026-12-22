import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_npc_vendor_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// World event vendor items tab (`game_event_npc_vendor`).
class GameEventNpcVendorView extends StatefulWidget {
  final int eventEntry;

  const GameEventNpcVendorView({super.key, required this.eventEntry});

  @override
  State<GameEventNpcVendorView> createState() => _GameEventNpcVendorViewState();
}

class _GameEventNpcVendorViewState extends State<GameEventNpcVendorView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameEventNpcVendorLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant GameEventNpcVendorView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.eventEntry != widget.eventEntry && widget.eventEntry > 0) {
      viewModel.setLinkKey(widget.eventEntry);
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
    if (widget.eventEntry > 0) {
      viewModel.initSignals(linkKey: widget.eventEntry);
    }
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '事件编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.eventEntryController,
                  placeholder: 'eventEntry',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '商人 GUID',
                child: FoxyEntityPicker(
                  delegate: CreatureEntityPickerDelegates.creature,
                  controller: viewModel.guidController,
                  placeholder: 'guid',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '槽位',
                child: FoxyNumberInput<int>(
                  controller: viewModel.slotController,
                  placeholder: 'slot',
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
                label: '出售物品',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemTemplate,
                  controller: viewModel.itemController,
                  placeholder: 'item',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最大库存',
                child: FoxyNumberInput<int>(
                  controller: viewModel.maxcountController,
                  placeholder: 'maxcount',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '补货秒数',
                child: FoxyNumberInput<int>(
                  controller: viewModel.incrtimeController,
                  placeholder: 'incrtime',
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
                label: '扩展价格',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemExtendedCost,
                  controller: viewModel.extendedCostController,
                  placeholder: 'ExtendedCost',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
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
      table: FoxyDataTable<BriefGameEventNpcVendorEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '商人 GUID',
            width: 120,
            cell: (_, item) => Text(item.guid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '商人名称',
            width: 180,
            cell: (_, item) => Text(
              item.creatureId > 0
                  ? (item.creatureName.isNotEmpty
                        ? '${item.creatureName} (#${item.creatureId})'
                        : '#${item.creatureId}')
                  : '-',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: '物品',
            cell: (_, item) => Text(
              item.itemName.isNotEmpty
                  ? '${item.itemName} (#${item.item})'
                  : '#${item.item}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '最大库存',
            width: 120,
            cell: (_, item) =>
                Text(item.maxcount == 0 ? '无限' : item.maxcount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '扩展价格',
            width: 120,
            cell: (_, item) => Text(
              item.extendedCost == 0 ? '-' : item.extendedCost.toString(),
            ),
          ),
        ],
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          viewModel.selectedKey.value = item.key;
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

  Future<void> _destroy(GameEventNpcVendorKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<bool> _load(GameEventNpcVendorKey key) async {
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
        title: '新增节日商品',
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
        title: '编辑节日商品',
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
