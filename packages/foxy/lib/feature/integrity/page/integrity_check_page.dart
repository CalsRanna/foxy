import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/page/integrity_check_dialog.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class IntegrityCheckPage extends StatefulWidget {
  const IntegrityCheckPage({super.key});

  @override
  State<IntegrityCheckPage> createState() => _IntegrityCheckPageState();
}

class _IntegrityCheckPageState extends State<IntegrityCheckPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<IntegrityCheckViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  final routeResolver = GetIt.instance.get<RouteResolver>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: '数据体检',
      filters: _buildFilters(),
      onSearch: viewModel.search,
      onReset: viewModel.reset,
      child: SignalBuilder(builder: (_) => _buildTable(context)),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      viewModel.loadLatest();
    });
  }

  AgentRecordContext _agentContextFor(IntegrityIssue issue) {
    final formattedKey = issue.recordKey.startsWith('#')
        ? issue.recordKey
        : '#${issue.recordKey}';
    return AgentRecordContext(
      table: issue.table,
      tableLabel: issue.tableLabel,
      recordKey: formattedKey,
      recordName: issue.rule.label,
      keyValues: issue.keyValues,
      summaryFields: {'异常原因': issue.reason},
    );
  }

  void _askAgentAboutIssue(IntegrityIssue issue) {
    routerFacade.navigateToAgent(recordContext: _agentContextFor(issue));
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: colors.foreground,
            fontSize: FoxyTheme.fontSizeBody,
            height: FoxyTheme.lineHeightBody,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildFilters() {
    return [
      FoxyStringInput(
        controller: viewModel.searchController,
        placeholder: '关键词（table_name / record_key / reason）',
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildTable(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final issues = viewModel.pagedIssues.value;
    return FoxyTableSection(
      createLabel: '开始体检',
      createEnabled: !viewModel.isScanning,
      onCreate: _showScanDialog,
      page: viewModel.currentPage.value,
      pageSize: viewModel.pageSize,
      total: viewModel.filteredCount.value,
      onPageChange: viewModel.setPage,
      table: FoxyDataTable<IntegrityIssue>(
        pinnedRowCount: 1,
        loading: viewModel.loadingPage.value,
        queryVersion: viewModel.queryVersion.value,
        rows: issues,
        onRowDoubleTap: _openIssue,
        onRowSecondaryTapDownWithDetails: (issue, details) {
          _showContextMenu(context, issue, details.globalPosition);
        },
        columns: [
          FoxyTableColumn.fixed(
            label: '级别',
            width: 120,
            cell: (_, issue) => FoxyBadge.tinted(
              issue.severity.label,
              color: issue.severity == IntegritySeverity.error
                  ? colors.destructive
                  : colors.warningAccent,
              dot: true,
              size: FoxyBadgeSize.compact,
            ),
          ),
          FoxyTableColumn.fixed(
            label: '规则',
            width: 180,
            cell: (_, issue) => Text(issue.rule.label),
          ),
          FoxyTableColumn.flex(
            label: '位置',
            flex: 1,
            cell: (_, issue) => Text('${issue.table} · ${issue.recordKey}'),
          ),
          FoxyTableColumn.flex(
            label: '原因',
            flex: 1,
            cell: (_, issue) => Text(issue.reason),
          ),
        ],
      ),
    );
  }

  bool _canLocate(IntegrityIssue issue) {
    return issue.canLocate &&
        routeResolver.resolveDetail(issue.table, issue.keyValues) != null;
  }

  void _openIssue(IntegrityIssue issue) {
    final resolved = issue.canLocate
        ? routeResolver.resolveDetail(issue.table, issue.keyValues)
        : null;
    if (resolved != null) {
      routerFacade.pushDetail(route: resolved.route, menu: resolved.menu);
      return;
    }
    _showIssueDetailDialog(issue);
  }

  void _showContextMenu(
    BuildContext context,
    IntegrityIssue issue,
    Offset position,
  ) {
    final canLocate = _canLocate(issue);
    FoxyContextMenu.show(
      context: context,
      position: position,
      items: [
        ShadContextMenuItem(
          leading: Icon(
            canLocate ? LucideIcons.arrowUpRight : LucideIcons.eye,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _openIssue(issue),
          child: Text(canLocate ? '前往修复' : '查看详情'),
        ),
        ShadContextMenuItem(
          leading: const Icon(LucideIcons.astroid, size: FoxyTheme.iconSizeMd),
          onPressed: () => _askAgentAboutIssue(issue),
          child: const Text('向博学者询问'),
        ),
      ],
    );
  }

  void _showIssueDetailDialog(IntegrityIssue issue) {
    final listRoute = routeResolver.resolveList(issue.table);
    final keyEntries = issue.keyValues.entries
        .map((entry) => '${entry.key} = ${entry.value}')
        .join('，');
    DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) {
        final colors = FoxyTheme.colorsOf(dialogContext);
        return FoxyDialog(
          title: '体检问题详情',
          actions: [
            ShadButton.outline(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _askAgentAboutIssue(issue);
              },
              leading: const Icon(
                LucideIcons.astroid,
                size: FoxyTheme.iconSizeSm,
              ),
              child: const Text('问博学者'),
            ),
            if (listRoute != null)
              ShadButton.outline(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  routerFacade.navigateToMenu(listRoute.menu);
                },
                child: Text('打开${listRoute.menu.title}'),
              ),
            const Spacer(),
            ShadButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('关闭'),
            ),
          ],
          child: SelectionArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: FoxyTheme.spacingMd,
              children: [
                Wrap(
                  spacing: FoxyTheme.spacingSm,
                  runSpacing: FoxyTheme.spacingXs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FoxyBadge.tinted(
                      issue.severity.label,
                      color: issue.severity == IntegritySeverity.error
                          ? colors.destructive
                          : colors.warningAccent,
                      dot: true,
                      size: FoxyBadgeSize.compact,
                    ),
                    Text(
                      issue.rule.label,
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: FoxyTheme.fontSizeBody,
                        fontWeight: FoxyTheme.fontWeightSemibold,
                      ),
                    ),
                  ],
                ),
                FoxyDialog.hint(
                  dialogContext,
                  '该记录暂无独立详情编辑页，可查看下方定位信息或交给博学者进一步排查。',
                ),
                _buildDetailRow(
                  dialogContext,
                  label: '数据表',
                  value: '${issue.tableLabel}（${issue.table}）',
                ),
                _buildDetailRow(
                  dialogContext,
                  label: '记录标识',
                  value: keyEntries.isNotEmpty ? keyEntries : issue.recordKey,
                ),
                _buildDetailRow(
                  dialogContext,
                  label: '异常原因',
                  value: issue.reason,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showScanDialog() {
    if (viewModel.isScanning) return;
    DialogUtil.show<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => IntegrityCheckDialog(vm: viewModel),
    );
  }
}
