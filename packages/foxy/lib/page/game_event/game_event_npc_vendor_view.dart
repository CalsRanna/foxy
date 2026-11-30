import 'package:flutter/material.dart';
import 'package:foxy/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/game_event_npc_vendor_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: DialogUtil.width),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Row(
            spacing: 8,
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
                  child: FoxyNumberInput<int>(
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
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '出售物品',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.itemTemplate,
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
            spacing: 8,
            children: [
              Expanded(
                child: FoxyFormItem(
                  label: '扩展价格',
                  child: FoxyEntityPicker(
                    delegate: FoxyEntityPickerDelegates.itemExtendedCost,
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
      ),
    );
  }

  Widget _buildTable() {
    final toolbar = Row(
      children: [
        ShadButton(onPressed: _showCreateDialog, child: const Text('新增')),
        const Spacer(),
        FoxyPagination(
          page: viewModel.page.value,
          pageSize: 50,
          total: viewModel.total.value,
          onChange: viewModel.paginate,
        ),
      ],
    );
    final items = viewModel.items.value;
    final table = FoxyDataTable<BriefGameEventNpcVendorEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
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
              Text(item.maxcount == 0 ? '无限 (0)' : item.maxcount.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '扩展价格',
          width: 120,
          cell: (_, item) =>
              Text(item.extendedCost == 0 ? '-' : item.extendedCost.toString()),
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
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () async {
                if (!await _load(item.key)) return;
                if (!mounted) return;
                _showEditDialog();
              },
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () => _destroy(item.key),
              child: const Text('删除'),
            ),
          ],
        );
      },
    );
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(spacing: 16, children: [toolbar, table]),
    );
  }

  Future<void> _destroy(GameEventNpcVendorKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要移除商人 #${key.guid} 的节日物品 #${key.item} 吗？此操作不可撤销。',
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
        description: '为事件期间的指定商人添加限定出售物品',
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
        description: '编辑节日商人限定物品配置',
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
