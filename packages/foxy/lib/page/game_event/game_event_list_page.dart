import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/game_event_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/game_event_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class GameEventListPage extends StatefulWidget {
  const GameEventListPage({super.key});

  @override
  State<GameEventListPage> createState() => _GameEventListPageState();
}

class _GameEventListPageState extends State<GameEventListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<GameEventListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    final children = [
      FoxyHeader('世界事件列表'),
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
      controller: viewModel.eventEntryController,
      placeholder: '事件编号（eventEntry）',
      onSubmitted: (_) => viewModel.search(),
    );
    final descriptionInput = FoxyStringInput(
      controller: viewModel.descriptionController,
      placeholder: '描述（description）',
      onSubmitted: (_) => viewModel.search(),
    );
    final holidayInput = FoxyStringInput(
      controller: viewModel.holidayController,
      placeholder: '节日编号（holiday）',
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
          Expanded(child: descriptionInput),
          Expanded(child: holidayInput),
          Expanded(child: actions),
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
    final table = FoxyDataTable<BriefGameEventEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      pinnedRowCount: 1,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '编号',
          width: 120,
          cell: (_, item) => Text(item.eventEntry.toString()),
        ),
        FoxyTableColumn.flex(
          label: '事件描述',
          cell: (_, item) => Text(
            item.description.isEmpty ? '-' : item.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '节日 ID',
          width: 120,
          cell: (_, item) => Text(item.holiday == 0 ? '-' : '${item.holiday}'),
        ),
        FoxyTableColumn.fixed(
          label: '周期 (分)',
          width: 120,
          cell: (_, item) => Text(item.occurence.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '时长 (分)',
          width: 120,
          cell: (_, item) => Text(item.length.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '事件类型',
          width: 150,
          cell: (_, item) => Text(
            GameEventConstants.worldEventTypes[item.worldEvent] ??
                '${item.worldEvent}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
      onRowDoubleTap: (item) => _navigateToDetail(key: item.eventEntry),
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () => _navigateToDetail(key: item.eventEntry),
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.copy, size: 16),
              onPressed: () => _copy(item.eventEntry),
              child: const Text('复制'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () => _destroy(item.eventEntry),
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

  Future<void> _copy(int key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认复制',
      description: '确定要复制这条世界事件吗？',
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

  Future<void> _destroy(int key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条世界事件吗？此操作不可撤销。',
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

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: GameEventDetailRoute(gameEventKey: key),
      parentMenu: RouterMenu.gameEvent,
    );
  }
}
