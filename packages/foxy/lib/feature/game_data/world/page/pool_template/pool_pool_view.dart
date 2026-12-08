import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/pool_pool_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_pool_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Child pools tab (`pool_pool`).
class PoolPoolView extends StatefulWidget {
  final int motherPool;

  const PoolPoolView({super.key, required this.motherPool});

  @override
  State<PoolPoolView> createState() => _PoolPoolViewState();
}

class _PoolPoolViewState extends State<PoolPoolView> with DialogErrorState {
  final viewModel = GetIt.instance.get<PoolPoolLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant PoolPoolView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motherPool != widget.motherPool && widget.motherPool > 0) {
      viewModel.setLinkKey(widget.motherPool);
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
    if (widget.motherPool > 0) {
      viewModel.initSignals(linkKey: widget.motherPool);
    }
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingMd,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '子刷新池',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.poolTemplate,
                  controller: viewModel.poolIdController,
                  placeholder: 'pool_id',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '父刷新池',
                child: FoxyNumberInput<int>(
                  controller: viewModel.motherPoolController,
                  placeholder: 'mother_pool',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '权重几率',
                child: FoxyNumberInput<double>(
                  controller: viewModel.chanceController,
                  placeholder: 'chance',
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
                label: '描述',
                child: FoxyStringInput(
                  controller: viewModel.descriptionController,
                  placeholder: 'description',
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
      table: FoxyDataTable<BriefPoolPoolEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '子刷新池',
            width: 120,
            cell: (_, item) => Text(item.poolId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '子池描述',
            width: 240,
            cell: (_, item) => Text(
              item.childPoolDescription.isEmpty
                  ? '-'
                  : item.childPoolDescription,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '权重几率',
            width: 120,
            cell: (_, item) =>
                Text(item.chance == 0 ? '均分 (0)' : item.chance.toString()),
          ),
          FoxyTableColumn.flex(
            label: '说明',
            cell: (_, item) => Text(
              item.description.isEmpty ? '-' : item.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

  Future<void> _destroy(PoolPoolKey key) async {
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

  Future<bool> _load(PoolPoolKey key) async {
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
        title: '新增子池成员',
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
        title: '编辑子池成员',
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
