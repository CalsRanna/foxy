import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_global_list_view_model.dart';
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
  menu: RouterMenu.gossipMenuOption,
  entity: GossipMenuOptionEntity,
  filters: (
    menuId: FoxyFilterMessages.gossipMenuOptionMenuid,
    optionText: FoxyFilterMessages.gossipMenuOptionOptiontext,
    actionMenuId: FoxyFilterMessages.gossipMenuOptionActionmenuid,
  ),
);

/// Standalone global list page for `gossip_menu_option`.
@RoutePage()
class GossipMenuOptionListPage extends StatefulWidget {
  const GossipMenuOptionListPage({super.key});

  @override
  State<GossipMenuOptionListPage> createState() =>
      _GossipMenuOptionListPageState();
}

class _GossipMenuOptionListPageState extends State<GossipMenuOptionListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GossipMenuOptionGlobalListViewModel>();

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
        includeFallback: true,
        controller: viewModel.filterMenuIdController,
        placeholder: context.t.resolve(_module.filters.menuId),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterOptionTextController,
        placeholder: context.t.resolve(_module.filters.optionText),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        includeFallback: true,
        controller: viewModel.filterActionMenuIdController,
        placeholder: context.t.resolve(_module.filters.actionMenuId),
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
      table: FoxyDataTable<BriefGossipMenuOptionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenuOption.columns.menuId,
            width: 120,
            cell: (_, item) => Text(item.menuId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenuOption.columns.optionId,
            width: 120,
            cell: (_, item) => Text(item.optionId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenuOption.columns.type,
            width: 140,
            cell: (context, item) => Text(
              context.t.resolveOr(
                GossipMenuOptionConstants.gossipOptionTypes[item.optionType],
                item.optionType.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gossipMenuOption.columns.optionText,
            cell: (_, item) {
              final text = item.displayText;
              return Text(
                text.isNotEmpty ? text : '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gossipMenuOption.columns.targetMenuId,
            width: 120,
            cell: (_, item) => Text(
              item.actionMenuId > 0 ? item.actionMenuId.toString() : '-',
            ),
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

  Future<void> _copy(GossipMenuOptionKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(GossipMenuOptionKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({GossipMenuOptionKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: GossipMenuOptionDetailRoute(gossipMenuOptionKey: key),
      parentMenu: _module.menu,
    );
  }
}
