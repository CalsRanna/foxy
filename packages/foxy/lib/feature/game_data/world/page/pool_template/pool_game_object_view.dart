import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/entity/pool_game_object_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_game_object_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Pool GameObject spawn members tab (`pool_gameobject`).
class PoolGameObjectView extends StatefulWidget {
  final int poolEntry;

  const PoolGameObjectView({super.key, required this.poolEntry});

  @override
  State<PoolGameObjectView> createState() => _PoolGameObjectViewState();
}

class _PoolGameObjectViewState extends State<PoolGameObjectView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<PoolGameObjectLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant PoolGameObjectView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.poolEntry != widget.poolEntry && widget.poolEntry > 0) {
      viewModel.setLinkKey(widget.poolEntry);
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
    if (widget.poolEntry > 0) {
      viewModel.initSignals(linkKey: widget.poolEntry);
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
                label: '物体 GUID',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.gameObject,
                  controller: viewModel.guidController,
                  placeholder: 'guid',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '刷新池 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.poolEntryController,
                  placeholder: 'pool_entry',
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
      table: FoxyDataTable<BriefPoolGameObjectEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '物体 GUID',
            width: 120,
            cell: (_, item) => Text(item.guid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '物体模板',
            width: 220,
            cell: (_, item) => Text(
              item.gameObjectId > 0
                  ? (item.gameObjectName.isNotEmpty
                        ? '${item.gameObjectName} (#${item.gameObjectId})'
                        : '#${item.gameObjectId}')
                  : '-',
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
            label: '描述',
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

  Future<void> _destroy(PoolGameObjectKey key) async {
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

  Future<bool> _load(PoolGameObjectKey key) async {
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
        title: '新增物体成员',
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
        title: '编辑物体成员',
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
