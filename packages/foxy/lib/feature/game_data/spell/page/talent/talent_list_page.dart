import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy/feature/game_data/spell/view_model/talent_list_view_model.dart';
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
  menu: RouterMenu.talent,
  entity: TalentEntity,
  filters: (
    id: FoxyFilterMessages.broadcastTextId,
    spell: FoxyFilterMessages.talentSpellRank,
  ),
);

@RoutePage()
class TalentListPage extends StatefulWidget {
  const TalentListPage({super.key});

  @override
  State<TalentListPage> createState() => _TalentListPageState();
}

class _TalentListPageState extends State<TalentListPage> with DialogErrorState {
  final viewModel = GetIt.instance.get<TalentListViewModel>();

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
        controller: viewModel.spellController,
        placeholder: context.t.resolve(_module.filters.spell),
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
      table: FoxyDataTable<BriefTalentEntity>(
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
            label: context.t.modules.talent.columns.talentPage,
            width: 160,
            cell: (_, item) => FoxyIconText(
              iconPath: item.tabTextureFilename,
              name: item.displayTabName,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.talent.columns.layer,
            width: 120,
            cell: (_, item) => Text(item.tierId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.talent.columns.columns,
            width: 120,
            cell: (_, item) => Text(item.columnIndex.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.talent.columns.spell,
            cell: (_, item) => FoxyIconText(
              iconPath: item.textureFilename,
              name: item.displaySpellName,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.talent.columns.magicDescription,
            cell: (_, item) => Text(
              item.displaySpellDescription,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

  Future<void> _copy(int key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: TalentDetailRoute(talentKey: key),
      parentMenu: _module.menu,
    );
  }
}
