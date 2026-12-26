import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.fishingLootTemplate,
  entity: FishingLootTemplateEntity,
  filters: (
    entry: '模板编号（Entry）',
    areaName: '区域名称（AreaName_lang_zhCN）',
    name: '物品名称（name）',
  ),
);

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
        controller: viewModel.areaNameController,
        placeholder: _module.filters.areaName,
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
              if (template.reference > 0) {
                return Text(
                  '(R) 引用掉落模板 #${template.reference}',
                  style: TextStyle(
                    color: FoxyTheme.colorsOf(context).mutedForeground,
                  ),
                );
              }
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                template.itemQuality,
              );
              if (template.displayName.isEmpty) {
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
            label: '引用模板',
            width: 120,
            cell: (_, template) => Text(
              template.reference > 0 ? template.reference.toString() : '-',
            ),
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
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: template.key),
            onCopy: () => _copy(template.key),
            onDelete: () => _destroy(template.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(FishingLootTemplateKey key) async {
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

  Future<void> _destroy(FishingLootTemplateKey key) async {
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

  void _navigateToDetail({FishingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: FishingLootTemplateDetailRoute(fishingLootTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
