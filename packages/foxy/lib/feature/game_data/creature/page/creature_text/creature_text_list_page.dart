import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.creatureText,
  entity: CreatureTextEntity,
  filters: (
    creature: '生物编号或名称（CreatureID / name）',
    text: '台词（Text）',
    comment: '备注（comment）',
  ),
);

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
      FoxyStringInput(
        controller: viewModel.creatureController,
        placeholder: _module.filters.creature,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.textController,
        placeholder: _module.filters.text,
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
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureTextEntity>(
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
              CreatureTextConstants.chatTypes[item.type] ??
                  item.type.toString(),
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
            cell: (_, item) => Text(
              item.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureTextKey key) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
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

  Future<void> _destroy(CreatureTextKey key) async {
    final confirmed = await DialogUtil.instance.confirmDelete();
    if (!confirmed || !mounted) return;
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
      parentMenu: _module.menu,
    );
  }
}
