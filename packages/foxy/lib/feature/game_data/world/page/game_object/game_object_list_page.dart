import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object/game_object_view.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.gameObject,
  entity: GameObjectEntity,
  filters: (
    guid: FoxyDefaults.filtersSharedGuid,
    templateName: FoxyDefaults.filtersCreatureName,
  ),
);

@RoutePage()
class GameObjectListPage extends StatelessWidget {
  const GameObjectListPage({super.key});

  @override
  Widget build(BuildContext context) => const GameObjectListView();
}

class GameObjectListView extends StatefulWidget {
  final int? templateId;

  const GameObjectListView({super.key, this.templateId});

  @override
  State<GameObjectListView> createState() => _GameObjectListViewState();
}

class _GameObjectListViewState extends State<GameObjectListView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameObjectListViewModel>();
  GameObjectDetailViewModel? _editor;

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;
  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    if (widget.templateId != null) {
      return SignalBuilder(builder: (_) => _buildTable());
    }
    return FoxyListPageLayout(
      title: _module.menu.listTitle(context.t),
      filters: _buildFilters(),
      onSearch: viewModel.search,
      onReset: viewModel.reset,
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
    final templateId = widget.templateId;
    if (templateId != null) {
      if (templateId <= 0) return;
      viewModel.idController.init(templateId);
    }
    viewModel.initSignals();
  }

  List<Widget> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.guidController,
        placeholder: context.t.metadata(_module.filters.guid),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.templateNameController,
        placeholder: context.t.metadata(_module.filters.templateName),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: widget.templateId == null,
      onCreate: _openEditor,
      createEnabled: widget.templateId != 0,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameObjectEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: 'GUID',
            width: 120,
            cell: (_, gameObject) => Text(gameObject.guid.toString()),
          ),
          if (widget.templateId == null)
            FoxyTableColumn.flex(
              label: context.t.modules.gameObject.columns.templateName,
              cell: (_, gameObject) => Text(
                gameObject.templateName.isEmpty ? '-' : gameObject.templateName,
              ),
            ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObject.columns.map,
            width: 120,
            cell: (_, gameObject) => Text(gameObject.mapId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObject.columns.area,
            width: 120,
            cell: (_, gameObject) => Text(gameObject.zoneId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObject.columns.subregion,
            width: 120,
            cell: (_, gameObject) => Text(gameObject.areaId.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameObject.columns.coordinatesXYZ,
            cell: (_, gameObject) => Text(
              '${gameObject.positionX.toStringAsFixed(2)}, '
              '${gameObject.positionY.toStringAsFixed(2)}, '
              '${gameObject.positionZ.toStringAsFixed(2)}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObject.columns.refreshTimeSecs,
            width: 125,
            cell: (_, gameObject) => Text(gameObject.spawnTimeSecs.toString()),
          ),
        ],
        onRowDoubleTap: (gameObject) => _openEditor(key: gameObject.key),
        onRowSecondaryTapDownWithDetails: (gameObject, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditor(key: gameObject.key),
            onCopy: () => _copy(gameObject.key),
            onDelete: () => _destroy(gameObject.key),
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

  Future<void> _openEditor({int? key}) async {
    final templateId = widget.templateId;
    if (templateId == null) {
      GetIt.instance.get<RouterFacade>().navigateToDetail(
        route: GameObjectDetailRoute(gameObjectKey: key),
        parentMenu: _module.menu,
      );
      return;
    }

    final editor = _editor ??= GetIt.instance.get<GameObjectDetailViewModel>();
    if (editor.loading.value || editor.submitting.value) return;
    try {
      await editor.initSignals(key: key);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    if (key == null) editor.idController.init(templateId);

    await DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: editor.formTableName,
        title: key == null
            ? context.t.modules.gameObject.titles.addAnExampleOfGameObject
            : context.t.modules.gameObject.titles.editAnExampleOfTheObject,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: editor.submitting,
          editing: key != null,
          onSubmit: () async {
            await editor.persist();
            if (mounted) await viewModel.paginate(viewModel.page.value);
          },
        ),
        child: GameObjectDialogForm(viewModel: editor),
      ),
    );
  }
}
