import 'package:flutter/material.dart';
import 'package:foxy/entity/pool_game_object_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/pool_game_object_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
                  label: '物体 GUID',
                  child: FoxyNumberInput<int>(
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
            spacing: 8,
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
    final table = FoxyDataTable<BriefPoolGameObjectEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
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

  Future<void> _destroy(PoolGameObjectKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要从刷新池移除物体 GUID #${key.guid} 吗？此操作不可撤销。',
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
        description: '将游戏物体刷点（gameobject.guid）加入当前刷新池',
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
        description: '编辑刷新池中的物体成员配置',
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
