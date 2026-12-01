import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/game_tele_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/game_tele_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class GameTeleListPage extends StatefulWidget {
  const GameTeleListPage({super.key});

  @override
  State<GameTeleListPage> createState() => _GameTeleListPageState();
}

class _GameTeleListPageState extends State<GameTeleListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameTeleListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '传送点列表',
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
      FoxyStringInput(
        controller: viewModel.idController,
        placeholder: '编号（id）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: '名称（name）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.mapController,
        placeholder: '地图编号（map）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameTeleEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: '名称',
            cell: (_, item) =>
                Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          FoxyTableColumn.fixed(
            label: '地图',
            width: 180,
            cell: (_, item) => Text(
              item.mapName.isNotEmpty
                  ? '${item.mapName} (${item.map})'
                  : item.map.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: 'X 坐标',
            width: 120,
            cell: (_, item) => Text(item.positionX.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: 'Y 坐标',
            width: 120,
            cell: (_, item) => Text(item.positionY.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: 'Z 坐标',
            width: 120,
            cell: (_, item) => Text(item.positionZ.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: '朝向',
            width: 120,
            cell: (_, item) => Text(item.orientation.toStringAsFixed(2)),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: const Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(key: item.key),
                child: const Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: const Icon(LucideIcons.copy, size: 16),
                onPressed: () => _copy(item.key),
                child: const Text('复制'),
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
      ),
    );
  }

  Future<void> _copy(int key) async {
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

  Future<void> _destroy(int key) async {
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

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: GameTeleDetailRoute(gameTeleKey: key),
      parentMenu: RouterMenu.gameTele,
    );
  }
}
