import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/fishing_loot_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class FishingLootTemplateListPage extends StatefulWidget {
  const FishingLootTemplateListPage({super.key});

  @override
  State<FishingLootTemplateListPage> createState() =>
      _FishingLootTemplateListPageState();
}

class _FishingLootTemplateListPageState
    extends State<FishingLootTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<FishingLootTemplateListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '钓鱼掉落列表',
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
        placeholder: '模板编号（Entry）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: '物品编号（Item）',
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
      table: FoxyDataTable<BriefFishingLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: '区域',
            width: 180,
            cell: (_, template) => Text(
              template.areaName.isNotEmpty
                  ? '${template.areaName} (${template.entry})'
                  : template.entry.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: '物品/行标识',
            cell: (context, template) {
              final qualityColor = ItemQualityColor.ofContext(
                context,
                template.itemQuality,
              );
              if (template.reference != 0 || template.displayName.isEmpty) {
                return Text(
                  template.item.toString(),
                  style: TextStyle(color: qualityColor),
                );
              }
              return FoxyIconText(
                iconPath: template.itemIcon,
                name: template.displayName,
                nameColor: qualityColor,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: '关联',
            width: 120,
            cell: (_, template) => Text(template.reference.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '几率',
            width: 120,
            cell: (_, template) =>
                Text('${template.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: '最小数量',
            width: 120,
            cell: (_, template) => Text(template.minCount.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '最大数量',
            width: 120,
            cell: (_, template) => Text(template.maxCount.toString()),
          ),
        ],
        onRowDoubleTap: (template) => _navigateToDetail(key: template.key),
        onRowSecondaryTapDownWithDetails: (template, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: const Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(key: template.key),
                child: const Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: const Icon(LucideIcons.copy, size: 16),
                onPressed: () => _copy(template.key),
                child: const Text('复制'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: const Icon(LucideIcons.trash, size: 16),
                onPressed: () => _destroy(template.key),
                child: const Text('删除'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _copy(FishingLootTemplateKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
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

  Future<void> _destroy(FishingLootTemplateKey key) async {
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

  void _navigateToDetail({FishingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: FishingLootTemplateDetailRoute(fishingLootTemplateKey: key),
      parentMenu: RouterMenu.fishingLootTemplate,
    );
  }
}
