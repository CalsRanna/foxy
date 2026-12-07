import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Embedded SmartAI (`smart_scripts`) sub-tab for a creature (`sourceType = 0`)
/// or gameobject (`sourceType = 1`).
///
/// Reuses [SmartScriptListViewModel] and [SmartScriptDetailRoute] so the full
/// dynamic SmartAI editor stays in one place.
class EntitySmartScriptView extends StatefulWidget {
  final int entryOrGuid;
  final int sourceType;

  const EntitySmartScriptView({
    super.key,
    required this.entryOrGuid,
    required this.sourceType,
  });

  @override
  State<EntitySmartScriptView> createState() => _EntitySmartScriptViewState();
}

class _EntitySmartScriptViewState extends State<EntitySmartScriptView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SmartScriptListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) => FoxyTableSection(
        card: false,
        onCreate: () => _openDetail(),
        createEnabled: widget.entryOrGuid != 0,
        page: viewModel.page.value,
        total: viewModel.total.value,
        onPageChange: viewModel.paginate,
        table: FoxyDataTable<BriefSmartScriptEntity>(
          queryVersion: viewModel.queryVersion.value,
          loading: viewModel.loading.value,
          pinnedRowCount: 1,
          rows: viewModel.items.value,
          columns: [
            FoxyTableColumn.fixed(
              label: '序号',
              width: 120,
              cell: (_, item) => Text('${item.id} (${item.link})'),
            ),
            FoxyTableColumn.fixed(
              label: '事件',
              width: 180,
              cell: (_, item) => Text(
                SmartScriptConstants.eventTypes[item.eventType] ??
                    item.eventType.toString(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.fixed(
              label: '动作',
              width: 180,
              cell: (_, item) => Text(
                SmartScriptConstants.actionTypes[item.actionType] ??
                    item.actionType.toString(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.fixed(
              label: '目标',
              width: 160,
              cell: (_, item) => Text(
                SmartScriptConstants.targetTypes[item.targetType] ??
                    item.targetType.toString(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: '注释',
              cell: (_, item) => Text(
                item.comment.isNotEmpty ? item.comment : '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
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
  void didUpdateWidget(covariant EntitySmartScriptView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entryOrGuid != widget.entryOrGuid ||
        oldWidget.sourceType != widget.sourceType) {
      _syncFilters();
      if (widget.entryOrGuid != 0) viewModel.search();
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
    _syncFilters();
    if (widget.entryOrGuid != 0) {
      viewModel.initSignals();
    }
  }

  Future<void> _copy(SmartScriptKey key) async {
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

  Future<void> _destroy(SmartScriptKey key) async {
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

  void _openDetail({SmartScriptKey? key}) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: SmartScriptDetailRoute(
        scriptKey: key,
        initialEntryOrGuid: key == null ? widget.entryOrGuid : null,
        initialSourceType: key == null ? widget.sourceType : null,
      ),
      menu: RouterMenu.smartScript,
      onPopped: () {
        if (mounted && widget.entryOrGuid != 0) viewModel.search();
      },
    );
  }

  void _syncFilters() {
    viewModel.entryOrGuidController.init(widget.entryOrGuid.toString());
    viewModel.sourceTypeController.init(widget.sourceType.toString());
  }
}
