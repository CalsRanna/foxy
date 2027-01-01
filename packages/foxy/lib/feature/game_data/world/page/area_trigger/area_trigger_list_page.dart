import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/area_trigger_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_list_view_model.dart';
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
  menu: RouterMenu.areaTrigger,
  entity: AreaTriggerEntity,
  filters: (
    entry: FoxyFilterMessages.creatureTemplateEntry,
    map: FoxyFilterMessages.areaTriggerMap,
  ),
);

@RoutePage()
class AreaTriggerListPage extends StatefulWidget {
  const AreaTriggerListPage({super.key});

  @override
  State<AreaTriggerListPage> createState() => _AreaTriggerListPageState();
}

class _AreaTriggerListPageState extends State<AreaTriggerListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<AreaTriggerListViewModel>();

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
        controller: viewModel.entryController,
        placeholder: context.t.resolve(_module.filters.entry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.mapController,
        placeholder: context.t.resolve(_module.filters.map),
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
      table: FoxyDataTable<BriefAreaTriggerEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.common.fields.entry,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.areaTrigger.columns.map,
            cell: (_, item) => Text(item.mapName.isEmpty ? '-' : item.mapName),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.areaTrigger.columns.xCoordinates,
            cell: (_, item) => Text(item.x.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.areaTrigger.columns.yCoordinates,
            cell: (_, item) => Text(item.y.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.areaTrigger.columns.zCoordinates,
            cell: (_, item) => Text(item.z.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.areaTrigger.columns.radius,
            cell: (_, item) => Text(item.radius.toStringAsFixed(2)),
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
      route: AreaTriggerDetailRoute(areaTriggerKey: key),
      parentMenu: _module.menu,
    );
  }
}
