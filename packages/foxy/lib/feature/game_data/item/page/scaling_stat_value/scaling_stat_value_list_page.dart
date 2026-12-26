import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/scaling_stat_value_entity.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_value_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.scalingStatValue,
  entity: ScalingStatValueEntity,
  filters: (id: '编号（ID）', charlevel: '角色等级（Charlevel）'),
);

@RoutePage()
class ScalingStatValueListPage extends StatefulWidget {
  const ScalingStatValueListPage({super.key});

  @override
  State<ScalingStatValueListPage> createState() =>
      _ScalingStatValueListPageState();
}

class _ScalingStatValueListPageState extends State<ScalingStatValueListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ScalingStatValueListViewModel>();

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
        controller: viewModel.idController,
        placeholder: _module.filters.id,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.charlevelController,
        placeholder: _module.filters.charlevel,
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
      table: FoxyDataTable<BriefScalingStatValueEntity>(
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
            label: '角色等级',
            cell: (_, item) => Text(item.charlevel.toString()),
          ),
          FoxyTableColumn.flex(
            label: '主要预算',
            cell: (_, item) => Text(item.primaryBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: '三级预算',
            cell: (_, item) => Text(item.tertiaryBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: '肩部预算',
            cell: (_, item) => Text(item.shoulderBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: '饰品预算',
            cell: (_, item) => Text(item.trinketBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: '单手武器预算',
            cell: (_, item) => Text(item.weaponBudget1H.toString()),
          ),
          FoxyTableColumn.flex(
            label: '远程武器预算',
            cell: (_, item) => Text(item.rangedBudget.toString()),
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

  Future<void> _copy(int key) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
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
    final confirmed = await DialogUtil.instance.confirmDelete();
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
      route: ScalingStatValueDetailRoute(scalingStatValueKey: key),
      parentMenu: _module.menu,
    );
  }
}
