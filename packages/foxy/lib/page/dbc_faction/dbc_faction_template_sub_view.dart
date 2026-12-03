import 'package:flutter/material.dart';
import 'package:foxy/entity/dbc_faction_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/router/router.gr.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:foxy/view_model/dbc_faction_template_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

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
          pinnedRowCount: 1,
          rows: viewModel.items.value,
          columns: [
            FoxyTableColumn.fixed(
              label: '模板编号',
              width: 120,
              mono: true,
              cell: (_, item) => Text(item.id.toString()),
            ),
            FoxyTableColumn.flex(
              label: '阵营组',
              cell: (_, item) => Text(
                _maskSummary(item.factionGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: '友好组',
              cell: (_, item) => Text(
                _maskSummary(item.friendGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.flex(
              label: '敌对组',
              cell: (_, item) => Text(
                _maskSummary(item.enemyGroup, FactionConstants.factionMasks),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            FoxyTableColumn.fixed(
              label: '标志',
              width: 120,
              mono: true,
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
      viewModel.factionController.init(widget.factionId.toString());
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
      viewModel.factionController.init(widget.factionId.toString());
      viewModel.initSignals();
    }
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

  String _maskSummary(int mask, List<FlagItem> options) {
    if (mask == 0) return '-';
    final labels = [
      for (final item in options)
        if ((mask & item.value) != 0) item.label,
    ];
    return labels.isEmpty ? mask.toString() : labels.join('、');
  }

  void _openDetail({int? key}) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: DbcFactionTemplateDetailRoute(
        dbcFactionTemplateKey: key,
        initialFaction: key == null ? widget.factionId : null,
      ),
      menu: RouterMenu.dbcFactionTemplate,
      onPopped: () {
        if (mounted && widget.factionId > 0) viewModel.search();
      },
    );
  }
}
