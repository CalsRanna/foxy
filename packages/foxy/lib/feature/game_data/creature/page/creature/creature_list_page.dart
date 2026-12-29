import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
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
  menu: RouterMenu.creature,
  entity: CreatureEntity,
  filters: (
    guid: FoxyDefaults.filtersSharedGuid,
    templateName: FoxyDefaults.filtersCreatureName,
  ),
);

@RoutePage()
class CreatureListPage extends StatelessWidget {
  const CreatureListPage({super.key});

  @override
  Widget build(BuildContext context) => const CreatureListView();
}

class CreatureListView extends StatefulWidget {
  final int? templateId;

  const CreatureListView({super.key, this.templateId});

  @override
  State<CreatureListView> createState() => _CreatureListViewState();
}

class _CreatureListViewState extends State<CreatureListView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureListViewModel>();
  CreatureDetailViewModel? _editor;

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
      table: FoxyDataTable<BriefCreatureEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: 'GUID',
            width: 120,
            cell: (_, creature) => Text(creature.guid.toString()),
          ),
          if (widget.templateId == null)
            FoxyTableColumn.flex(
              label: context.t.modules.creature.columns.templateName,
              cell: (_, creature) => Text(
                creature.templateName.isEmpty ? '-' : creature.templateName,
              ),
            ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.map,
            width: 120,
            cell: (_, creature) => Text(creature.mapId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.area,
            width: 120,
            cell: (_, creature) => Text(creature.zoneId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.subregion,
            width: 120,
            cell: (_, creature) => Text(creature.areaId.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creature.columns.coordinatesXYZ,
            cell: (_, creature) => Text(
              '${creature.positionX.toStringAsFixed(2)}, '
              '${creature.positionY.toStringAsFixed(2)}, '
              '${creature.positionZ.toStringAsFixed(2)}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creature.columns.refreshTimeSecs,
            width: 125,
            cell: (_, creature) => Text(creature.spawnTimeSecs.toString()),
          ),
        ],
        onRowDoubleTap: (creature) => _openEditor(key: creature.key),
        onRowSecondaryTapDownWithDetails: (creature, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditor(key: creature.key),
            onCopy: () => _copy(creature.key),
            onDelete: () => _destroy(creature.key),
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
        route: CreatureDetailRoute(creatureKey: key),
        parentMenu: _module.menu,
      );
      return;
    }

    final editor = _editor ??= GetIt.instance.get<CreatureDetailViewModel>();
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
            ? context.t.modules.creature.titles.newBiologicalExample
            : context.t.modules.creature.titles.editBiologicalExamples,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: editor.submitting,
          editing: key != null,
          onSubmit: () async {
            await editor.persist();
            if (mounted) await viewModel.paginate(viewModel.page.value);
          },
        ),
        child: CreatureDialogForm(viewModel: editor),
      ),
    );
  }
}
