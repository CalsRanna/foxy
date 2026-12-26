import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.condition,
  entity: ConditionEntity,
  filters: (
    sourceTypeOrReferenceId: '来源类型（SourceTypeOrReferenceId）',
    sourceEntry: '来源编号（SourceEntry）',
  ),
);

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
        controller: viewModel.sourceTypeOrReferenceIdController,
        placeholder: _module.filters.sourceTypeOrReferenceId,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.sourceEntryController,
        placeholder: _module.filters.sourceEntry,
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
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(condition: condition),
            onCopy: () => _copy(condition.key),
            onDelete: () => _destroy(condition.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(ConditionKey key) async {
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

  Future<void> _destroy(ConditionKey key) async {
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

  void _navigateToDetail({BriefConditionEntity? condition}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ConditionDetailRoute(conditionKey: condition?.key),
      parentMenu: _module.menu,
    );
  }
}
