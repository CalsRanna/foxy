import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_global_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.npcVendor,
  entity: NpcVendorEntity,
  filters: (
    entry: FoxyFilterMessages.npcVendorEntryName,
    item: FoxyFilterMessages.npcVendorItemName,
    extendedCost: FoxyFilterMessages.npcVendorExtendedcost,
  ),
);

/// Standalone global list page for `npc_vendor`.
@RoutePage()
class NpcVendorListPage extends StatefulWidget {
  const NpcVendorListPage({super.key});

  @override
  State<NpcVendorListPage> createState() => _NpcVendorListPageState();
}

class _NpcVendorListPageState extends State<NpcVendorListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<NpcVendorGlobalListViewModel>();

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
      FoxyStringInput(
        controller: viewModel.filterEntryController,
        placeholder: context.t.resolve(_module.filters.entry),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterItemController,
        placeholder: context.t.resolve(_module.filters.item),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.filterExtendedCostController,
        placeholder: context.t.resolve(_module.filters.extendedCost),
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
      table: FoxyDataTable<BriefNpcVendorEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.npcVendor.columns.biologicalTemplateId,
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.npcVendor.columns.vendorName,
            width: 180,
            cell: (_, item) => Text(
              item.displayCreatureName.isEmpty ? '-' : item.displayCreatureName,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.npcVendor.columns.sortingCommodities,
            width: 120,
            cell: (_, item) => Text(item.slot.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.npcVendor.columns.itemOrList,
            cell: (context, item) {
              if (item.item < 0) return Text(item.displayNameFor(context.t));
              final color = FoxyTheme.itemQualityColorOf(
                context,
                item.itemQuality,
              );
              final displayName = item.displayNameFor(context.t);
              if (displayName.isEmpty) {
                return Text(
                  item.item.toString(),
                  style: TextStyle(color: color),
                );
              }
              return FoxyIconText(
                iconPath: item.itemIcon,
                name: '$displayName (${item.item})',
                nameColor: color,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.npcVendor.columns.inventoryCeiling,
            width: 120,
            cell: (_, item) => Text(
              item.maxcount == 0
                  ? context.t.modules.npcVendor.unlimited
                  : item.maxcount.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.npcVendor.columns.extendedCostId,
            width: 120,
            cell: (_, item) => Text(
              item.extendedCost > 0 ? item.extendedCost.toString() : '-',
            ),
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
            extraItems: [
              ShadContextMenuItem(
                leading: const Icon(
                  HugeIcons.strokeRoundedExternalLink,
                  size: FoxyTheme.iconSizeMd,
                ),
                onPressed: () => _openCreature(item.entry),
                child: Text(context.t.modules.npcVendor.openCreatureTemplate),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _destroy(NpcVendorKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({NpcVendorKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: NpcVendorDetailRoute(npcVendorKey: key),
      parentMenu: _module.menu,
    );
  }

  void _openCreature(int creatureId) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: CreatureTemplateDetailRoute(creatureTemplateKey: creatureId),
      menu: RouterMenu.creatureTemplate,
    );
  }
}
