import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/pool_template_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_template_list_view_model.dart';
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
  menu: RouterMenu.poolTemplate,
  entity: PoolTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureTemplateEntry,
    description: FoxyFilterMessages.spellGroupDescription,
  ),
);

@RoutePage()
class PoolTemplateListPage extends StatefulWidget {
  const PoolTemplateListPage({super.key});

  @override
  State<PoolTemplateListPage> createState() => _PoolTemplateListPageState();
}

class _PoolTemplateListPageState extends State<PoolTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<PoolTemplateListViewModel>();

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
        controller: viewModel.entryController,
        placeholder: context.t.resolve(_module.filters.entry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.descriptionController,
        placeholder: context.t.resolve(_module.filters.description),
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
      table: FoxyDataTable<BriefPoolTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.poolTemplate.columns.refreshCaps,
            width: 120,
            cell: (_, item) => Text(
              item.maxLimit == 0
                  ? context.t.modules.poolTemplate.unlimited
                  : item.maxLimit.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.description,
            cell: (_, item) => Text(
              item.description.isEmpty ? '-' : item.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.entry),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.entry),
            onCopy: () => _copy(item.entry),
            onDelete: () => _destroy(item.entry),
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
      route: PoolTemplateDetailRoute(poolTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
