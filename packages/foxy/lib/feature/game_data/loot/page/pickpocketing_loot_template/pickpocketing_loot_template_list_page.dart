import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/loot_template_row.dart';
import 'package:foxy/feature/game_data/loot/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/pickpocketing_loot_template_global_list_view_model.dart';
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
  menu: RouterMenu.pickpocketingLootTemplate,
  entity: PickpocketingLootTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureLootTemplateEntry,
    name: FoxyFilterMessages.itemExtendedCostName,
  ),
);

@RoutePage()
class PickpocketingLootTemplateListPage extends StatefulWidget {
  const PickpocketingLootTemplateListPage({super.key});

  @override
  State<PickpocketingLootTemplateListPage> createState() =>
      _PickpocketingLootTemplateListPageState();
}

class _PickpocketingLootTemplateListPageState
    extends State<PickpocketingLootTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PickpocketingLootTemplateGlobalListViewModel>();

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
        controller: viewModel.filterEntryController,
        placeholder: context.t.resolve(_module.filters.entry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterNameController,
        placeholder: context.t.resolve(_module.filters.name),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<LootTemplateRow<PickpocketingLootTemplateKey>>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: SharedLootTemplateDetailView.buildColumns(context),
        onRowDoubleTap: (row) => _navigateToDetail(key: row.key),
        onRowSecondaryTapDownWithDetails: (row, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: row.key),
            onCopy: () => _copy(row),
            onDelete: () => _destroy(row),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(LootTemplateRow<PickpocketingLootTemplateKey> row) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(row));

  Future<void> _destroy(LootTemplateRow<PickpocketingLootTemplateKey> row) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(row));

  void _navigateToDetail({PickpocketingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: PickpocketingLootTemplateDetailRoute(
        pickpocketingLootTemplateKey: key,
      ),
      parentMenu: _module.menu,
    );
  }
}
