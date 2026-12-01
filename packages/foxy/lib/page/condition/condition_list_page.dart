import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/condition_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/condition_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class ConditionListPage extends StatefulWidget {
  const ConditionListPage({super.key});

  @override
  State<ConditionListPage> createState() => _ConditionListPageState();
}

class _ConditionListPageState extends State<ConditionListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<ConditionListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '条件列表',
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
        controller: viewModel.sourceTypeOrReferenceIdController,
        placeholder: '来源类型（SourceTypeOrReferenceId）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.sourceEntryController,
        placeholder: '来源编号（SourceEntry）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final conditions = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefConditionEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: conditions,
        columns: [
          FoxyTableColumn.fixed(
            label: '来源条目',
            width: 120,
            cell: (_, condition) => Text(condition.sourceEntry.toString()),
          ),
          FoxyTableColumn.flex(
            label: '来源类型',
            cell: (_, condition) => Text(condition.sourceTypeLabel),
          ),
          FoxyTableColumn.flex(
            label: '条件类型',
            cell: (_, condition) => Text(condition.conditionTypeLabel),
          ),
          FoxyTableColumn.flex(
            label: '参数1',
            cell: (_, condition) => Text(condition.conditionValue1Label),
          ),
          FoxyTableColumn.flex(
            label: '说明',
            cell: (_, condition) => Text(
              condition.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (condition) => _navigateToDetail(condition: condition),
        onRowSecondaryTapDownWithDetails: (condition, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(condition: condition),
                child: Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.copy, size: 16),
                onPressed: () => _copy(condition.key),
                child: Text('复制'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.trash, size: 16),
                onPressed: () => _destroy(condition.key),
                child: Text('删除'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _copy(ConditionKey key) async {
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

  Future<void> _destroy(ConditionKey key) async {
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

  void _navigateToDetail({BriefConditionEntity? condition}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ConditionDetailRoute(conditionKey: condition?.key),
      parentMenu: RouterMenu.condition,
    );
  }
}
