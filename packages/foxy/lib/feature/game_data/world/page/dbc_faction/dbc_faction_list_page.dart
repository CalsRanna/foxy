import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_list_view_model.dart';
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
  menu: RouterMenu.dbcFaction,
  entity: DbcFactionEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    name: FoxyFilterMessages.itemSetNameLangZhCN,
  ),
);

@RoutePage()
class DbcFactionListPage extends StatefulWidget {
  const DbcFactionListPage({super.key});

  @override
  State<DbcFactionListPage> createState() => _DbcFactionListPageState();
}

class _DbcFactionListPageState extends State<DbcFactionListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<DbcFactionListViewModel>();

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
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefDbcFactionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.dbcFaction.columns.groupName,
            width: 240,
            cell: (_, item) => Text(
              item.nameLangZhCN.isEmpty ? '-' : item.nameLangZhCN,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.description,
            cell: (_, item) => Text(
              item.descriptionLangZhCN.isEmpty ? '-' : item.descriptionLangZhCN,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.id),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.id),
            onCopy: () => _copy(item.id),
            onDelete: () => _destroy(item.id),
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
      route: DbcFactionDetailRoute(dbcFactionKey: key),
      parentMenu: _module.menu,
    );
  }
}
