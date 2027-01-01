import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_list_view_model.dart';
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
  menu: RouterMenu.playerCreateInfo,
  entity: PlayerCreateInfoEntity,
  filters: (
    race: FoxyFilterMessages.playerCreateInfoRace,
    class_: FoxyFilterMessages.playerCreateInfoLabelClass,
  ),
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
        controller: viewModel.raceController,
        placeholder: context.t.resolve(_module.filters.race),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.classController,
        placeholder: context.t.resolve(_module.filters.class_),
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
        rows: infos,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.playerCreateInfo.columns.race,
            width: 120,
            cell: (_, info) => Text(context.t.resolve(info.raceLabel)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.playerCreateInfo.columns.labelClass,
            width: 120,
            cell: (_, info) => Text(context.t.resolve(info.classLabel)),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.playerCreateInfo.columns.map,
            cell: (_, info) => Text(info.mapName.isEmpty ? '-' : info.mapName),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.playerCreateInfo.columns.area,
            cell: (_, info) =>
                Text(info.zoneName.isEmpty ? '-' : info.zoneName),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.playerCreateInfo.columns.coordinates,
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

  Future<void> _copy(PlayerCreateInfoKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(PlayerCreateInfoKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({BriefPlayerCreateInfoEntity? info}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: PlayerCreateInfoDetailRoute(playerCreateInfoKey: info?.key),
      parentMenu: _module.menu,
    );
  }
}
