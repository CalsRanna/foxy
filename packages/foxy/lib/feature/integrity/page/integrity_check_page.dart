import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/page/integrity_check_dialog.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.refreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyListPageLayout(
      title: context.t.integrity.integrityCheck.integrityCheck,
      filters: _buildFilters(),
      onSearch: viewModel.search,
      onReset: viewModel.reset,
      child: SignalBuilder(builder: (_) => _buildTable(context)),
    );
  }

  @override
  void initState() {
    super.initState();
    // Trigger initial load synchronously so loadingPage is true on frame 1 and
    // the empty state never flashes before persisted data arrives.
    unawaited(viewModel.loadLatest());
  }

  AgentRecordContext _agentContextFor(IntegrityIssue issue) {
    final formattedKey = issue.recordKey.startsWith('#')
        ? issue.recordKey
        : '#${issue.recordKey}';
    return AgentRecordContext(
      table: issue.table,
      tableLabel:
          TableDisplayNames.messageOf(issue.table) ??
          FoxyMessage.literal(issue.tableLabel),
      recordKey: formattedKey,
      recordName: context.t.resolve(issue.rule.label),
      keyValues: issue.keyValues,
      summaryFields: {context.t.integrity.integrityCheck.issue: issue.reason},
    );
  }

  void _askAgentAboutIssue(IntegrityIssue issue) {
    routerFacade.navigateToAgent(recordContext: _agentContextFor(issue));
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required String label,
    required String value,
    Widget? trailing,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingXs,
      children: [
        Row(
          spacing: FoxyTheme.spacingXs,
          children: [
            Text(
              label,
              style: TextStyle(
                color: colors.mutedForeground,
                fontSize: FoxyTheme.fontSizeSmall,
              ),
            ),
            ?trailing,
          ],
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
        placeholder: context.t.integrity.integrityCheck.buildFiltersPlaceholder,
        onSubmitted: (_) => viewModel.search(),
      ),
    ];
  }

  Widget _buildSummaryBar(BuildContext context, IntegrityReport report) {
    final colors = FoxyTheme.colorsOf(context);
    final skippedCount = report.skippedDbcTables.length;
    final scopeText = context.t.integrity.integrityCheck.buildSummaryBar(
      scannedTableCount: '${report.scannedTableCount}',
      scannedRuleCount: '${report.scannedRuleCount}',
      dBC: skippedCount > 0
          ? context.t.integrity.scan.skipped(skippedCount)
          : '',
    );
    return Wrap(
      spacing: FoxyTheme.spacingSm,
      runSpacing: FoxyTheme.spacingXs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          context.t.integrity.integrityCheck.lastScan,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
            fontWeight: FoxyTheme.fontWeightMedium,
          ),
        ),
        if (!report.hasIssues)
          FoxyBadge.tinted(
            context.t.integrity.integrityCheck.label0Questions,
            color: colors.successAccent,
            dot: true,
            size: FoxyBadgeSize.compact,
          )
        else ...[
          if (report.errorCount > 0)
            FoxyBadge.tinted(
              context.t.integrity.integrityCheck.error('${report.errorCount}'),
              color: colors.destructive,
              dot: true,
              size: FoxyBadgeSize.compact,
            )
          else
            FoxyBadge.neutral(
              context.t.integrity.integrityCheck.label0Errors,
              size: FoxyBadgeSize.compact,
            ),
          if (report.warningCount > 0)
            FoxyBadge.tinted(
              context.t.integrity.integrityCheck.aWarning(
                '${report.warningCount}',
              ),
              color: colors.warningAccent,
              dot: true,
              size: FoxyBadgeSize.compact,
            )
          else
            FoxyBadge.neutral(
              context.t.integrity.integrityCheck.label0Warnings,
              size: FoxyBadgeSize.compact,
            ),
        ],
        Text(
          scopeText,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final report = viewModel.report.value;
    final issues = viewModel.pagedIssues.value;
    final section = FoxyTableSection(
      createLabel: context.t.integrity.integrityCheck.startScan,
      createEnabled: !viewModel.isScanning,
      onCreate: _showScanDialog,
      page: viewModel.currentPage.value,
      pageSize: viewModel.pageSize,
      total: viewModel.filteredCount.value,
      onPageChange: viewModel.setPage,
      table: FoxyDataTable<IntegrityIssue>(
        loading: viewModel.loadingPage.value,
        queryVersion: viewModel.queryVersion.value,
        emptyText: _emptyTableText(report),
        rows: issues,
        onRowDoubleTap: _openIssue,
        onRowSecondaryTapDownWithDetails: (issue, details) {
          _showContextMenu(context, issue, details.globalPosition);
        },
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.integrity.integrityCheck.severity,
            width: 120,
            cell: (_, issue) => FoxyBadge.tinted(
              context.t.resolve(issue.severity.label),
              color: issue.severity == IntegritySeverity.error
                  ? colors.destructive
                  : colors.warningAccent,
              dot: true,
              size: FoxyBadgeSize.compact,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.integrity.integrityCheck.rule,
            width: 180,
            cell: (_, issue) => Text(context.t.resolve(issue.rule.label)),
          ),
          FoxyTableColumn.flex(
            label: context.t.integrity.integrityCheck.location,
            flex: 1,
            cell: (_, issue) => Text('${issue.table} · ${issue.recordKey}'),
          ),
          FoxyTableColumn.flex(
            label: context.t.integrity.integrityCheck.reason,
            flex: 1,
            cell: (_, issue) => Text(issue.reason),
          ),
        ],
      ),
    );
    if (report == null) return section;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingSm,
      children: [
        _buildSummaryBar(context, report),
        Expanded(child: section),
      ],
    );
  }

  bool _canLocate(IntegrityIssue issue) {
    return issue.canLocate &&
        routeResolver.resolveDetail(issue.table, issue.keyValues) != null;
  }

  Future<void> _copyReason(String reason) async {
    await Clipboard.setData(ClipboardData(text: reason));
    if (!mounted) return;
    DialogUtil.instance.successMessage(
      FoxyTexts.msg.integrity.integrityCheck.theCauseOfTheAnomalyHas,
    );
  }

  String _emptyTableText(IntegrityReport? report) {
    if (report == null) {
      return context.t.integrity.integrityCheck.emptyTableText;
    }
    if (report.totalIssueCount == 0) {
      return context
          .t
          .integrity
          .integrityCheck
          .noDataProblemsHaveBeenIdentified;
    }
    if (viewModel.filteredCount.value == 0) {
      return context
          .t
          .integrity
          .integrityCheck
          .noMatchesUnderCurrentFilterConditions;
    }
    return context.t.common.noData;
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

  RouterMenu? _parentMenuFor(RouterMenu menu) {
    if (RouterMenu.sidebarMenus(const []).contains(menu)) return null;
    if (!GetIt.instance.isRegistered<FeatureStateViewModel>()) {
      return RouterMenu.more;
    }
    final pinned = GetIt.instance
        .get<FeatureStateViewModel>()
        .pinnedFeatures
        .value
        .any((feature) => feature.menu == menu);
    return pinned ? null : RouterMenu.more;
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
        if (canLocate)
          ShadContextMenuItem(
            leading: const Icon(
              HugeIcons.strokeRoundedArrowUpRight01,
              size: FoxyTheme.iconSizeMd,
            ),
            onPressed: () => _openIssue(issue),
            child: Text(context.t.integrity.integrityCheck.goingToFixIt),
          ),
        ShadContextMenuItem(
          leading: const Icon(
            HugeIcons.strokeRoundedEye,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _showIssueDetailDialog(issue),
          child: Text(context.t.integrity.integrityCheck.viewDetails),
        ),
        ShadContextMenuItem(
          leading: const Icon(
            HugeIcons.strokeRoundedAiSparkles,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _askAgentAboutIssue(issue),
          child: Text(context.t.integrity.integrityCheck.askTheScholar),
        ),
      ],
    );
  }

  void _showIssueDetailDialog(IntegrityIssue issue) {
    final detailRoute = issue.canLocate
        ? routeResolver.resolveDetail(issue.table, issue.keyValues)
        : null;
    final listRoute = routeResolver.resolveList(issue.table);
    DialogUtil.show<void>(
      context: context,
      builder: (context) {
        final colors = FoxyTheme.colorsOf(context);
        final keyEntries = issue.keyValues.entries
            .map((entry) => '${entry.key} = ${entry.value}')
            .join(context.t.common.listSeparator);
        return FoxyDialog(
          title: context
              .t
              .integrity
              .integrityCheck
              .detailsOfMedicalExaminationProblems,
          actions: [
            Expanded(
              child: Wrap(
                spacing: FoxyTheme.spacingSm,
                runSpacing: FoxyTheme.spacingSm,
                children: [
                  FoxyButton.outline(
                    onPressed: () {
                      Navigator.of(context).pop();
                      _askAgentAboutIssue(issue);
                    },
                    leading: const Icon(
                      HugeIcons.strokeRoundedAiSparkles,
                      size: FoxyTheme.iconSizeSm,
                    ),
                    child: Text(
                      context.t.integrity.integrityCheck.askTheScholar2,
                    ),
                  ),
                  if (listRoute != null)
                    FoxyButton.outline(
                      onPressed: () {
                        Navigator.of(context).pop();
                        routerFacade.navigateToMenu(
                          listRoute.menu,
                          parentMenu: _parentMenuFor(listRoute.menu),
                        );
                      },
                      child: Text(
                        context.t.integrity.integrityCheck.open(
                          listRoute.menu.title,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            FoxyButton.outline(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.t.common.close),
            ),
            if (detailRoute != null)
              FoxyButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  routerFacade.pushDetail(
                    route: detailRoute.route,
                    menu: detailRoute.menu,
                  );
                },
                child: Text(context.t.integrity.integrityCheck.goingToFixIt),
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
                      context.t.resolve(issue.severity.label),
                      color: issue.severity == IntegritySeverity.error
                          ? colors.destructive
                          : colors.warningAccent,
                      dot: true,
                      size: FoxyBadgeSize.compact,
                    ),
                    Text(
                      context.t.resolve(issue.rule.label),
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: FoxyTheme.fontSizeBody,
                        fontWeight: FoxyTheme.fontWeightSemibold,
                      ),
                    ),
                  ],
                ),
                if (detailRoute == null)
                  FoxyDialog.hint(
                    context,
                    context
                        .t
                        .integrity
                        .integrityCheck
                        .showIssueDetailDialogChildren,
                  ),
                _buildDetailRow(
                  context,
                  label: context.t.integrity.integrityCheck.table,
                  value: context.t.integrity.integrityCheck.tableWithName(
                    label:
                        TableDisplayNames.messageOf(issue.table) ??
                        FoxyMessage.literal(issue.tableLabel),
                    table: issue.table,
                  ),
                ),
                _buildDetailRow(
                  context,
                  label: context.t.integrity.integrityCheck.recordKey,
                  value: keyEntries.isNotEmpty ? keyEntries : issue.recordKey,
                ),
                _buildDetailRow(
                  context,
                  label: context.t.integrity.integrityCheck.issue,
                  value: issue.reason,
                  trailing: FoxyIconButton.ghost(
                    icon: HugeIcons.strokeRoundedCopy01,
                    size: FoxyIconButtonSize.xs,
                    semanticLabel:
                        context.t.integrity.integrityCheck.copyReasonUnusual,
                    onPressed: () => unawaited(_copyReason(issue.reason)),
                  ),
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
