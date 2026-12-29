import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Faction template sub-tab (`foxy.dbc_faction_template`) inside
/// [DbcFactionDetailPage].
///
/// Reuses [DbcFactionTemplateListViewModel] and
/// [DbcFactionTemplateDetailRoute] so the 14-field faction-template form is
/// maintained in one place.
class DbcFactionTemplateSubView extends StatefulWidget {
  final int factionId;

  const DbcFactionTemplateSubView({super.key, required this.factionId});

  @override
  State<DbcFactionTemplateSubView> createState() =>
      _DbcFactionTemplateSubViewState();
}

class _DbcFactionTemplateSubViewState extends State<DbcFactionTemplateSubView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<DbcFactionTemplateListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) => FoxyTableSection(
        card: false,
        onCreate: () => _openDetail(),
        createEnabled: widget.factionId > 0,
        page: viewModel.page.value,
        total: viewModel.total.value,
        onPageChange: viewModel.paginate,
        table: FoxyDataTable<BriefDbcFactionTemplateEntity>(
          queryVersion: viewModel.queryVersion.value,
          loading: viewModel.loading.value,
          rows: viewModel.items.value,
          columns: [
            FoxyTableColumn.fixed(
              label: context.t.modules.dbcFaction.columns.templateNumbering,
              width: 120,
              cell: (_, item) => Text(item.id.toString()),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.dbcFaction.columns.group,
              cell: (_, item) => Text(
                _maskSummary(item.factionGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.dbcFaction.columns.friendshipGroup,
              cell: (_, item) => Text(
                _maskSummary(item.friendGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: context.t.modules.dbcFaction.columns.hostileGroup,
              cell: (_, item) => Text(
                _maskSummary(item.enemyGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.fixed(
              label: context.t.modules.dbcFaction.columns.flags,
              width: 120,
              cell: (_, item) => Text(item.flags.toString()),
            ),
          ],
          onRowDoubleTap: (item) => _openDetail(key: item.key),
          onRowSecondaryTapDownWithDetails: (item, details) {
            FoxyContextMenu.showRecordActions(
              context: context,
              position: details.globalPosition,
              onEdit: () => _openDetail(key: item.key),
              onCopy: () => _copy(item.key),
              onDelete: () => _destroy(item.key),
              busy: viewModel.submitting.value,
            );
          },
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant DbcFactionTemplateSubView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.factionId != widget.factionId && widget.factionId > 0) {
      viewModel.factionController.init(widget.factionId);
      viewModel.search();
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.factionId > 0) {
      viewModel.factionController.init(widget.factionId);
      viewModel.initSignals();
    }
  }

  Future<void> _copy(int key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(int key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  String _maskSummary(int mask, List<FlagItem> options) {
    if (mask == 0) return '-';
    final labels = [
      for (final item in options)
        if ((mask & item.value) != 0) context.t.definition(item.label),
    ];
    return labels.isEmpty
        ? mask.toString()
        : labels.join(context.t.common.listSeparator);
  }

  void _openDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: DbcFactionTemplateDetailRoute(
        dbcFactionTemplateKey: key,
        initialFaction: key == null ? widget.factionId : null,
      ),
      menu: RouterMenu.dbcFactionTemplate,
      onPopped: () {
        if (mounted && widget.factionId > 0) {
          viewModel.paginate(viewModel.page.value);
        }
      },
    );
  }
}
