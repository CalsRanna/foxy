import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/area_table_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/area_table_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.areaTable,
  entity: AreaTableEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    name: FoxyFilterMessages.areaTableAreanameLangZhCN,
  ),
);

@RoutePage()
class AreaTableListPage extends StatefulWidget {
  const AreaTableListPage({super.key});

  @override
  State<AreaTableListPage> createState() => _AreaTableListPageState();
}

class _AreaTableListPageState extends State<AreaTableListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<AreaTableListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;
  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: _module.menu.listTitle(context.t),
      filters: _buildFilters(),
      onSearch: viewModel.search,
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

  List<FoxyStringInput> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.idController,
        placeholder: context.t.resolve(_module.filters.id),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: context.t.resolve(_module.filters.name),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final areas = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefAreaTableEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: areas,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.name,
            cell: (_, item) => Text(item.areaNameLangZhCN),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.areaTable.columns.continental,
            cell: (_, item) => Text(item.mapName.isEmpty ? '-' : item.mapName),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.areaTable.columns.lowestAltitude,
            width: 120,
            cell: (_, item) => Text(item.minElevation.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.areaTable.columns.regionalMusic,
            cell: (_, item) =>
                Text(item.zoneMusicName.isEmpty ? '-' : item.zoneMusicName),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.areaTable.columns.exploreLevel,
            width: 120,
            cell: (_, item) => Text(item.explorationLevel.toString()),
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

  Future<void> _copy(int key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: AreaTableDetailRoute(areaTableKey: key),
      parentMenu: _module.menu,
    );
  }
}
