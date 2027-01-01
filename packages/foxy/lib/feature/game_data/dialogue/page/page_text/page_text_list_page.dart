import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/dialogue/entity/page_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_list_view_model.dart';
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
  menu: RouterMenu.pageText,
  entity: PageTextEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    text: FoxyFilterMessages.pageTextText,
  ),
);

@RoutePage(name: 'PageTextListRoute')
class PageTextListPage extends StatefulWidget {
  const PageTextListPage({super.key});

  @override
  State<PageTextListPage> createState() => _PageTextListPageState();
}

class _PageTextListPageState extends State<PageTextListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<PageTextListViewModel>();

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
        controller: viewModel.textController,
        placeholder: context.t.resolve(_module.filters.text),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final pages = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefPageTextEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: pages,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, pageText) => Text(pageText.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.pageText.columns.text,
            cell: (_, pageText) => Text(
              pageText.displayText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.pageText.columns.nextPageId,
            width: 120,
            cell: (_, pageText) => Text(pageText.nextPageId.toString()),
          ),
        ],
        onRowDoubleTap: (pageText) => _navigateToDetail(key: pageText.key),
        onRowSecondaryTapDownWithDetails: (pageText, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: pageText.key),
            onCopy: () => _copy(pageText.key),
            onDelete: () => _destroy(pageText.key),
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
      route: PageTextDetailRoute(pageTextKey: key),
      parentMenu: _module.menu,
    );
  }
}
