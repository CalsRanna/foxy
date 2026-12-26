import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_global_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.npcVendor,
  entity: NpcVendorEntity,
  filters: (
    entry: '生物编号或名称（entry / name）',
    item: '物品编号或名称（item / name）',
    extendedCost: '购买条件 ID（ExtendedCost）',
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
      FoxyStringInput(
        controller: viewModel.filterEntryController,
        placeholder: _module.filters.entry,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterItemController,
        placeholder: _module.filters.item,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.filterExtendedCostController,
        placeholder: _module.filters.extendedCost,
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
        pinnedRowCount: 1,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: '生物模板 ID',
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '商人名称',
            width: 180,
            cell: (_, item) => Text(
              item.displayCreatureName.isEmpty ? '-' : item.displayCreatureName,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '商品排序',
            width: 120,
            cell: (_, item) => Text(item.slot.toString()),
          ),
          FoxyTableColumn.flex(
            label: '物品',
            cell: (context, item) {
              final color = FoxyTheme.itemQualityColorOf(
                context,
                item.itemQuality,
              );
              if (item.displayName.isEmpty) {
                return Text(
                  item.item.toString(),
                  style: TextStyle(color: color),
                );
              }
              return FoxyIconText(
                iconPath: item.itemIcon,
                name: '${item.displayName} (${item.item})',
                nameColor: color,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '库存上限',
            width: 120,
            cell: (_, item) =>
                Text(item.maxcount == 0 ? '无限' : item.maxcount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '购买条件 ID',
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
                  LucideIcons.externalLink,
                  size: FoxyTheme.iconSizeMd,
                ),
                onPressed: () => _openCreature(item.entry),
                child: const Text('打开所属生物模板'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _destroy(NpcVendorKey key) async {
    final confirmed = await DialogUtil.instance.confirmDelete();
    if (!confirmed || !mounted) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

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
