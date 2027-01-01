import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_list_view_model.dart';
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
  menu: RouterMenu.dungeonAccessTemplate,
  entity: DungeonAccessTemplateEntity,
  filters: (
    id: FoxyFilterMessages.dungeonAccessTemplateId,
    map: FoxyFilterMessages.dungeonAccessTemplateMapId,
    comment: FoxyFilterMessages.creatureTextComment,
  ),
);

@RoutePage()
class DungeonAccessTemplateListPage extends StatefulWidget {
  const DungeonAccessTemplateListPage({super.key});

  @override
  State<DungeonAccessTemplateListPage> createState() =>
      _DungeonAccessTemplateListPageState();
}

class _DungeonAccessTemplateListPageState
    extends State<DungeonAccessTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<DungeonAccessTemplateListViewModel>();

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
        controller: viewModel.mapController,
        placeholder: context.t.resolve(_module.filters.map),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: context.t.resolve(_module.filters.comment),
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
      table: FoxyDataTable<BriefDungeonAccessTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.common.fields.entry,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.dungeonAccessTemplate.columns.map,
            cell: (_, item) => Text(item.mapName.isEmpty ? '-' : item.mapName),
          ),
          FoxyTableColumn.fixed(
            width: 160,
            label: context
                .t
                .modules
                .dungeonAccessTemplate
                .columns
                .conditionDifficultyId,
            cell: (_, item) => Text(
              context.t.resolveOr(
                ConditionValueConfig.conditionDifficultyOptions[item
                    .difficulty],
                item.difficulty.toString(),
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.dungeonAccessTemplate.columns.minLevel,
            cell: (_, item) => Text(item.minLevel?.toString() ?? '-'),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.dungeonAccessTemplate.columns.maxLevel,
            cell: (_, item) => Text(item.maxLevel?.toString() ?? '-'),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context
                .t
                .modules
                .dungeonAccessTemplate
                .columns
                .minimumEquivalent,
            cell: (_, item) => Text(item.minAvgItemLevel?.toString() ?? '-'),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.dungeonAccessTemplate.columns.comment,
            cell: (_, item) =>
                Text(item.comment?.isNotEmpty == true ? item.comment! : '-'),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),

            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: DungeonAccessTemplateDetailRoute(dungeonAccessTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
