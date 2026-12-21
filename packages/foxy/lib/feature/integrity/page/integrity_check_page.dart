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

class _IntegrityCheckPageState extends State<IntegrityCheckPage> {
  final viewModel = GetIt.instance.get<IntegrityCheckViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();
  final routeResolver = GetIt.instance.get<RouteResolver>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      viewModel.loadLatest();
    });
  }

  @override
  Widget build(BuildContext context) {
    final children = [
      SignalBuilder(builder: (_) => _buildHeader()),
      Expanded(child: SignalBuilder(builder: (_) => _buildBody(context))),
    ];
    return Padding(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingLg,
        children: children,
      ),
    );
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

  Widget _buildBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [
        _buildStats(context),
        Expanded(child: _buildResults(context)),
      ],
    );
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

  Widget _buildFilters(IntegrityReport? report) {
    final severity = viewModel.severityFilter.value;
    final total = viewModel.filteredCount.value;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: FoxyTheme.spacingMd,
      children: [
        Expanded(
          child: Wrap(
            spacing: FoxyTheme.spacingSm,
            runSpacing: FoxyTheme.spacingSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FoxySegmentedControl<IntegritySeverity?>(
                value: severity,
                options: [
                  FoxySegmentedOption(
                    value: null,
                    label: '全部 ${report?.totalIssueCount ?? 0}',
                  ),
                  FoxySegmentedOption(
                    value: IntegritySeverity.error,
                    label: '错误 ${report?.errorCount ?? 0}',
                  ),
                  FoxySegmentedOption(
                    value: IntegritySeverity.warning,
                    label: '警告 ${report?.warningCount ?? 0}',
                  ),
                ],
                onChanged: viewModel.setSeverity,
              ),
              SizedBox(
                width: 220,
                child: FoxyStringInput(
                  controller: viewModel.searchController,
                  placeholder: '筛选表名、记录或原因',
                  onChanged: viewModel.setQuery,
                  onSubmitted: (_) =>
                      viewModel.setQuery(viewModel.searchController.collect()),
                ),
              ),
            ],
          ),
        ),
        FoxyPagination(
          page: viewModel.currentPage.value,
          pageSize: viewModel.pageSize,
          total: total,
          onChange: viewModel.setPage,
        ),
      ],
    );
  }

  Widget _buildHeader() {
    final scanning = viewModel.isScanning;
    return Row(
      spacing: FoxyTheme.spacingMd,
      children: [
        const FoxyHeader('数据体检'),
        const Spacer(),
        ShadButton(
          enabled: !scanning,
          onPressed: _showScanDialog,
          child: const Text('开始体检'),
        ),
      ],
    );
  }

  Widget _buildIssueActions(IntegrityIssue issue) {
    final canLocate =
        issue.canLocate &&
        routeResolver.resolveDetail(issue.table, issue.keyValues) != null;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        FoxyIconButton.outline(
          icon: canLocate ? LucideIcons.arrowUpRight : LucideIcons.eye,
          size: FoxyIconButtonSize.sm,
          tooltip: canLocate ? '前往修复' : '查看详情',
          onPressed: () => _openIssue(issue),
        ),
        FoxyIconButton.outline(
          icon: LucideIcons.astroid,
          size: FoxyIconButtonSize.sm,
          tooltip: '向博学者询问此问题',
          onPressed: () => _askAgentAboutIssue(issue),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Results
  // ---------------------------------------------------------------------------

  Widget _buildResults(BuildContext context) {
    final report = viewModel.report.value;
    return ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          _buildFilters(report),
          Expanded(child: _buildTable(context)),
        ],
      ),
    );
  }

  Widget _buildStat(
    BuildContext context, {
    required String label,
    required String value,
    Color? valueColor,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    return Column(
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
            color: valueColor ?? colors.foreground,
            fontSize: FoxyTheme.fontSizeTitle,
            fontWeight: FoxyTheme.fontWeightSemibold,
            height: FoxyTheme.lineHeightCompact,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Stats strip
  // ---------------------------------------------------------------------------

  Widget _buildStats(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final report = viewModel.report.value;
    final hasReport = report != null;
    final entries = <(String, String, Color?)>[
      (
        '错误',
        hasReport ? '${report.errorCount}' : '—',
        hasReport && report.errorCount > 0 ? colors.destructive : null,
      ),
      (
        '警告',
        hasReport ? '${report.warningCount}' : '—',
        hasReport && report.warningCount > 0 ? colors.warningAccent : null,
      ),
      ('已跳过', hasReport ? '${report.skippedDbcTables.length}' : '—', null),
      ('扫描表', hasReport ? '${report.scannedTableCount}' : '—', null),
    ];
    return ShadCard(
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          for (var i = 0; i < entries.length; i++)
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: FoxyTheme.spacingLg,
                  vertical: FoxyTheme.spacingMd,
                ),
                decoration: BoxDecoration(
                  border: i == 0
                      ? null
                      : Border(left: BorderSide(color: colors.border)),
                ),
                child: _buildStat(
                  context,
                  label: entries[i].$1,
                  value: entries[i].$2,
                  valueColor: entries[i].$3,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTable(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final issues = viewModel.pagedIssues.value;
    return FoxyDataTable<IntegrityIssue>(
      pinnedRowCount: 1,
      loading: viewModel.loadingPage.value,
      queryVersion: viewModel.queryVersion.value,
      rows: issues,
      onRowDoubleTap: _openIssue,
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
        FoxyTableColumn.fixed(
          label: '',
          width: 120,
          cell: (_, issue) => _buildIssueActions(issue),
        ),
      ],
    );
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

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  void _showScanDialog() {
    if (viewModel.isScanning) return;
    DialogUtil.show<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => IntegrityCheckDialog(vm: viewModel),
    );
  }
}
