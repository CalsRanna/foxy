import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Fishing loot sub-tab (`fishing_loot_template`) inside [AreaTableDetailPage].
///
/// Reuses [FishingLootTemplateListViewModel] and
/// [FishingLootTemplateDetailRoute] so there is only one form definition across
/// the dual entries.
class AreaTableFishingLootView extends StatefulWidget {
  final int areaId;

  const AreaTableFishingLootView({super.key, required this.areaId});

  @override
  State<AreaTableFishingLootView> createState() =>
      _AreaTableFishingLootViewState();
}

class _AreaTableFishingLootViewState extends State<AreaTableFishingLootView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<FishingLootTemplateListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) => FoxyTableSection(
        card: false,
        onCreate: () => _openDetail(),
        createEnabled: widget.areaId > 0,
        page: viewModel.page.value,
        total: viewModel.total.value,
        onPageChange: viewModel.paginate,
        table: FoxyDataTable<BriefFishingLootTemplateEntity>(
          queryVersion: viewModel.queryVersion.value,
          loading: viewModel.loading.value,
          pinnedRowCount: 1,
          rows: viewModel.items.value,
          columns: [
            FoxyTableColumn.flex(
              label: '物品/行标识',
              cell: (context, item) {
                if (item.reference > 0) {
                  return Text(
                    '(R) 引用掉落模板 #${item.reference}',
                    style: TextStyle(
                      color: FoxyTheme.colorsOf(context).mutedForeground,
                    ),
                  );
                }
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
                  name: item.displayName,
                  nameColor: color,
                );
              },
            ),
            FoxyTableColumn.fixed(
              label: '引用模板',
              width: 120,
              cell: (_, item) =>
                  Text(item.reference > 0 ? item.reference.toString() : '-'),
            ),
            FoxyTableColumn.fixed(
              label: '几率',
              width: 120,
              cell: (_, item) => Text('${item.chance.toStringAsFixed(2)}%'),
            ),
            FoxyTableColumn.fixed(
              label: '组 ID',
              width: 120,
              cell: (_, item) => Text(item.groupId.toString()),
            ),
            FoxyTableColumn.fixed(
              label: '数量范围',
              width: 120,
              cell: (_, item) => Text('${item.minCount} - ${item.maxCount}'),
            ),
          ],
          onRowDoubleTap: (item) => _openDetail(key: item.key),
          onRowSecondaryTapDownWithDetails: (item, details) {
            FoxyContextMenu.showRecordActions(
              context: context,
              position: details.globalPosition,
              onEdit: () => _openDetail(key: item.key),
              onCopy: () => _copy(item.key),
              onDelete: () => _destroy(item.key),
              busy: viewModel.submitting.value,
            );
          },
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AreaTableFishingLootView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.areaId != widget.areaId && widget.areaId > 0) {
      viewModel.entryController.init(widget.areaId);
      viewModel.search();
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.areaId > 0) {
      viewModel.entryController.init(widget.areaId);
      viewModel.initSignals();
    }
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

  void _openDetail({FishingLootTemplateKey? key}) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: FishingLootTemplateDetailRoute(
        fishingLootTemplateKey: key,
        initialEntry: key == null ? widget.areaId : null,
      ),
      menu: RouterMenu.fishingLootTemplate,
      onPopped: () {
        if (mounted && widget.areaId > 0) viewModel.search();
      },
    );
  }
}
