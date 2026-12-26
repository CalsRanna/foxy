import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.smartScript,
  entity: SmartScriptEntity,
  filters: (entryOrGuid: '实体编号（entryorguid）', comment: '备注（comment）'),
);

@RoutePage()
class SmartScriptListPage extends StatefulWidget {
  const SmartScriptListPage({super.key});

  @override
  State<SmartScriptListPage> createState() => _SmartScriptListPageState();
}

class _SmartScriptListPageState extends State<SmartScriptListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SmartScriptListViewModel>();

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
        controller: viewModel.entryOrGuidController,
        placeholder: _module.filters.entryOrGuid,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: _module.filters.comment,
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
      table: FoxyDataTable<BriefSmartScriptEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, script) => Text(script.entryOrGuid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: 'ID',
            width: 120,
            cell: (_, script) => Text(script.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '事件类型',
            width: 120,
            cell: (_, script) => Text(
              SmartScriptConstants.eventTypes[script.eventType] ??
                  script.eventType.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '动作类型',
            width: 120,
            cell: (_, script) => Text(
              SmartScriptConstants.actionTypes[script.actionType] ??
                  script.actionType.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '目标类型',
            width: 120,
            cell: (_, script) => Text(
              SmartScriptConstants.targetTypes[script.targetType] ??
                  script.targetType.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: '备注',
            cell: (_, script) => Text(
              script.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (script) => _navigateToDetail(key: script.key),
        onRowSecondaryTapDownWithDetails: (script, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: script.key),
            onCopy: () => _copy(script.key),
            onDelete: () => _destroy(script.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SmartScriptKey key) async {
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

  Future<void> _destroy(SmartScriptKey key) async {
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

  void _navigateToDetail({SmartScriptKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: SmartScriptDetailRoute(scriptKey: key),
      parentMenu: _module.menu,
    );
  }
}
