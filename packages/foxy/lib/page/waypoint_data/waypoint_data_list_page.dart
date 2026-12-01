import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/waypoint_data_point_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/waypoint_data_point_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class WaypointDataListPage extends StatefulWidget {
  const WaypointDataListPage({super.key});

  @override
  State<WaypointDataListPage> createState() => _WaypointDataListPageState();
}

class _WaypointDataListPageState extends State<WaypointDataListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<WaypointDataPointListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    final children = [
      FoxyHeader('路径点列表'),
      _buildFilter(),
      Expanded(child: SignalBuilder(builder: (_) => _buildTable())),
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: children,
      ),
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

  Widget _buildFilter() {
    final idInput = FoxyStringInput(
      controller: viewModel.idController,
      placeholder: '路径编号（id）',
      onSubmitted: (_) => viewModel.search(),
    );
    final pointInput = FoxyStringInput(
      controller: viewModel.pointController,
      placeholder: '点序号（point）',
      onSubmitted: (_) => viewModel.search(),
    );
    final moveTypeInput = FoxyStringInput(
      controller: viewModel.moveTypeController,
      placeholder: '移动类型（move_type）',
      onSubmitted: (_) => viewModel.search(),
    );
    final searchButton = ShadButton(
      onPressed: viewModel.search,
      size: ShadButtonSize.sm,
      child: const Text('查询'),
    );
    final resetButton = ShadButton.ghost(
      onPressed: viewModel.reset,
      size: ShadButtonSize.sm,
      child: const Text('重置'),
    );
    final actions = Row(spacing: 16, children: [searchButton, resetButton]);
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 16,
        children: [
          Expanded(child: idInput),
          Expanded(child: pointInput),
          Expanded(child: moveTypeInput),
          Expanded(child: actions),
        ],
      ),
    );
  }

  Widget _buildTable() {
    final createButton = ShadButton(
      onPressed: () => _navigateToDetail(),
      child: const Text('新增'),
    );
    final items = viewModel.items.value;
    final pagination = FoxyPagination(
      page: viewModel.page.value,
      pageSize: 50,
      total: viewModel.total.value,
      onChange: viewModel.paginate,
    );
    final toolbar = Row(children: [createButton, const Spacer(), pagination]);
    final table = FoxyDataTable<BriefWaypointDataPointEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      pinnedRowCount: 1,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '路径 ID',
          width: 120,
          cell: (_, item) => Text(item.id.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '点序号',
          width: 120,
          cell: (_, item) => Text(item.point.toString()),
        ),
        FoxyTableColumn.flex(
          label: '坐标 (X, Y, Z)',
          cell: (_, item) => Text(
            '${item.positionX.toStringAsFixed(2)}, '
            '${item.positionY.toStringAsFixed(2)}, '
            '${item.positionZ.toStringAsFixed(2)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '移动方式',
          width: 120,
          cell: (_, item) => Text(
            WaypointConstants.moveTypes[item.moveType] ?? '${item.moveType}',
          ),
        ),
        FoxyTableColumn.fixed(
          label: '停留 (ms)',
          width: 120,
          cell: (_, item) => Text(item.delay.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '动作',
          width: 120,
          cell: (_, item) => Text(item.action.toString()),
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
    );
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 16,
        children: [
          toolbar,
          Expanded(child: table),
        ],
      ),
    );
  }

  Future<void> _copy(WaypointDataPointKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条路径点并在同一路径末尾追加新点吗？',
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

  Future<void> _destroy(WaypointDataPointKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除路径 #${key.id} 的第 ${key.point} 个路径点吗？此操作不可撤销。',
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

  void _navigateToDetail({WaypointDataPointKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: WaypointDataDetailRoute(waypointDataPointKey: key),
      parentMenu: RouterMenu.waypointData,
    );
  }
}
