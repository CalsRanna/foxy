import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/item_extended_cost_entity.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_list_view_model.dart';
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
  menu: RouterMenu.itemExtendedCost,
  entity: ItemExtendedCostEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    itemName: FoxyFilterMessages.itemExtendedCostName,
  ),
);

@RoutePage()
class ItemExtendedCostListPage extends StatefulWidget {
  const ItemExtendedCostListPage({super.key});

  @override
  State<ItemExtendedCostListPage> createState() =>
      _ItemExtendedCostListPageState();
}

class _ItemExtendedCostListPageState extends State<ItemExtendedCostListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ItemExtendedCostListViewModel>();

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
        controller: viewModel.itemNameController,
        placeholder: context.t.resolve(_module.filters.itemName),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  /// Item-name column: icon + quality-colored name, or plain text when the
  /// slot has no item (no empty icon placeholder).
  FoxyTableColumn<BriefItemExtendedCostEntity> _buildItemColumn(
    String label,
    int index,
  ) {
    return FoxyTableColumn.flex(
      label: label,
      cell: (context, item) {
        final itemId = index == 0 ? item.itemID0 : item.itemID1;
        if (itemId == 0) {
          return Text(item.displayItemName(index));
        }
        final qualityColor = FoxyTheme.itemQualityColorOf(
          context,
          item.displayItemQuality(index),
        );
        return FoxyIconText(
          iconPath: item.displayItemIcon(index),
          name: item.displayItemName(index),
          nameColor: qualityColor,
        );
      },
    );
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefItemExtendedCostEntity>(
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
            label: context.t.modules.itemExtendedCost.columns.honours,
            width: 120,
            cell: (_, item) => Text(item.honorPoints.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemExtendedCost.columns.arenaPoints,
            width: 120,
            cell: (_, item) => Text(item.arenaPoints.toString()),
          ),
          _buildItemColumn(context.t.modules.itemExtendedCost.firstItem, 0),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemExtendedCost.columns.firstItemCount,
            width: 120,
            cell: (_, item) => Text(item.displayItemCount(0)),
          ),
          _buildItemColumn(context.t.modules.itemExtendedCost.secondItem, 1),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemExtendedCost.columns.secondItemCount,
            width: 120,
            cell: (_, item) => Text(item.displayItemCount(1)),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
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
      route: ItemExtendedCostDetailRoute(itemExtendedCostKey: key),
      parentMenu: _module.menu,
    );
  }
}
