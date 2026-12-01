import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/creature_text_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class CreatureTextListPage extends StatefulWidget {
  const CreatureTextListPage({super.key});

  @override
  State<CreatureTextListPage> createState() => _CreatureTextListPageState();
}

class _CreatureTextListPageState extends State<CreatureTextListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureTextListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    final children = [
      FoxyHeader('生物台词列表'),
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
    final creatureIdInput = FoxyStringInput(
      controller: viewModel.creatureIdController,
      placeholder: '生物编号（CreatureID）',
      onSubmitted: (_) => viewModel.search(),
    );
    final textInput = FoxyStringInput(
      controller: viewModel.textController,
      placeholder: '台词（Text）',
      onSubmitted: (_) => viewModel.search(),
    );
    final commentInput = FoxyStringInput(
      controller: viewModel.commentController,
      placeholder: '备注（comment）',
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
          Expanded(child: creatureIdInput),
          Expanded(child: textInput),
          Expanded(child: commentInput),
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
    final table = FoxyDataTable<BriefCreatureTextEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      pinnedRowCount: 1,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '生物 ID',
          width: 120,
          cell: (_, item) => Text(item.creatureId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '生物名称',
          width: 180,
          cell: (_, item) => Text(
            item.displayCreatureName.isNotEmpty
                ? item.displayCreatureName
                : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '组 ID',
          width: 120,
          cell: (_, item) => Text(item.groupId.toString()),
        ),
        FoxyTableColumn.fixed(
          label: 'ID',
          width: 120,
          cell: (_, item) => Text(item.id.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '聊天类型',
          width: 140,
          cell: (_, item) => Text(
            CreatureTextConstants.chatTypes[item.type] ?? item.type.toString(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.flex(
          label: '台词文本',
          cell: (_, item) => Text(
            item.displayText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '备注',
          width: 200,
          cell: (_, item) =>
              Text(item.comment, maxLines: 1, overflow: TextOverflow.ellipsis),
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
              leading: const Icon(LucideIcons.copy, size: 16),
              onPressed: () => _copy(item.key),
              child: const Text('复制'),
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

  Future<void> _copy(CreatureTextKey key) async {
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

  Future<void> _destroy(CreatureTextKey key) async {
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

  void _navigateToDetail({CreatureTextKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureTextDetailRoute(creatureTextKey: key),
      parentMenu: RouterMenu.creatureText,
    );
  }
}
