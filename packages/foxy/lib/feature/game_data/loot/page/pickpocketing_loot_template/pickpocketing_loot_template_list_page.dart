import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/page/loot_template/shared_loot_template_detail_view.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_global_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.pickpocketingLootTemplate,
  entity: PickpocketingLootTemplateEntity,
  filters: (entry: '模板编号（Entry）', name: '物品名称（name）'),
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
  final viewModel = GetIt.instance.get<SharedLootGlobalListViewModel>(
    param1: SharedLootKind.pickpocketing,
  );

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
        controller: viewModel.filterEntryController,
        placeholder: _module.filters.entry,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterNameController,
        placeholder: _module.filters.name,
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
      table: FoxyDataTable<SharedLootBriefRow>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: viewModel.items.value,
        columns: SharedLootTemplateDetailView.buildColumns(),
        onRowDoubleTap: (row) => _navigateToDetail(key: _keyOf(row)),
        onRowSecondaryTapDownWithDetails: (row, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: _keyOf(row)),
            onCopy: () => _copy(row),
            onDelete: () => _destroy(row),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SharedLootBriefRow row) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
    if (!confirmed) return;
    try {
      await viewModel.copy(row);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(SharedLootBriefRow row) async {
    final confirmed = await DialogUtil.instance.confirmDelete();
    if (!confirmed) return;
    try {
      await viewModel.destroy(row);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  PickpocketingLootTemplateKey _keyOf(SharedLootBriefRow row) {
    return PickpocketingLootTemplateKey(entry: row.entry, item: row.item);
  }

  void _navigateToDetail({PickpocketingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: PickpocketingLootTemplateDetailRoute(
        pickpocketingLootTemplateKey: key,
      ),
      parentMenu: _module.menu,
    );
  }
}
