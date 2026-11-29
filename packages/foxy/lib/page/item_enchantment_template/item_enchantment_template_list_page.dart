import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/brief_item_enchantment_template_entity.dart';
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
    final children = [
      FoxyHeader('随机附魔列表'),
      _buildFilter(),
      Expanded(child: SignalBuilder(builder: (_) => _buildTable())),
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: children,
      ),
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

  Widget _buildFilter() {
    final entryInput = FoxyStringInput(
      controller: viewModel.entryController,
      placeholder: 'entry',
      onSubmitted: (_) => viewModel.search(),
    );
    final enchInput = FoxyStringInput(
      controller: viewModel.enchController,
      placeholder: 'ench',
      onSubmitted: (_) => viewModel.search(),
    );
    final searchButton = ShadButton(
      onPressed: viewModel.search,
      size: ShadButtonSize.sm,
      child: const Text('查询'),
    );
    final resetButton = ShadButton.ghost(
      onPressed: viewModel.reset,
      size: ShadButtonSize.sm,
      child: const Text('重置'),
    );
    final actions = Row(spacing: 16, children: [searchButton, resetButton]);
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 16,
        children: [
          Expanded(child: entryInput),
          Expanded(child: enchInput),
          Expanded(flex: 2, child: actions),
        ],
      ),
    );
  }

  Widget _buildTable() {
    final createButton = ShadButton(
      onPressed: () => _navigateToDetail(),
      child: const Text('新增'),
    );
    final items = viewModel.items.value;
    final pagination = FoxyPagination(
      page: viewModel.page.value,
      pageSize: 50,
      total: viewModel.total.value,
      onChange: viewModel.paginate,
    );
    final toolbar = Row(children: [createButton, const Spacer(), pagination]);

    final table = FoxyDataTable<BriefItemEnchantmentTemplateEntity>(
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
          label: '词缀 ID',
          width: 120,
          cell: (_, item) => Text(item.ench.toString()),
        ),
        FoxyTableColumn.flex(
          label: '随机属性名',
          cell: (_, item) => Text(
            item.propertyName.isNotEmpty ? item.propertyName : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.flex(
          label: '随机后缀名',
          cell: (_, item) => Text(
            item.suffixName.isNotEmpty ? item.suffixName : '-',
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
      onRowDoubleTap: (item) =>
          _navigateToDetail(key: item.key, kind: _preferredKind(item)),
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () =>
                  _navigateToDetail(key: item.key, kind: _preferredKind(item)),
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
    );

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 16,
        children: [
          toolbar,
          Expanded(child: table),
        ],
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

  void _navigateToDetail({
    ItemEnchantmentTemplateKey? key,
    ItemEnchantmentKind kind = ItemEnchantmentKind.randomProperty,
  }) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ItemEnchantmentTemplateDetailRoute(
        itemEnchantmentTemplateKey: key,
        kind: kind,
      ),
      parentMenu: RouterMenu.itemEnchantmentTemplate,
    );
  }

  ItemEnchantmentKind _preferredKind(BriefItemEnchantmentTemplateEntity item) {
    if (item.propertyName.isEmpty && item.suffixName.isNotEmpty) {
      return ItemEnchantmentKind.randomSuffix;
    }
    return ItemEnchantmentKind.randomProperty;
  }
}
