import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_list_view_model.dart';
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
  menu: RouterMenu.itemEnchantmentTemplate,
  entity: ItemEnchantmentTemplateEntity,
  filters: (
    entry: FoxyFilterMessages.creatureTemplateEntry,
    ench: FoxyFilterMessages.itemEnchantmentTemplateEnch,
  ),
);

@RoutePage()
class ItemEnchantmentTemplateListPage extends StatefulWidget {
  const ItemEnchantmentTemplateListPage({super.key});

  @override
  State<ItemEnchantmentTemplateListPage> createState() =>
      _ItemEnchantmentTemplateListPageState();
}

class _ItemEnchantmentTemplateListPageState
    extends State<ItemEnchantmentTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ItemEnchantmentTemplateListViewModel>();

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
        controller: viewModel.enchController,
        placeholder: context.t.resolve(_module.filters.ench),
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
      table: FoxyDataTable<BriefItemEnchantmentTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.itemEnchantmentTemplate.columns.iD,
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label:
                context.t.modules.itemEnchantmentTemplate.columns.referenceType,
            width: 120,
            cell: (_, item) => Text(context.t.resolve(item.referenceKindLabel)),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemEnchantmentTemplate.columns.phraseId,
            width: 120,
            cell: (_, item) => Text(item.ench.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.itemEnchantmentTemplate.columns.threadName,
            cell: (_, item) => Text(
              item.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.itemEnchantmentTemplate.columns.chance,
            width: 120,
            cell: (_, item) => Text('${item.chance.toStringAsFixed(2)}%'),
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

  Future<void> _destroy(ItemEnchantmentTemplateKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({ItemEnchantmentTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ItemEnchantmentTemplateDetailRoute(
        itemEnchantmentTemplateKey: key,
      ),
      parentMenu: _module.menu,
    );
  }
}
