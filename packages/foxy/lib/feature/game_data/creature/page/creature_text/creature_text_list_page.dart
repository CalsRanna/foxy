import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_list_view_model.dart';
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
  menu: RouterMenu.creatureText,
  entity: CreatureTextEntity,
  filters: (
    creature: FoxyFilterMessages.creatureTextCreatureidName,
    text: FoxyFilterMessages.creatureTextText,
    comment: FoxyFilterMessages.creatureTextComment,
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
        controller: viewModel.creatureController,
        placeholder: context.t.resolve(_module.filters.creature),
        onSubmitted: (_) => viewModel.search(),
      ),
      FoxyStringInput(
        controller: viewModel.textController,
        placeholder: context.t.resolve(_module.filters.text),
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
    final items = viewModel.items.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureTextEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureText.columns.biologicalId,
            width: 120,
            cell: (_, item) => Text(item.creatureId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureText.columns.biologicalName,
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
            label: context.t.modules.creatureText.columns.groupId,
            width: 120,
            cell: (_, item) => Text(item.groupId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: 'ID',
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureText.columns.chatType,
            width: 140,
            cell: (context, item) => Text(
              context.t.resolveOr(
                CreatureTextConstants.chatTypes[item.type],
                item.type.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureText.columns.lineText,
            cell: (_, item) => Text(
              item.displayText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureText.columns.comment,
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

  Future<void> _copy(CreatureTextKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(CreatureTextKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({CreatureTextKey? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureTextDetailRoute(creatureTextKey: key),
      parentMenu: _module.menu,
    );
  }
}
