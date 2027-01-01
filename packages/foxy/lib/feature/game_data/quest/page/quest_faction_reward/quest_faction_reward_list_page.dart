import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_list_module.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_list_view_model.dart';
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
  menu: RouterMenu.questFactionReward,
  entity: QuestFactionRewardEntity,
  filters: (id: FoxyFilterMessages.broadcastTextId),
);

@RoutePage()
class QuestFactionRewardListPage extends StatefulWidget {
  const QuestFactionRewardListPage({super.key});

  @override
  State<QuestFactionRewardListPage> createState() =>
      _QuestFactionRewardListPageState();
}

class _QuestFactionRewardListPageState extends State<QuestFactionRewardListPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<QuestFactionRewardListViewModel>();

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
        controller: viewModel.idController,
        placeholder: context.t.resolve(_module.filters.id),
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable() {
    final rewards = viewModel.items.value;
    final total = viewModel.total.value;
    return FoxyTableSection(
      onCreate: _navigateToDetail,
      createEnabled: viewModel.canCreate,
      page: viewModel.page.value,
      total: total,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefQuestFactionRewardEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: rewards,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId0,
            cell: (_, item) => Text(item.difficulty0.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId1,
            cell: (_, item) => Text(item.difficulty1.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId2,
            cell: (_, item) => Text(item.difficulty2.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId3,
            cell: (_, item) => Text(item.difficulty3.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId4,
            cell: (_, item) => Text(item.difficulty4.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId5,
            cell: (_, item) => Text(item.difficulty5.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId6,
            cell: (_, item) => Text(item.difficulty6.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId7,
            cell: (_, item) => Text(item.difficulty7.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId8,
            cell: (_, item) => Text(item.difficulty8.toString()),
          ),
          FoxyTableColumn.flex(
            label: context
                .t
                .modules
                .questFactionReward
                .columns
                .conditionDifficultyId9,
            cell: (_, item) => Text(item.difficulty9.toString()),
          ),
        ],
        onRowDoubleTap: (item) => _navigateToDetail(key: item.key),
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () => _navigateToDetail(key: item.key),
            onCopy: viewModel.canCopy ? () => _copy(item.key) : null,
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(int key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  void _navigateToDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: QuestFactionRewardDetailRoute(questFactionRewardKey: key),
      parentMenu: _module.menu,
    );
  }
}
