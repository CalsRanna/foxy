import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/item_enchantment_template_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '随机附魔列表',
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
        controller: viewModel.entryController,
        placeholder: '编号（entry）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.enchController,
        placeholder: '附魔编号（ench）',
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
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '附魔组 ID',
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '引用类型',
            width: 120,
            cell: (_, item) => Text(item.referenceKindLabel),
          ),
          FoxyTableColumn.fixed(
            label: '词缀 ID',
            width: 120,
            cell: (_, item) => Text(item.ench.toString()),
          ),
          FoxyTableColumn.flex(
            label: '词缀名称',
            cell: (_, item) => Text(
              item.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '几率',
            width: 120,
            cell: (_, item) => Text('${item.chance.toStringAsFixed(2)}%'),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: const Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(key: item.key),
                child: const Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: const Icon(LucideIcons.trash, size: 16),
                onPressed: () => _destroy(item.key),
                child: const Text('删除'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _destroy(ItemEnchantmentTemplateKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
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

  void _navigateToDetail({ItemEnchantmentTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ItemEnchantmentTemplateDetailRoute(
        itemEnchantmentTemplateKey: key,
      ),
      parentMenu: RouterMenu.itemEnchantmentTemplate,
    );
  }
}
