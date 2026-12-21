import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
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

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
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
    final rule = viewModel.ruleFilter.value;
    return Wrap(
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
          width: 180,
          child: ShadSelect<IntegrityRuleId?>(
            initialValue: rule,
            placeholder: Text(
              '全部规则',
              style: TextStyle(
                color: colors.mutedForeground,
                fontSize: FoxyTheme.fontSizeBody,
              ),
            ),
            selectedOptionBuilder: (_, value) => Text(
              value?.label ?? '全部规则',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colors.foreground,
                fontSize: FoxyTheme.fontSizeBody,
              ),
            ),
            options: [
              const ShadOption<IntegrityRuleId?>(
                value: null,
                child: Text('全部规则'),
              ),
              for (final rule in IntegrityRuleId.values)
                ShadOption<IntegrityRuleId?>(
                  value: rule,
                  child: Text(rule.label),
                ),
            ],
            onChanged: viewModel.setRule,
          ),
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
        FoxyBadge.neutral(
          report.truncated
              ? '已展示 ${viewModel.filteredCount.value} / 共 ${report.totalIssueCount} 条'
              : '共 ${viewModel.filteredCount.value} 条',
          foregroundColor: colors.mutedForeground,
        ),
      ],
    );
  }

  Widget _buildFixButton(IntegrityIssue issue) {
    final canLocate =
        issue.canLocate &&
        routeResolver.resolveDetail(issue.table, issue.keyValues) != null;
    final button = ShadButton.outline(
      size: ShadButtonSize.sm,
      enabled: canLocate,
      onPressed: () => _openIssue(issue),
      trailing: const Icon(
        LucideIcons.arrowUpRight,
        size: FoxyTheme.iconSizeSm,
      ),
      child: const Text('前往修复'),
    );
    if (canLocate) return button;
    return ShadTooltip(
      builder: (_) => const Text('该记录暂无对应的详情编辑页'),
      child: ShadGestureDetector(child: button),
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
    final issues = viewModel.filteredIssues.value;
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
          width: 140,
          cell: (_, issue) => _buildFixButton(issue),
        ),
      ],
    );
  }

  void _openIssue(IntegrityIssue issue) {
    final resolved = routeResolver.resolveDetail(issue.table, issue.keyValues);
    if (resolved == null) return;
    routerFacade.pushDetail(route: resolved.route, menu: resolved.menu);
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
