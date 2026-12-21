import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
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
  ReadonlySignal<String?> get dialogError => viewModel.errorMessage;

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
      keyValues: issue.keyValues,
      summaryFields: {
        '体检规则': issue.rule.label,
        '严重级别': issue.severity.label,
        '异常原因': issue.reason,
      },
    );
  }

  void _askAgentAboutIssue(IntegrityIssue issue) {
    routerFacade.navigateToAgent(recordContext: _agentContextFor(issue));
  }

  Widget _buildBody(BuildContext context) {
    if (viewModel.state.value == IntegrityScanState.scanning) {
      return Align(
        alignment: Alignment.topCenter,
        child: _buildScanning(context),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [
        _buildStats(context),
        if (viewModel.state.value == IntegrityScanState.done &&
            (viewModel.report.value?.hasIssues ?? false))
          Expanded(child: _buildResults(context))
        else
          _buildEmpty(context),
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

  // ---------------------------------------------------------------------------
  // Empty states (idle / clean)
  // ---------------------------------------------------------------------------

  Widget _buildEmpty(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final report = viewModel.report.value;
    final done =
        viewModel.state.value == IntegrityScanState.done && report != null;
    final skipped = done
        ? report.skippedDbcTables
        : const <IntegritySkippedDbc>[];
    final iconColor = done ? colors.successAccent : colors.mutedForeground;
    final iconBackground = done
        ? colors.successAccent.withValues(alpha: FoxyTheme.alphaSubtle)
        : colors.muted;
    final title = done ? '未发现数据问题' : '尚未进行体检';
    final description = done
        ? '已检查 ${report.scannedTableCount} 张表并运行全部 ${report.scannedRuleCount} 条规则，没有发现断链或越界问题。'
        : '扫描全部已导入的世界库表并运行全部 ${IntegrityRuleId.values.length} 条规则，检查断链、掉落概率越界与 DBC 同步问题。';
    return ShadCard(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingXl,
        vertical: FoxyTheme.spacing2xl,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingSm,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
              child: Icon(
                done ? LucideIcons.circleCheck : LucideIcons.activity,
                size: FoxyTheme.iconSizeMd,
                color: iconColor,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: colors.foreground,
                fontSize: FoxyTheme.fontSizeBody,
                fontWeight: FoxyTheme.fontWeightSemibold,
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeSmall,
                  height: FoxyTheme.lineHeightBody,
                ),
              ),
            ),
            if (done && skipped.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: FoxyTheme.spacingXs),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: FoxyTheme.spacingSm,
                  runSpacing: FoxyTheme.spacingXs,
                  children: [
                    FoxyBadge.outline('已跳过 ${skipped.length} 张 DBC 表'),
                    Text(
                      '${skipped.map((table) => table.fileName).join('、')} 尚未导入。',
                      style: TextStyle(
                        color: colors.mutedForeground,
                        fontSize: FoxyTheme.fontSizeSmall,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters(BuildContext context, IntegrityReport report) {
    final colors = FoxyTheme.colorsOf(context);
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
                    label: '全部 ${report.totalIssueCount}',
                  ),
                  FoxySegmentedOption(
                    value: IntegritySeverity.error,
                    label: '错误 ${report.errorCount}',
                  ),
                  FoxySegmentedOption(
                    value: IntegritySeverity.warning,
                    label: '警告 ${report.warningCount}',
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
              if (report.truncated || total == 0)
                FoxyBadge.neutral(
                  report.truncated
                      ? '已展示 $total / 共 ${report.totalIssueCount} 条'
                      : '共 $total 条',
                  foregroundColor: colors.mutedForeground,
                ),
            ],
          ),
        ),
        if (total > 0)
          FoxyPagination(
            page: viewModel.currentPage.value,
            pageSize: viewModel.pageSize,
            total: total,
            onChange: viewModel.setPage,
          ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, IntegrityReport report) {
    final colors = FoxyTheme.colorsOf(context);
    final skipped = report.skippedDbcTables;
    if (skipped.isEmpty && !report.truncated) return const SizedBox.shrink();
    final hints = <String>[
      if (skipped.isNotEmpty)
        '${skipped.map((table) => table.fileName).join('、')} 尚未导入，相关规则已跳过',
      if (report.truncated)
        '单条规则明细最多列出 ${IntegrityCheckUseCase.defaultMaxIssuesPerRule} 条，统计数字为全量结果',
    ];
    return Wrap(
      spacing: FoxyTheme.spacingSm,
      runSpacing: FoxyTheme.spacingXs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (skipped.isNotEmpty)
          FoxyBadge.outline('已跳过 ${skipped.length} 张 DBC 表'),
        Text(
          '${hints.join('；')}。',
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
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
          onPressed: _startScan,
          leading: const Icon(LucideIcons.activity, size: FoxyTheme.iconSizeSm),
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
    final report = viewModel.report.value!;
    return ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingMd,
        children: [
          _buildFilters(context, report),
          Expanded(child: _buildTable(context)),
          _buildFooter(context, report),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Scanning
  // ---------------------------------------------------------------------------

  Widget _buildScanning(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final progress = viewModel.progress.value;
    final cancelling = viewModel.cancelling.value;
    final ratio = progress?.ratio ?? 0;
    final label = cancelling
        ? '正在取消扫描…'
        : progress == null
        ? '正在准备扫描…'
        : progress.skipped
        ? '跳过 ${progress.currentRuleLabel}（DBC 未导入）'
        : '正在扫描 ${progress.currentRuleLabel}…';
    final counts = progress == null
        ? '已完成 0 / ${viewModel.totalRuleCount} 条规则 · 已发现 0 个问题'
        : '已完成 ${progress.completedRules} / ${progress.totalRules} 条规则 · '
              '扫描 ${progress.tablesScanned} 张表 · 已发现 ${progress.issuesFound} 个问题'
              '（${progress.errorCount} 错误 ${progress.warningCount} 警告）';
    return ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingMd,
        children: [
          Row(
            spacing: FoxyTheme.spacingSm,
            children: [
              const FoxyLoadingIndicator(
                size: FoxyTheme.iconSizeMd,
                strokeWidth: 2,
              ),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.foreground,
                    fontSize: FoxyTheme.fontSizeBody,
                    fontWeight: FoxyTheme.fontWeightMedium,
                  ),
                ),
              ),
              ShadButton.ghost(
                size: ShadButtonSize.sm,
                enabled: !cancelling,
                onPressed: viewModel.cancelScan,
                child: Text(cancelling ? '正在取消' : '取消'),
              ),
            ],
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: ratio.clamp(0.0, 1.0)),
            duration: FoxyTheme.motionNormal,
            curve: FoxyTheme.motionCurve,
            builder: (context, value, _) => ClipRRect(
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
              child: LinearProgressIndicator(
                value: value,
                minHeight: FoxyTheme.spacingSm,
                color: colors.primary,
                backgroundColor: colors.muted,
              ),
            ),
          ),
          Text(
            counts,
            style: TextStyle(
              color: colors.mutedForeground,
              fontSize: FoxyTheme.fontSizeSmall,
            ),
          ),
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
    final hasReport =
        viewModel.state.value == IntegrityScanState.done && report != null;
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
      queryVersion: viewModel.queryVersion.value,
      rows: issues,
      emptyText: '没有符合筛选条件的问题',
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
          cell: (_, issue) => Text(
            issue.rule.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colors.foreground,
              fontSize: FoxyTheme.fontSizeSmall,
              fontWeight: FoxyTheme.fontWeightMedium,
            ),
          ),
        ),
        FoxyTableColumn.fixed(
          label: '位置',
          width: 260,
          cell: (_, issue) {
            final subtitle = '${issue.table} · ${issue.recordKey}';
            return ShadTooltip(
              builder: (_) => Text('${issue.tableLabel}\n$subtitle'),
              child: ShadGestureDetector(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      issue.tableLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: FoxyTheme.fontSizeSmall,
                        fontWeight: FoxyTheme.fontWeightSemibold,
                        height: FoxyTheme.lineHeightCompact,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.mutedForeground,
                        fontSize: FoxyTheme.fontSizeSmall,
                        height: FoxyTheme.lineHeightCompact,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        FoxyTableColumn.flex(
          label: '原因',
          cell: (_, issue) => ShadTooltip(
            builder: (_) => ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Text(issue.reason),
            ),
            child: ShadGestureDetector(
              child: Text(
                issue.reason,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeSmall,
                ),
              ),
            ),
          ),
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

  Future<void> _startScan() async {
    final result = await viewModel.startScan();
    if (!mounted) return;
    if (result != null) {
      DialogUtil.instance.success(
        '体检完成：${result.errorCount} 个错误，${result.warningCount} 个警告',
      );
      return;
    }
    if (viewModel.errorMessage.value == null) {
      DialogUtil.instance.success('已取消扫描');
    }
  }
}
