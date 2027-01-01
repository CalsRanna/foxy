import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/instance_template_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/instance_template_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.instanceTemplate,
  entity: InstanceTemplateEntity,
  filters: (
    map: FoxyFilterMessages.areaTriggerMap,
    script: FoxyFilterMessages.instanceTemplateScript,
  ),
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
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;
  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: _module.menu.listTitle(context.t),
      filters: _buildFilters(),
      onSearch: viewModel.search,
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

  List<FoxyStringInput> _buildFilters() {
    return [
      FoxyStringInput(
        controller: viewModel.mapController,
        placeholder: context.t.resolve(_module.filters.map),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.scriptController,
        placeholder: context.t.resolve(_module.filters.script),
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
            label: context.t.modules.instanceTemplate.columns.mapNumber,
            cell: (_, item) => Text(item.map.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.instanceTemplate.columns.mapName,
            cell: (_, item) => Text(item.mapName.isEmpty ? '-' : item.mapName),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.instanceTemplate.columns.fatherMap,
            cell: (_, item) => Text(item.parent.toString()),
          ),
          FoxyTableColumn.fixed(
            width: 120,
            label: context.t.modules.instanceTemplate.columns.allowMounts,
            cell: (_, item) => Text(
              context.t.resolveOr(
                CreatureEnums.booleanOptions[item.allowMount],
                item.allowMount.toString(),
              ),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.instanceTemplate.columns.script,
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
