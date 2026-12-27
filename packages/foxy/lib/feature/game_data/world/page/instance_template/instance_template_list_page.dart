import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/instance_template_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/instance_template_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.instanceTemplate,
  entity: InstanceTemplateEntity,
  filters: (map: '地图名称或编号（map）', script: '脚本（script）'),
);

@RoutePage()
class InstanceTemplateListPage extends StatefulWidget {
  const InstanceTemplateListPage({super.key});

  @override
  State<InstanceTemplateListPage> createState() =>
      _InstanceTemplateListPageState();
}

class _InstanceTemplateListPageState extends State<InstanceTemplateListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<InstanceTemplateListViewModel>();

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
        controller: viewModel.mapController,
        placeholder: _module.filters.map,
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.scriptController,
        placeholder: _module.filters.script,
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
      table: FoxyDataTable<BriefInstanceTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            width: 120,
            label: '地图编号',
            cell: (_, item) => Text(item.map.toString()),
          ),
          FoxyTableColumn.flex(
            label: '地图名称',
            cell: (_, item) => Text(item.mapName.isEmpty ? '-' : item.mapName),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '父地图',
            cell: (_, item) => Text(item.parent.toString()),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: '允许骑乘',
            cell: (_, item) => Text(
              CreatureEnums.booleanOptions[item.allowMount] ??
                  item.allowMount.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: '脚本',
            cell: (_, item) => Text(item.script.isEmpty ? '-' : item.script),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),

            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: InstanceTemplateDetailRoute(instanceTemplateKey: key),
      parentMenu: _module.menu,
    );
  }
}
