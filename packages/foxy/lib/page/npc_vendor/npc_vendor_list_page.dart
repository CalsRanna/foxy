import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/npc_vendor_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/creature_template/npc_vendor_form_fields.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/npc_vendor_global_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Global lookup & in-place editor page for `npc_vendor`.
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
      title: 'NPC 商人列表',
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

  Widget _buildDialogForm() {
    return NpcVendorFormFields(
      entryController: viewModel.entryController,
      slotController: viewModel.slotController,
      itemController: viewModel.itemController,
      maxcountController: viewModel.maxcountController,
      incrtimeController: viewModel.incrtimeController,
      extendedCostController: viewModel.extendedCostController,
      verifiedBuildController: viewModel.verifiedBuildController,
      useCreaturePicker: true,
    );
  }

  List<Widget> _buildFilters() {
    return [
      FoxyStringInput(
        controller: viewModel.filterEntryController,
        placeholder: '生物编号（entry）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterItemController,
        placeholder: '物品编号（item）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterItemNameController,
        placeholder: '物品名称（name）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.filterExtendedCostController,
        placeholder: '扩展价格（ExtendedCost）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    return FoxyTableSection(
      onCreate: _showCreateDialog,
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
            label: '生物 ID',
            width: 120,
            mono: true,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '插槽',
            width: 120,
            mono: true,
            cell: (_, item) => Text(item.slot.toString()),
          ),
          FoxyTableColumn.flex(
            label: '物品',
            cell: (context, item) {
              final color = ItemQualityColor.ofContext(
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
            label: '限量',
            width: 120,
            mono: true,
            cell: (_, item) =>
                Text(item.maxcount == 0 ? '无限' : item.maxcount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '扩展价格',
            width: 120,
            mono: true,
            cell: (_, item) => Text(
              item.extendedCost > 0 ? item.extendedCost.toString() : '-',
            ),
          ),
        ],
        onRowDoubleTap: _openEditDialog,
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditDialog(item),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
            extraItems: [
              ShadContextMenuItem(
                leading: const Icon(
                  LucideIcons.externalLink,
                  size: FoxyIconSize.md,
                ),
                onPressed: () => _openCreature(item.entry),
                child: const Text('打开所属生物'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _destroy(NpcVendorKey key) async {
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

  void _openCreature(int creatureId) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: CreatureTemplateDetailRoute(creatureTemplateKey: creatureId),
      menu: RouterMenu.creatureTemplate,
    );
  }

  Future<void> _openEditDialog(BriefNpcVendorEntity item) async {
    try {
      await viewModel.edit(item.key);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '编辑商人商品',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showCreateDialog() {
    viewModel.create();
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增商人商品',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }
}
