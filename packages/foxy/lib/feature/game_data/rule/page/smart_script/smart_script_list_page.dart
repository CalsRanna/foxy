import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.smartScript,
  entity: SmartScriptEntity,
  filters: (
    entryOrGuid: FoxyFilterMessages.smartScriptEntryorguid,
    comment: FoxyFilterMessages.creatureTextComment,
  ),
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
      FoxyIntFilterInput(
        controller: viewModel.entryOrGuidController,
        placeholder: context.t.resolve(_module.filters.entryOrGuid),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: context.t.resolve(_module.filters.comment),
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
        rows: templates,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.smartScript.fields.entityNumber,
            width: 120,
            cell: (_, script) => Text(script.entryOrGuid.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.smartScript.columns.serialNumber,
            width: 120,
            cell: (_, script) => Text(script.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.smartScript.columns.eventType,
            cell: (context, script) => Text(
              context.t.resolveOr(
                SmartScriptConstants.eventTypes[script.eventType],
                script.eventType.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.smartScript.columns.actionType,
            cell: (context, script) => Text(
              context.t.resolveOr(
                SmartScriptConstants.actionTypes[script.actionType],
                script.actionType.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.smartScript.columns.targetType,
            cell: (context, script) => Text(
              context.t.resolveOr(
                SmartScriptConstants.targetTypes[script.targetType],
                script.targetType.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.smartScript.columns.comment,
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

  Future<void> _copy(SmartScriptKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(SmartScriptKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({SmartScriptKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: SmartScriptDetailRoute(scriptKey: key),
      parentMenu: _module.menu,
    );
  }
}
