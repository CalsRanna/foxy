import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_global_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.gossipMenuOption,
  entity: GossipMenuOptionEntity,
  filters: (
    menuId: '菜单 ID（MenuID）',
    optionText: '选项文本（OptionText）',
    actionMenuId: '目标菜单 ID（ActionMenuID）',
  ),
);

/// Standalone global list page for `gossip_menu_option`.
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
      title: _module.menu.label,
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

  List<Widget> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.filterMenuIdController,
        placeholder: _module.filters.menuId,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterOptionTextController,
        placeholder: _module.filters.optionText,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.filterActionMenuIdController,
        placeholder: _module.filters.actionMenuId,
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    return FoxyTableSection(
      onCreate: _navigateToDetail,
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
            cell: (_, item) => Text(item.menuId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '选项 ID',
            width: 120,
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
            label: '目标菜单 ID',
            width: 120,
            cell: (_, item) => Text(
              item.actionMenuId > 0 ? item.actionMenuId.toString() : '-',
            ),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(GossipMenuOptionKey key) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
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
    final confirmed = await DialogUtil.instance.confirmDelete();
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

  void _navigateToDetail({GossipMenuOptionKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: GossipMenuOptionDetailRoute(gossipMenuOptionKey: key),
      parentMenu: _module.menu,
    );
  }
}
