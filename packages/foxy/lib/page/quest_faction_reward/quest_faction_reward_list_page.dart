import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/quest_faction_reward_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/quest_faction_reward_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class QuestFactionRewardListPage extends StatefulWidget {
  const QuestFactionRewardListPage({super.key});

  @override
  State<QuestFactionRewardListPage> createState() =>
      _QuestFactionRewardListPageState();
}

class _QuestFactionRewardListPageState extends State<QuestFactionRewardListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<QuestFactionRewardListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '任务声望列表',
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
        controller: viewModel.idController,
        placeholder: '编号（ID）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final rewards = viewModel.items.value;
    final total = viewModel.total.value;
    // Fixed 2-row table (id 1/2): the total count is authoritative,
    // unlike a per-page check that misses rows on other pages.
    final canCreate = total < 2;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      createEnabled: canCreate,
      page: viewModel.page.value,
      total: total,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefQuestFactionRewardEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: rewards,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 0 声望值',
            cell: (_, item) => Text(item.difficulty0.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 1 声望值',
            cell: (_, item) => Text(item.difficulty1.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 2 声望值',
            cell: (_, item) => Text(item.difficulty2.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 3 声望值',
            cell: (_, item) => Text(item.difficulty3.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 4 声望值',
            cell: (_, item) => Text(item.difficulty4.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 5 声望值',
            cell: (_, item) => Text(item.difficulty5.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 6 声望值',
            cell: (_, item) => Text(item.difficulty6.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 7 声望值',
            cell: (_, item) => Text(item.difficulty7.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 8 声望值',
            cell: (_, item) => Text(item.difficulty8.toString()),
          ),
          FoxyTableColumn.flex(
            label: '难度 9 声望值',
            cell: (_, item) => Text(item.difficulty9.toString()),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(key: item.key),
                child: Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.copy, size: 16),
                onPressed: () => _copy(item.key),
                child: Text('复制'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.trash, size: 16),
                onPressed: () => _destroy(item.key),
                child: Text('删除'),
              ),
            ],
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

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: QuestFactionRewardDetailRoute(questFactionRewardKey: key),
      parentMenu: RouterMenu.questFactionReward,
    );
  }
}
