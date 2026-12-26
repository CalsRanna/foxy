import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_helpers.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.itemTemplate,
  entity: ItemTemplateEntity,
  filters: (entry: '编号（entry）', name: '名称（name）'),
);

@RoutePage()
class ItemTemplateListPage extends StatefulWidget {
  const ItemTemplateListPage({super.key});

  @override
  State<ItemTemplateListPage> createState() => _ItemTemplateListPageState();
}

class _ItemTemplateListPageState extends State<ItemTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ItemTemplateListViewModel>();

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
        controller: viewModel.entryController,
        placeholder: _module.filters.entry,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: _module.filters.name,
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final templates = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefItemTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.flex(
            label: '名称',
            cell: (context, item) {
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                item.quality,
              );
              return FoxyIconText(
                iconPath: item.inventoryIcon,
                name: item.displayName,
                nameColor: qualityColor,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '类别',
            width: 120,
            cell: (_, item) => Text(ItemHelpers.getItemClassName(item.classId)),
          ),
          FoxyTableColumn.fixed(
            label: '子类别',
            width: 120,
            cell: (_, item) => Text(
              ItemHelpers.getItemSubclassName(item.classId, item.subclass),
            ),
          ),
          FoxyTableColumn.fixed(
            label: '装备部位',
            width: 120,
            cell: (_, item) =>
                Text(ItemHelpers.getItemInventoryTypeName(item.inventoryType)),
          ),
          FoxyTableColumn.fixed(
            label: '物品等级',
            width: 120,
            cell: (_, item) => Text(item.itemLevel.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '需求等级',
            width: 120,
            cell: (_, item) => Text(item.requiredLevel.toString()),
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

  Future<void> _copy(int key) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
    if (!confirmed) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(int key) async {
    final confirmed = await DialogUtil.instance.confirmDelete();
    if (!confirmed) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ItemTemplateDetailRoute(itemTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
