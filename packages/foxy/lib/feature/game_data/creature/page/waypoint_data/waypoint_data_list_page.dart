import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.waypointData,
  entity: WaypointDataPointEntity,
  filters: (
    id: FoxyFilterMessages.waypointDataId,
    point: FoxyFilterMessages.waypointDataPoint,
    moveType: FoxyFilterMessages.waypointDataMoveType,
  ),
);

@RoutePage()
class WaypointDataListPage extends StatelessWidget {
  const WaypointDataListPage({super.key});

  @override
  Widget build(BuildContext context) => const WaypointDataListView();
}

class WaypointDataListView extends StatefulWidget {
  final int? pathId;

  const WaypointDataListView({super.key, this.pathId});

  @override
  State<WaypointDataListView> createState() => _WaypointDataListViewState();
}

class _WaypointDataListViewState extends State<WaypointDataListView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<WaypointDataPointListViewModel>();
  WaypointDataPointDetailViewModel? _editor;

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;
  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    if (widget.pathId != null) {
      return SignalBuilder(builder: (_) => _buildTable());
    }
    return FoxyListPageLayout(
      title: _module.menu.listTitle(context.t),
      filters: _buildFilters(),
      onSearch: viewModel.search,
      child: SignalBuilder(builder: (_) => _buildTable()),
    );
  }

  @override
  void dispose() {
    _editor?.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final pathId = widget.pathId;
    if (pathId != null) {
      if (pathId <= 0) return;
      viewModel.idController.init(pathId);
    }
    viewModel.initSignals();
  }

  List<FoxyStringInput> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.idController,
        placeholder: context.t.resolve(_module.filters.id),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.pointController,
        placeholder: context.t.resolve(_module.filters.point),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.moveTypeController,
        placeholder: context.t.resolve(_module.filters.moveType),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _openEditor,
      createEnabled: widget.pathId == null || widget.pathId! > 0,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefWaypointDataPointEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          if (widget.pathId == null)
            FoxyTableColumn.fixed(
              label: context.t.modules.waypointData.columns.pathId,
              width: 120,
              cell: (_, item) => Text(item.id.toString()),
            ),
          FoxyTableColumn.fixed(
            label: context.t.modules.waypointData.columns.pointNumber,
            width: 120,
            cell: (_, item) => Text(item.point.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.waypointData.columns.value,
            cell: (_, item) => Text(
              '${item.positionX.toStringAsFixed(2)}, '
              '${item.positionY.toStringAsFixed(2)}, '
              '${item.positionZ.toStringAsFixed(2)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.waypointData.columns.movement,
            width: 120,
            cell: (context, item) => Text(
              context.t.resolveOr(
                WaypointConstants.moveTypes[item.moveType],
                '${item.moveType}',
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.waypointData.columns.pauseMs,
            width: 120,
            cell: (_, item) => Text(item.delay.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.waypointData.columns.actions,
            width: 120,
            cell: (_, item) => Text(item.action.toString()),
          ),
        ],
        onRowDoubleTap: (item) => _openEditor(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditor(key: item.key),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(WaypointDataPointKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(WaypointDataPointKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<void> _openEditor({WaypointDataPointKey? key}) async {
    final pathId = widget.pathId;
    if (pathId == null) {
      GetIt.instance.get<RouterFacade>().navigateToDetail(
        route: WaypointDataDetailRoute(waypointDataPointKey: key),
        parentMenu: _module.menu,
      );
      return;
    }

    final editor = _editor ??= GetIt.instance
        .get<WaypointDataPointDetailViewModel>();
    if (editor.loading.value || editor.submitting.value) return;
    try {
      if (key == null) {
        await editor.createForPath(pathId);
      } else {
        await editor.initSignals(key: key);
      }
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
        );
      }
      return;
    }
    if (!mounted) return;
    await DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: editor.formTableName,
        title: key == null
            ? context.t.modules.waypointData.titles.addPathPoint
            : context.t.modules.waypointData.titles.editPathPoints,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: editor.submitting,
          editing: key != null,
          onSubmit: () async {
            await editor.persist();
            if (!mounted) return;
            if (key != null && editor.persistedKey.value?.id != pathId) {
              viewModel.normalizePageAfterDelete(viewModel.total.value - 1);
            }
            await viewModel.paginate(viewModel.page.value);
          },
        ),
        child: WaypointDataDialogForm(viewModel: editor),
      ),
    );
  }
}
