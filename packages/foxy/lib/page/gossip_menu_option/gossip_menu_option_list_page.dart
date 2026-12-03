import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/gossip_menu_option_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/gossip_menu/gossip_menu_option_form_fields.dart';
import 'package:foxy/view_model/gossip_menu_option_global_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Global lookup & in-place editor page for `gossip_menu_option`.
@RoutePage()
class GossipMenuOptionListPage extends StatefulWidget {
  const GossipMenuOptionListPage({super.key});

  @override
  State<GossipMenuOptionListPage> createState() =>
      _GossipMenuOptionListPageState();
}

class _GossipMenuOptionListPageState extends State<GossipMenuOptionListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GossipMenuOptionGlobalListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '对话选项列表',
      filters: _buildFilters(),
      onSearch: viewModel.search,
      onReset: viewModel.reset,
      child: SignalBuilder(builder: (_) => _buildTable()),
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.initSignals();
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

  List<Widget> _buildFilters() {
    return [
      FoxyStringInput(
        controller: viewModel.filterMenuIdController,
        placeholder: '菜单编号（MenuID）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterOptionTextController,
        placeholder: '选项文本（OptionText）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterActionMenuIdController,
        placeholder: '跳转菜单（ActionMenuID）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    return FoxyTableSection(
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGossipMenuOptionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: '菜单 ID',
            width: 120,
            mono: true,
            cell: (_, item) => Text(item.menuId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '选项 ID',
            width: 120,
            mono: true,
            cell: (_, item) => Text(item.optionId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '类型',
            width: 140,
            cell: (_, item) => Text(
              GossipMenuOptionConstants.gossipOptionTypes[item.optionType] ??
                  item.optionType.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: '选项文本',
            cell: (_, item) {
              final text = item.displayText;
              return Text(
                text.isNotEmpty ? text : '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '跳转菜单',
            width: 120,
            mono: true,
            cell: (_, item) => Text(
              item.actionMenuId > 0 ? item.actionMenuId.toString() : '-',
            ),
          ),
        ],
        onRowDoubleTap: _openEditDialog,
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditDialog(item),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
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

  Future<void> _destroy(GossipMenuOptionKey key) async {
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

  Future<void> _openEditDialog(BriefGossipMenuOptionEntity item) async {
    try {
      await viewModel.edit(item.key);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑对话选项',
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

  void _showCreateDialog() {
    viewModel.create();
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增对话选项',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }
}
