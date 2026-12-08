import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_quest_item_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_quest_item_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class GameObjectQuestItemView extends StatefulWidget {
  final int gameObjectId;

  const GameObjectQuestItemView({super.key, required this.gameObjectId});

  @override
  State<GameObjectQuestItemView> createState() =>
      _GameObjectQuestItemViewState();
}

class _GameObjectQuestItemViewState extends State<GameObjectQuestItemView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameObjectQuestItemLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildContent(context));
  }

  @override
  void didUpdateWidget(covariant GameObjectQuestItemView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gameObjectId != widget.gameObjectId) {
      viewModel.setLinkKey(widget.gameObjectId);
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
    viewModel.initSignals(linkKey: widget.gameObjectId);
  }

  Widget _buildContent(BuildContext context) {
    final items = viewModel.items.value;

    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameObjectQuestItemEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          await _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = item.key;
              await _showEditDialog();
            },
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
        columns: [
          FoxyTableColumn.fixed(
            label: '索引',
            width: 120,
            cell: (_, item) => Text(item.idx.toString()),
          ),
          FoxyTableColumn.flex(
            label: '物品名称',
            cell: (context, item) => FoxyIconText(
              iconPath: item.itemIcon,
              name: item.displayName,
              nameColor: FoxyTheme.itemQualityColorOf(
                context,
                item.itemQuality,
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: '验证版本',
            width: 120,
            cell: (_, item) => Text(item.verifiedBuild.toString()),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogForm({required bool isEditing}) {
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
                label: '游戏对象编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.gameObjectEntryController,
                  placeholder: 'GameObjectEntry',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '索引',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idxController,
                  placeholder: 'Idx',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '物品',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemTemplate,
                  controller: viewModel.itemIdController,
                  placeholder: 'ItemId',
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
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: viewModel.verifiedBuildController,
                  placeholder: 'VerifiedBuild',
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

  Future<void> _copy(GameObjectQuestItemKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
    if (!confirmed) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(GameObjectQuestItemKey key) async {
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

  Future<bool> _load(GameObjectQuestItemKey key) async {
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
        title: '新增任务物品',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(isEditing: false),
      ),
    );
  }

  Future<void> _showEditDialog() async {
    if (!await _load(viewModel.selectedKey.value!)) return;
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑任务物品',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(isEditing: true),
      ),
    );
  }
}
