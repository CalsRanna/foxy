import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.gameEvent,
  entity: GameEventEntity,
  filters: (
    eventEntry: FoxyFilterMessages.gameEventEvententry,
    description: FoxyFilterMessages.spellGroupDescription,
    holiday: FoxyFilterMessages.gameEventHoliday,
  ),
);

@RoutePage()
class GameEventListPage extends StatefulWidget {
  const GameEventListPage({super.key});

  @override
  State<GameEventListPage> createState() => _GameEventListPageState();
}

class _GameEventListPageState extends State<GameEventListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameEventListViewModel>();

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
        controller: viewModel.eventEntryController,
        placeholder: context.t.resolve(_module.filters.eventEntry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.descriptionController,
        placeholder: context.t.resolve(_module.filters.description),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.holidayController,
        placeholder: context.t.resolve(_module.filters.holiday),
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
      table: FoxyDataTable<BriefGameEventEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.eventEntry.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameEvent.columns.synchronisingFolder,
            cell: (_, item) => Text(
              item.description.isEmpty ? '-' : item.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.holidayId,
            width: 120,
            cell: (_, item) =>
                Text(item.holiday == 0 ? '-' : '${item.holiday}'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.value,
            width: 120,
            cell: (_, item) => Text(item.occurence.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.durationMinutes,
            width: 120,
            cell: (_, item) => Text(item.length.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameEvent.columns.eventType,
            width: 150,
            cell: (context, item) => Text(
              context.t.resolveOr(
                GameEventConstants.worldEventTypes[item.worldEvent],
                '${item.worldEvent}',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.eventEntry),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.eventEntry),
            onCopy: () => _copy(item.eventEntry),
            onDelete: () => _destroy(item.eventEntry),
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
      route: GameEventDetailRoute(gameEventKey: key),
      parentMenu: _module.menu,
    );
  }
}
