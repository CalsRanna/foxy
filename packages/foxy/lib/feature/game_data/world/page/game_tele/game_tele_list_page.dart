import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/game_tele_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_tele_list_view_model.dart';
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
  menu: RouterMenu.gameTele,
  entity: GameTeleEntity,
  filters: (
    id: FoxyFilterMessages.dungeonAccessTemplateId,
    name: FoxyFilterMessages.creatureTemplateName,
    map: FoxyFilterMessages.gameTeleMapMapnameLangZhCN,
  ),
);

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
      table: FoxyDataTable<BriefGameTeleEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.name,
            cell: (_, item) =>
                Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameTele.columns.map,
            width: 180,
            cell: (_, item) => Text(
              item.mapName.isEmpty ? '-' : item.mapName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameTele.columns.xCoordinates,
            width: 120,
            cell: (_, item) => Text(item.positionX.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameTele.columns.yCoordinates,
            width: 120,
            cell: (_, item) => Text(item.positionY.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameTele.columns.zCoordinates,
            width: 120,
            cell: (_, item) => Text(item.positionZ.toStringAsFixed(2)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameTele.columns.orientation,
            width: 120,
            cell: (_, item) => Text(item.orientation.toStringAsFixed(2)),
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
      route: GameTeleDetailRoute(gameTeleKey: key),
      parentMenu: _module.menu,
    );
  }
}
