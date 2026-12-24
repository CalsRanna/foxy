import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu/gossip_menu_option_form_fields.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Tab 3: gossip_menu_option dual-mode (list / form)
class GossipMenuOptionView extends StatefulWidget {
  final int menuId;

  const GossipMenuOptionView({super.key, required this.menuId});

  @override
  State<GossipMenuOptionView> createState() => _GossipMenuOptionViewState();
}

class _GossipMenuOptionViewState extends State<GossipMenuOptionView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GossipMenuOptionLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildList());
  }

  @override
  void didUpdateWidget(covariant GossipMenuOptionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.menuId != widget.menuId) {
      viewModel.setLinkKey(widget.menuId);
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
    if (widget.menuId != 0) {
      viewModel.initSignals(linkKey: widget.menuId);
    }
  }

  Widget _buildDialogForm() {
    return GossipMenuOptionFormFields(
      selectedKey: viewModel.selectedKey.value,
      menuIdController: viewModel.menuIdController,
      optionIdController: viewModel.optionIdController,
      optionIconController: viewModel.optionIconController,
      optionTextController: viewModel.optionTextController,
      optionBroadcastTextIdController:
          viewModel.optionBroadcastTextIdController,
      optionTypeController: viewModel.optionTypeController,
      optionNpcFlagController: viewModel.optionNpcFlagController,
      actionMenuIdController: viewModel.actionMenuIdController,
      actionPoiIdController: viewModel.actionPoiIdController,
      boxCodedController: viewModel.boxCodedController,
      boxMoneyController: viewModel.boxMoneyController,
      boxTextController: viewModel.boxTextController,
      boxBroadcastTextIdController: viewModel.boxBroadcastTextIdController,
      verifiedBuildController: viewModel.verifiedBuildController,
    );
  }

  Widget _buildList() {
    final options = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGossipMenuOptionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: options,
        columns: [
          FoxyTableColumn.fixed(
            label: '选项 ID',
            width: 120,
            cell: (_, o) => Text(o.optionId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '图标',
            width: 120,
            cell: (_, o) => Text(
              GossipMenuOptionConstants.gossipOptionIcons[o.optionIcon] ??
                  o.optionIcon.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: '文本',
            cell: (_, o) => Text(
              o.displayText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '类型',
            width: 120,
            cell: (_, o) => Text(
              GossipMenuOptionConstants.gossipOptionTypes[o.optionType] ??
                  o.optionType.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            label: '所需 NPC 标志',
            width: 120,
            cell: (_, o) => Text(o.optionNpcFlagLabel),
          ),
          FoxyTableColumn.fixed(
            label: '目标菜单 ID',
            width: 120,
            cell: (_, o) => Text(o.actionMenuId.toString()),
          ),
        ],
        onRowDoubleTap: (o) => _showEditDialog(o.key),
        onRowSecondaryTapDownWithDetails: (o, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _showEditDialog(o.key),
            onCopy: () => _copy(o.key),
            onDelete: () => _destroy(o.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(GossipMenuOptionKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
    if (!confirmed || !mounted) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(GossipMenuOptionKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create(showForm: false);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('创建失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增选项',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  Future<void> _showEditDialog(GossipMenuOptionKey key) async {
    try {
      await viewModel.edit(key, showForm: false);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑选项',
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
