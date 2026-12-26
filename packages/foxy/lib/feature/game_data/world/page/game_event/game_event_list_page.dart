import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.gameEvent,
  entity: GameEventEntity,
  filters: (
    eventEntry: '事件编号（eventEntry）',
    description: '描述（description）',
    holiday: '节日编号（holiday）',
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
        controller: viewModel.eventEntryController,
        placeholder: _module.filters.eventEntry,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.descriptionController,
        placeholder: _module.filters.description,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.holidayController,
        placeholder: _module.filters.holiday,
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
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, item) => Text(item.eventEntry.toString()),
          ),
          FoxyTableColumn.flex(
            label: '事件描述',
            cell: (_, item) => Text(
              item.description.isEmpty ? '-' : item.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '节日 ID',
            width: 120,
            cell: (_, item) =>
                Text(item.holiday == 0 ? '-' : '${item.holiday}'),
          ),
          FoxyTableColumn.fixed(
            label: '周期 (分)',
            width: 120,
            cell: (_, item) => Text(item.occurence.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '时长 (分)',
            width: 120,
            cell: (_, item) => Text(item.length.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '事件类型',
            width: 150,
            cell: (_, item) => Text(
              GameEventConstants.worldEventTypes[item.worldEvent] ??
                  '${item.worldEvent}',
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
      route: GameEventDetailRoute(gameEventKey: key),
      parentMenu: _module.menu,
    );
  }
}
