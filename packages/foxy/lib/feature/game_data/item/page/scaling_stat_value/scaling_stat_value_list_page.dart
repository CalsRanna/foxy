import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/scaling_stat_value_entity.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_value_list_view_model.dart';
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
  menu: RouterMenu.scalingStatValue,
  entity: ScalingStatValueEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    charlevel: FoxyFilterMessages.scalingStatValueCharlevel,
  ),
);

@RoutePage()
class ScalingStatValueListPage extends StatefulWidget {
  const ScalingStatValueListPage({super.key});

  @override
  State<ScalingStatValueListPage> createState() =>
      _ScalingStatValueListPageState();
}

class _ScalingStatValueListPageState extends State<ScalingStatValueListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ScalingStatValueListViewModel>();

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
      FoxyIntFilterInput(
        controller: viewModel.charlevelController,
        placeholder: context.t.resolve(_module.filters.charlevel),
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
      table: FoxyDataTable<BriefScalingStatValueEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.roleLevel,
            cell: (_, item) => Text(item.charlevel.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.mainBudget,
            cell: (_, item) => Text(item.primaryBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.levelIiiBudget,
            cell: (_, item) => Text(item.tertiaryBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.shoulderBudget,
            cell: (_, item) => Text(item.shoulderBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.apparelBudget,
            cell: (_, item) => Text(item.trinketBudget.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.scalingStatValue.columns.singleArmBudget,
            cell: (_, item) => Text(item.weaponBudget1H.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .scalingStatValue
                .columns
                .longRangeWeaponsBudget,
            cell: (_, item) => Text(item.rangedBudget.toString()),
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
      route: ScalingStatValueDetailRoute(scalingStatValueKey: key),
      parentMenu: _module.menu,
    );
  }
}
