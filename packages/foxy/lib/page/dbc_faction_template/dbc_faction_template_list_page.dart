import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/dbc_faction_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/dbc_faction_template_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class DbcFactionTemplateListPage extends StatefulWidget {
  const DbcFactionTemplateListPage({super.key});

  @override
  State<DbcFactionTemplateListPage> createState() =>
      _DbcFactionTemplateListPageState();
}

class _DbcFactionTemplateListPageState extends State<DbcFactionTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<DbcFactionTemplateListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    final children = [
      FoxyHeader('阵营模板列表'),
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
    final idInput = FoxyStringInput(
      controller: viewModel.idController,
      placeholder: '编号（ID）',
      onSubmitted: (_) => viewModel.search(),
    );
    final factionInput = FoxyStringInput(
      controller: viewModel.factionController,
      placeholder: '阵营编号（Faction）',
      onSubmitted: (_) => viewModel.search(),
    );
    final nameInput = FoxyStringInput(
      controller: viewModel.nameController,
      placeholder: '阵营名称（Name_lang_zhCN）',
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
          Expanded(child: idInput),
          Expanded(child: factionInput),
          Expanded(child: nameInput),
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
    final table = FoxyDataTable<BriefDbcFactionTemplateEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      pinnedRowCount: 1,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: '编号',
          width: 120,
          cell: (_, item) => Text(item.id.toString()),
        ),
        FoxyTableColumn.fixed(
          label: '阵营 ID',
          width: 120,
          cell: (_, item) => Text(item.faction.toString()),
        ),
        FoxyTableColumn.flex(
          label: '阵营名称',
          cell: (_, item) => Text(
            item.displayName.isEmpty ? '-' : item.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '所属组',
          width: 120,
          cell: (_, item) => Text(
            _maskLabel(item.factionGroup),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '友好组',
          width: 120,
          cell: (_, item) => Text(
            _maskLabel(item.friendGroup),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.fixed(
          label: '敌对组',
          width: 120,
          cell: (_, item) => Text(
            _maskLabel(item.enemyGroup),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
      onRowDoubleTap: (item) => _navigateToDetail(key: item.id),
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.show(
          context: context,
          position: details.globalPosition,
          items: [
            ShadContextMenuItem(
              leading: const Icon(LucideIcons.squarePen, size: 16),
              onPressed: () => _navigateToDetail(key: item.id),
              child: const Text('编辑'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.copy, size: 16),
              onPressed: () => _copy(item.id),
              child: const Text('复制'),
            ),
            ShadContextMenuItem(
              enabled: !viewModel.submitting.value,
              leading: const Icon(LucideIcons.trash, size: 16),
              onPressed: () => _destroy(item.id),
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
      description: '确定要复制这条阵营模板记录吗？',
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
      description: '确定要删除这条阵营模板记录吗？此操作不可撤销。',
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

  String _maskLabel(int mask) {
    if (mask == 0) return '-';
    return FlagItem.maskLabel(mask, FactionConstants.factionMasks);
  }

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: DbcFactionTemplateDetailRoute(dbcFactionTemplateKey: key),
      parentMenu: RouterMenu.dbcFactionTemplate,
    );
  }
}
