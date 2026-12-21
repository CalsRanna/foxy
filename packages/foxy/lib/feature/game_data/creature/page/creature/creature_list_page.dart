import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_view.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class CreatureListPage extends StatelessWidget {
  const CreatureListPage({super.key});

  @override
  Widget build(BuildContext context) => const CreatureListView();
}

class CreatureListView extends StatefulWidget {
  final int? templateId;

  const CreatureListView({super.key, this.templateId});

  @override
  State<CreatureListView> createState() => _CreatureListViewState();
}

class _CreatureListViewState extends State<CreatureListView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureListViewModel>();
  CreatureDetailViewModel? _editor;

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    if (widget.templateId != null) {
      return SignalBuilder(builder: (_) => _buildTable());
    }
    return FoxyListPageLayout(
      title: '生物实例列表',
      filters: _buildFilters(),
      onSearch: viewModel.search,
      onReset: viewModel.reset,
      child: SignalBuilder(builder: (_) => _buildTable()),
    );
  }

  @override
  void dispose() {
    _editor?.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final templateId = widget.templateId;
    if (templateId != null) {
      if (templateId <= 0) return;
      viewModel.idController.init(templateId);
    }
    viewModel.initSignals();
  }

  List<Widget> _buildFilters() {
    return [
      FoxyIntFilterInput(
        controller: viewModel.guidController,
        placeholder: 'GUID（guid）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.idController,
        placeholder: '生物模板（id）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.mapIdController,
        placeholder: '地图（map）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.zoneIdController,
        placeholder: '区域（zoneId）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.areaIdController,
        placeholder: '子区域（areaId）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: widget.templateId == null,
      onCreate: _openEditor,
      createEnabled: widget.templateId != 0,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: 'GUID',
            width: 120,
            cell: (_, creature) => Text(creature.guid.toString()),
          ),
          if (widget.templateId == null)
            FoxyTableColumn.fixed(
              label: '模板编号',
              width: 120,
              cell: (_, creature) => Text(creature.id.toString()),
            ),
          FoxyTableColumn.fixed(
            label: '地图',
            width: 120,
            cell: (_, creature) => Text(creature.mapId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '区域',
            width: 120,
            cell: (_, creature) => Text(creature.zoneId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '子区域',
            width: 120,
            cell: (_, creature) => Text(creature.areaId.toString()),
          ),
          FoxyTableColumn.flex(
            label: '坐标（X, Y, Z）',
            cell: (_, creature) => Text(
              '${creature.positionX.toStringAsFixed(2)}, '
              '${creature.positionY.toStringAsFixed(2)}, '
              '${creature.positionZ.toStringAsFixed(2)}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '刷新时间（秒）',
            width: 125,
            cell: (_, creature) => Text(creature.spawnTimeSecs.toString()),
          ),
        ],
        onRowDoubleTap: (creature) => _openEditor(key: creature.key),
        onRowSecondaryTapDownWithDetails: (creature, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _openEditor(key: creature.key),
            onCopy: () => _copy(creature.key),
            onDelete: () => _destroy(creature.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(int key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条记录吗？',
      confirmText: '复制',
    );
    if (!confirmed || !mounted) return;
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
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } on ValidationException {
      if (mounted) DialogUtil.instance.error('请先在实例详情页删除附加属性。');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _openEditor({int? key}) async {
    final templateId = widget.templateId;
    if (templateId == null) {
      GetIt.instance.get<RouterFacade>().navigateToDetail(
        route: CreatureDetailRoute(creatureKey: key),
        parentMenu: RouterMenu.creature,
      );
      return;
    }

    final editor = _editor ??= GetIt.instance.get<CreatureDetailViewModel>();
    if (editor.loading.value || editor.submitting.value) return;
    try {
      await editor.initSignals(key: key);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    if (key == null) editor.idController.init(templateId);

    await DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: key == null ? '新增生物实例' : '编辑生物实例',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: editor.submitting,
          editing: key != null,
          onSubmit: () async {
            await editor.persist();
            if (mounted) await viewModel.paginate(viewModel.page.value);
          },
        ),
        child: CreatureDialogForm(viewModel: editor),
      ),
    );
  }
}
