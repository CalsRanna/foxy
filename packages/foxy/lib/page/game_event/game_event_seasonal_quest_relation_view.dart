import 'package:flutter/material.dart';
import 'package:foxy/entity/game_event_seasonal_quest_relation_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/game_event_seasonal_quest_relation_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Seasonal quest reset relations tab (`game_event_seasonal_questrelation`).
class GameEventSeasonalQuestRelationView extends StatefulWidget {
  final int eventEntry;

  const GameEventSeasonalQuestRelationView({
    super.key,
    required this.eventEntry,
  });

  @override
  State<GameEventSeasonalQuestRelationView> createState() =>
      _GameEventSeasonalQuestRelationViewState();
}

class _GameEventSeasonalQuestRelationViewState
    extends State<GameEventSeasonalQuestRelationView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameEventSeasonalQuestRelationLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant GameEventSeasonalQuestRelationView oldWidget) {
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
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '任务',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.questTemplate,
                controller: viewModel.questIdController,
                placeholder: 'questId',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '事件编号',
              child: FoxyNumberInput<int>(
                controller: viewModel.eventEntryController,
                placeholder: 'eventEntry',
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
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
    final table = FoxyDataTable<BriefGameEventSeasonalQuestRelationEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      shrinkWrap: true,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '任务 ID',
          width: 120,
          cell: (_, item) => Text(item.questId.toString()),
        ),
        FoxyTableColumn.flex(
          label: '任务名称',
          cell: (_, item) => Text(
            item.questTitle.isEmpty ? '-' : item.questTitle,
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

  Future<void> _destroy(GameEventSeasonalQuestRelationKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要移除季节任务 #${key.questId} 吗？此操作不可撤销。',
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

  Future<bool> _load(GameEventSeasonalQuestRelationKey key) async {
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
        title: '新增季节任务',
        description: '绑定随该事件轮换重置完成状态的季节性任务',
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
        title: '编辑季节任务',
        description: '编辑季节性任务与事件的关联关系',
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
