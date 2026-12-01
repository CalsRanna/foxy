import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/creature_template_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class CreatureTemplateListPage extends StatefulWidget {
  const CreatureTemplateListPage({super.key});

  @override
  State<CreatureTemplateListPage> createState() =>
      _CreatureTemplateListPageState();
}

class _CreatureTemplateListPageState extends State<CreatureTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureTemplateListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '生物列表',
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
        controller: viewModel.entryController,
        placeholder: '编号（entry）',
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: '名称（name）',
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
      table: FoxyDataTable<BriefCreatureTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        pinnedRowCount: 1,
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, template) => Text(template.entry.toString()),
          ),
          FoxyTableColumn.flex(
            label: '名称',
            cell: (_, template) => Text(template.displayName),
          ),
          FoxyTableColumn.flex(
            label: '称号',
            cell: (_, template) => Text(template.displaySubName),
          ),
          FoxyTableColumn.fixed(
            label: '最低等级',
            width: 120,
            cell: (_, template) => Text(template.minLevel.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '最高等级',
            width: 120,
            cell: (_, template) => Text(template.maxLevel.toString()),
          ),
        ],
        onRowDoubleTap: (template) => _navigateToDetail(key: template.key),
        onRowSecondaryTapDownWithDetails: (template, details) {
          FoxyContextMenu.show(
            context: context,
            position: details.globalPosition,
            items: [
              ShadContextMenuItem(
                leading: Icon(LucideIcons.squarePen, size: 16),
                onPressed: () => _navigateToDetail(key: template.key),
                child: Text('编辑'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.copy, size: 16),
                onPressed: () => _copy(template.key),
                child: Text('复制'),
              ),
              ShadContextMenuItem(
                enabled: !viewModel.submitting.value,
                leading: Icon(LucideIcons.trash, size: 16),
                onPressed: () => _destroy(template.key),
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
      route: CreatureTemplateDetailRoute(creatureTemplateKey: key),
      parentMenu: RouterMenu.creatureTemplate,
    );
  }
}
