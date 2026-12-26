import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.playerCreateInfo,
  entity: PlayerCreateInfoEntity,
  filters: (race: '种族（race）', class_: '职业（class）'),
);

@RoutePage()
class PlayerCreateInfoListPage extends StatefulWidget {
  const PlayerCreateInfoListPage({super.key});

  @override
  State<PlayerCreateInfoListPage> createState() =>
      _PlayerCreateInfoListPageState();
}

class _PlayerCreateInfoListPageState extends State<PlayerCreateInfoListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<PlayerCreateInfoListViewModel>();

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
        controller: viewModel.raceController,
        placeholder: _module.filters.race,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.classController,
        placeholder: _module.filters.class_,
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final infos = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefPlayerCreateInfoEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: infos,
        columns: [
          FoxyTableColumn.fixed(
            label: '种族',
            width: 120,
            cell: (_, info) => Text(info.raceLabel),
          ),
          FoxyTableColumn.fixed(
            label: '职业',
            width: 120,
            cell: (_, info) => Text(info.classLabel),
          ),
          FoxyTableColumn.flex(
            label: '地图',
            cell: (_, info) => Text(info.mapName.isEmpty ? '-' : info.mapName),
          ),
          FoxyTableColumn.flex(
            label: '区域',
            cell: (_, info) =>
                Text(info.zoneName.isEmpty ? '-' : info.zoneName),
          ),
          FoxyTableColumn.flex(
            label: '坐标',
            cell: (_, info) => Text(
              '${info.positionX.toStringAsFixed(2)}, '
              '${info.positionY.toStringAsFixed(2)}, '
              '${info.positionZ.toStringAsFixed(2)}, '
              '${info.orientation.toStringAsFixed(2)}',
            ),
          ),
        ],
        onRowDoubleTap: (info) => _navigateToDetail(info: info),
        onRowSecondaryTapDownWithDetails: (info, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(info: info),
            onCopy: () => _copy(info.key),
            onDelete: () => _destroy(info.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(PlayerCreateInfoKey key) async {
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

  Future<void> _destroy(PlayerCreateInfoKey key) async {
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

  void _navigateToDetail({BriefPlayerCreateInfoEntity? info}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: PlayerCreateInfoDetailRoute(playerCreateInfoKey: info?.key),
      parentMenu: _module.menu,
    );
  }
}
