import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_list_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

const _module = FoxyListModule(
  menu: RouterMenu.condition,
  entity: ConditionEntity,
  filters: (
    sourceTypeOrReferenceId:
        FoxyFilterMessages.conditionSourcetypeorreferenceid,
    sourceEntry: FoxyFilterMessages.conditionSourceentry,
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
        controller: viewModel.sourceTypeOrReferenceIdController,
        placeholder: context.t.resolve(_module.filters.sourceTypeOrReferenceId),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyIntFilterInput(
        controller: viewModel.sourceEntryController,
        placeholder: context.t.resolve(_module.filters.sourceEntry),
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
        rows: conditions,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.condition.columns.sourceEntry,
            width: 120,
            cell: (_, condition) => Text(condition.sourceEntry.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.condition.columns.sourceType,
            cell: (_, condition) => Text(condition.sourceTypeText(context.t)),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.condition.columns.condition,
            cell: (_, condition) =>
                Text(condition.conditionTypeText(context.t)),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.condition.columns.conditionValue,
            cell: (_, condition) =>
                Text(condition.conditionValue1Text(context.t)),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.condition.columns.annotations,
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

  Future<void> _copy(ConditionKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(ConditionKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({BriefConditionEntity? condition}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: ConditionDetailRoute(conditionKey: condition?.key),
      parentMenu: _module.menu,
    );
  }
}
