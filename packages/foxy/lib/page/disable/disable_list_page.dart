import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/disable_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/disable_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class DisableListPage extends StatefulWidget {
  const DisableListPage({super.key});

  @override
  State<DisableListPage> createState() => _DisableListPageState();
}

class _DisableListPageState extends State<DisableListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<DisableListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '全局禁用列表',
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
        controller: viewModel.sourceTypeController,
        placeholder: '来源类型（sourceType）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.entryController,
        placeholder: '编号（entry）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: '备注或参数（comment / params）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefDisableEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '禁用类型',
            width: 160,
            cell: (_, item) => Text(
              DisableConstants.sourceTypes[item.sourceType] ??
                  item.sourceType.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '目标 ID',
            width: 120,
            cell: (_, item) => Text(item.entry.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '标志',
            width: 120,
            cell: (_, item) => Text(item.flags.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '参数 0',
            width: 140,
            cell: (_, item) => Text(
              item.params0,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '参数 1',
            width: 140,
            cell: (_, item) => Text(
              item.params1,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: '备注',
            cell: (_, item) => Text(
              item.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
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
      ),
    );
  }

  Future<void> _copy(DisableKey key) async {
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

  Future<void> _destroy(DisableKey key) async {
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

  void _navigateToDetail({DisableKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: DisableDetailRoute(disableKey: key),
      parentMenu: RouterMenu.disable,
    );
  }
}
