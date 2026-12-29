import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Displays reverse-reference ("Where Used") results for a target entity in a
/// right-hand modal side sheet with click-through navigation to detail pages.
class WhereUsedSheet extends StatefulWidget {
  final WhereUsedTarget target;
  final WhereUsedQueryUseCase? queryUseCase;
  final RouteResolver? routeResolver;
  final RouterFacade? routerFacade;

  const WhereUsedSheet({
    super.key,
    required this.target,
    this.queryUseCase,
    this.routeResolver,
    this.routerFacade,
  });

  @override
  State<WhereUsedSheet> createState() => _WhereUsedSheetState();

  /// Opens [WhereUsedSheet] sliding in from the right edge of the window.
  static Future<void> show(
    BuildContext context, {
    required WhereUsedTarget target,
    WhereUsedQueryUseCase? queryUseCase,
    RouteResolver? routeResolver,
    RouterFacade? routerFacade,
  }) {
    return showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      barrierColor: FoxyTheme.colorsOf(context).dialogBarrierColor,
      useRootNavigator: true,
      opaque: false,
      builder: (_) => WhereUsedSheet(
        target: target,
        queryUseCase: queryUseCase,
        routeResolver: routeResolver,
        routerFacade: routerFacade,
      ),
    );
  }
}

class _WhereUsedHoverRow extends StatefulWidget {
  final VoidCallback onTap;
  final String? semanticLabel;
  final bool? expanded;
  final Widget child;

  const _WhereUsedHoverRow({
    required this.onTap,
    this.semanticLabel,
    this.expanded,
    required this.child,
  });

  @override
  State<_WhereUsedHoverRow> createState() => _WhereUsedHoverRowState();
}

class _WhereUsedHoverRowState extends State<_WhereUsedHoverRow> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onTap();
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Semantics(
          button: true,
          expanded: widget.expanded,
          label: widget.semanticLabel,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: FoxyTheme.motionDuration(context, FoxyTheme.motionFast),
              curve: FoxyTheme.motionCurve,
              color: _hovered || _focused
                  ? colors.accent.withValues(alpha: FoxyTheme.alphaStrong)
                  : colors.accent.withValues(alpha: 0),
              foregroundDecoration: _focused
                  ? BoxDecoration(
                      border: Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                    )
                  : null,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class _WhereUsedSheetState extends State<WhereUsedSheet> {
  static const _initialExpandedGroups = 3;
  static const _sheetWidth = 520.0;
  static const _horizontalViewportMargin = 32.0;

  late final WhereUsedQueryUseCase _queryUseCase;
  late final RouteResolver _routeResolver;
  late final RouterFacade _routerFacade;

  WhereUsedCancelToken _cancelToken = WhereUsedCancelToken();
  WhereUsedProgress? _progress;
  WhereUsedReport? _report;
  FoxyMessage? _error;
  bool _loading = true;
  final Set<String> _expandedTables = {};

  @override
  Widget build(BuildContext context) {
    final target = widget.target;
    final tableLabel = context.t.metadata(
      target.tableLabel ?? _routeResolver.tableDisplayName(target.table),
    );
    final name = target.displayName?.trim();
    final description = name != null && name.isNotEmpty
        ? '$tableLabel ${target.recordKey} · $name'
        : '$tableLabel ${target.recordKey}';

    final screenWidth = MediaQuery.sizeOf(context).width;
    final maxAllowedWidth = (screenWidth - _horizontalViewportMargin).clamp(
      0.0,
      _sheetWidth,
    );
    final width = maxAllowedWidth > 0 ? maxAllowedWidth : _sheetWidth;

    return ShadSheet(
      title: Text(context.t.integrity.whereUsedSheet.references),
      description: Text(description),
      titlePinned: true,
      descriptionPinned: true,
      expandCrossSide: true,
      scrollable: true,
      constraints: BoxConstraints(minWidth: width, maxWidth: width),
      child: _buildBody(context),
    );
  }

  @override
  void dispose() {
    _cancelToken.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _queryUseCase =
        widget.queryUseCase ?? GetIt.instance.get<WhereUsedQueryUseCase>();
    _routeResolver =
        widget.routeResolver ?? GetIt.instance.get<RouteResolver>();
    _routerFacade = widget.routerFacade ?? GetIt.instance.get<RouterFacade>();
    unawaited(_runQuery(initial: true));
  }

  Widget _buildBody(BuildContext context) {
    if (_loading) {
      final progress = _progress;
      final detail = progress == null || progress.totalTables == 0
          ? context.t.integrity.whereUsedSheet.checkingAssociationTableStructure
          : context.t.integrity.whereUsedSheet.scannedTable(
              completedTables: '${progress.completedTables}',
              totalTables: '${progress.totalTables}',
              currentTableLabel: progress.currentTableLabel == null
                  ? ''
                  : ' · ${context.t.metadata(progress.currentTableLabel!)}',
            );
      return FoxyDialog.loadingPanel(
        context,
        label: context.t.integrity.whereUsedSheet.queryingReferences,
        detail: detail,
      );
    }

    if (_error != null) {
      return FoxyDialog.panel(
        context,
        readOnly: true,
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingLg,
          vertical: FoxyTheme.spacing2xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingSm,
          children: [
            FoxyDialog.hint(
              context,
              context
                  .t
                  .integrity
                  .whereUsedSheet
                  .quotedQueriesCouldNotBeCompleted,
            ),
            FoxyButton.outline(
              size: FoxyButtonSize.sm,
              onPressed: _runQuery,
              child: Text(context.t.integrity.whereUsedSheet.query),
            ),
          ],
        ),
      );
    }

    final report = _report;
    if (report == null) return const SizedBox.shrink();

    return SelectionArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingSm,
        children: [
          _buildSummaryBar(context, report),
          if (report.groups.isEmpty)
            _buildEmptyState(context, report)
          else
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: FoxyTheme.spacingSm,
              children: [
                for (final group in report.groups)
                  _buildGroupCard(context, group),
              ],
            ),
          if (report.skippedDbcTables.isNotEmpty)
            _buildSkippedDbcNotice(context, report.skippedDbcTables),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WhereUsedReport report) {
    final colors = FoxyTheme.colorsOf(context);
    return FoxyDialog.panel(
      context,
      readOnly: true,
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingLg,
        vertical: FoxyTheme.spacing2xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingXs,
        children: [
          Icon(
            HugeIcons.strokeRoundedUnlink01,
            size: FoxyTheme.iconSizeMd,
            color: colors.mutedForeground,
          ),
          Text(
            context.t.integrity.whereUsedSheet.noOtherTableCitingThisRecord,
            style: TextStyle(
              color: colors.foreground,
              fontSize: FoxyTheme.fontSizeBody,
              fontWeight: FoxyTheme.fontWeightMedium,
            ),
          ),
          FoxyDialog.hint(
            context,
            context.t.integrity.whereUsedSheet.buildEmptyStateChildren(
              '${report.scannedTableCount}',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupCard(BuildContext context, WhereUsedGroupResult group) {
    final colors = FoxyTheme.colorsOf(context);
    final expanded = _expandedTables.contains(group.sourceTable);
    final showMatchRole =
        group.matchedLabels.length > 1 || group.matchedColumns.length > 1;
    final countText = group.errorMessage != null
        ? context.t.integrity.whereUsedSheet.queryAnomaly
        : group.hasMore
        ? context.t.integrity.whereUsedSheet.previous(
            value: '${group.records.length}',
            totalCount: '${group.totalCount}',
          )
        : context.t.integrity.whereUsedSheet.rule('${group.totalCount}');

    return FoxyDialog.panel(
      context,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _WhereUsedHoverRow(
            onTap: () => _toggleGroup(group.sourceTable),
            semanticLabel: context.t.metadata(group.sourceTableLabel),
            expanded: expanded,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
                vertical: FoxyTheme.spacingSm,
              ),
              child: Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  Icon(
                    expanded
                        ? HugeIcons.strokeRoundedArrowDown01
                        : HugeIcons.strokeRoundedArrowRight01,
                    size: FoxyTheme.iconSizeSm,
                    color: colors.mutedForeground,
                  ),
                  Expanded(
                    child: Row(
                      spacing: FoxyTheme.spacingXs,
                      children: [
                        Flexible(
                          child: Text(
                            context.t.metadata(group.sourceTableLabel),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colors.foreground,
                              fontSize: FoxyTheme.fontSizeBody,
                              fontWeight: FoxyTheme.fontWeightSemibold,
                            ),
                          ),
                        ),
                        if (group.isDbcTable)
                          FoxyBadge.tinted(
                            'DBC',
                            color: colors.secondaryAccent,
                            size: FoxyBadgeSize.compact,
                          ),
                      ],
                    ),
                  ),
                  group.errorMessage != null
                      ? FoxyBadge.tinted(countText, color: colors.destructive)
                      : FoxyBadge.neutral(
                          countText,
                          foregroundColor: colors.mutedForeground,
                        ),
                ],
              ),
            ),
          ),
          if (expanded) ...[
            const Divider(height: 1),
            if (group.errorMessage != null)
              Padding(
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: Text(
                  group.errorFor(context.t)!,
                  style: TextStyle(
                    color: colors.destructive,
                    fontSize: FoxyTheme.fontSizeSmall,
                  ),
                ),
              )
            else
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < group.records.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _buildRecordRow(
                      context,
                      group.records[i],
                      siblings: group.records,
                      showMatchRole: showMatchRole,
                    ),
                  ],
                  if (group.hasMore) ...[
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: FoxyTheme.spacingMd,
                        vertical: FoxyTheme.spacingSm,
                      ),
                      child: Row(
                        spacing: FoxyTheme.spacingXs,
                        children: [
                          Icon(
                            HugeIcons.strokeRoundedInformationCircle,
                            size: FoxyTheme.iconSizeSm,
                            color: colors.mutedForeground,
                          ),
                          Expanded(
                            child: FoxyDialog.hint(
                              context,
                              context.t.integrity.whereUsedSheet
                                  .buildGroupCardChild(
                                    value: '${group.records.length}',
                                    totalCount: '${group.totalCount}',
                                    valueOther:
                                        '${group.totalCount - group.records.length}',
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecordRow(
    BuildContext context,
    WhereUsedRecord record, {
    required List<WhereUsedRecord> siblings,
    required bool showMatchRole,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    final resolved = _routeResolver.resolveDetail(
      record.sourceTable,
      record.keyValues,
    );
    final preview = record.previewText?.trim();
    final hasPreview = preview != null && preview.isNotEmpty;
    final compactKey = _formatCompactKey(record, siblings);
    final labels = record.matchedLabelsFor(context.t);
    final matchSummary = labels.isNotEmpty
        ? labels.join(context.t.common.listSeparator)
        : record.matchedColumns.join(', ');
    final showRole = showMatchRole && matchSummary.isNotEmpty;

    final titleWidget = hasPreview
        ? LayoutBuilder(
            builder: (_, constraints) {
              // Cap the key width so long composite keys ellipsize cleanly
              // without overflowing or starving the preview text.
              final maxKeyWidth =
                  math.max(0.0, constraints.maxWidth - FoxyTheme.spacingSm) *
                  0.45;
              return Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxKeyWidth),
                    child: Text(
                      compactKey,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.mutedForeground,
                        fontSize: FoxyTheme.fontSizeSmall,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      preview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: FoxyTheme.fontSizeSmall,
                        fontWeight: FoxyTheme.fontWeightMedium,
                      ),
                    ),
                  ),
                ],
              );
            },
          )
        : Text(
            compactKey,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colors.foreground,
              fontSize: FoxyTheme.fontSizeSmall,
              fontWeight: FoxyTheme.fontWeightMedium,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          );

    final content = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingXs,
              children: [
                titleWidget,
                if (showRole)
                  Text(
                    matchSummary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.mutedForeground,
                      fontSize: FoxyTheme.fontSizeSmall,
                    ),
                  ),
              ],
            ),
          ),
          if (resolved != null)
            Icon(
              HugeIcons.strokeRoundedArrowUpRight01,
              size: FoxyTheme.iconSizeSm,
              color: colors.mutedForeground,
            ),
        ],
      ),
    );

    if (resolved == null) return content;

    return _WhereUsedHoverRow(
      onTap: () => _openRecord(resolved),
      semanticLabel: hasPreview ? '$compactKey $preview' : compactKey,
      child: content,
    );
  }

  Widget _buildSkippedDbcNotice(
    BuildContext context,
    List<WhereUsedSkippedDbcTable> skipped,
  ) {
    final labels = skipped
        .take(5)
        .map((table) => context.t.metadata(table.label))
        .join(context.t.common.listSeparator);
    final suffix = skipped.length > 5
        ? context.t.integrity.whereUsedSheet.wait
        : '';
    return Row(
      spacing: FoxyTheme.spacingXs,
      children: [
        Icon(
          HugeIcons.strokeRoundedInformationCircle,
          size: FoxyTheme.iconSizeSm,
          color: FoxyTheme.colorsOf(context).mutedForeground,
        ),
        Expanded(
          child: FoxyDialog.hint(
            context,
            context.t.integrity.whereUsedSheet.buildSkippedDbcNoticeChild(
              value: '${skipped.length}',
              labels: labels,
              suffix: suffix,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryBar(BuildContext context, WhereUsedReport report) {
    final hasMultipleGroups = report.groups.length > 1;
    final allExpanded =
        hasMultipleGroups && _expandedTables.length == report.groups.length;
    final failedTableCount = report.groups
        .where((group) => group.errorMessage != null)
        .length;
    final summary = failedTableCount > 0
        ? context.t.integrity.whereUsedSheet.buildSummaryBar(
            totalHitCount: '${report.totalHitCount}',
            hitTableCount: '${report.hitTableCount}',
            failedTableCount: '$failedTableCount',
          )
        : context.t.integrity.whereUsedSheet.buildSummaryBar2(
            totalHitCount: '${report.totalHitCount}',
            hitTableCount: '${report.hitTableCount}',
          );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(child: FoxyDialog.hint(context, summary)),
        if (hasMultipleGroups)
          FoxyButton.ghost(
            size: FoxyButtonSize.sm,
            onPressed: () {
              setState(() {
                if (allExpanded) {
                  _expandedTables.clear();
                } else {
                  _expandedTables
                    ..clear()
                    ..addAll(report.groups.map((group) => group.sourceTable));
                }
              });
            },
            child: Text(
              allExpanded
                  ? context.t.integrity.whereUsedSheet.collapseAll
                  : context.t.integrity.whereUsedSheet.expandAll,
            ),
          ),
      ],
    );
  }

  void _openRecord(ResolvedRoute resolved) {
    Navigator.of(context).pop();
    _routerFacade.pushDetail(route: resolved.route, menu: resolved.menu);
  }

  Future<void> _runQuery({bool initial = false}) async {
    _cancelToken.cancel();
    final token = WhereUsedCancelToken();
    _cancelToken = token;

    if (initial) {
      _loading = true;
      _error = null;
      _progress = null;
    } else {
      setState(() {
        _loading = true;
        _error = null;
        _progress = null;
      });
    }

    try {
      final report = await _queryUseCase.execute(
        widget.target,
        cancelToken: token,
        onProgress: (progress) {
          if (!mounted || token.isCancelled) return;
          setState(() => _progress = progress);
        },
      );
      if (!mounted || token.isCancelled) return;
      setState(() {
        _loading = false;
        _report = report;
        _expandedTables
          ..clear()
          ..addAll(
            report.groups
                .take(_initialExpandedGroups)
                .map((group) => group.sourceTable),
          )
          ..addAll(
            report.groups
                .where((group) => group.errorMessage != null)
                .map((group) => group.sourceTable),
          );
      });
    } catch (error) {
      if (!mounted || token.isCancelled) return;
      final message = FoxyExceptions.describe(error);
      setState(() {
        _loading = false;
        _error = message;
      });
      await DialogUtil.show<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => DialogUtil.errorDialog(
          dialogContext,
          dialogContext.t.integrity.whereUsedSheet.quotingQueryFailed(message),
        ),
      );
    }
  }

  void _toggleGroup(String table) {
    setState(() {
      if (!_expandedTables.remove(table)) {
        _expandedTables.add(table);
      }
    });
  }

  static String _formatCompactKey(
    WhereUsedRecord record,
    List<WhereUsedRecord> siblings,
  ) {
    final matchedLower = {
      for (final column in record.matchedColumns) column.toLowerCase(),
    };
    final allEntries = [
      for (final entry in record.keyValues.entries)
        if (entry.value != null) entry,
    ];
    if (allEntries.isEmpty) return record.displayKey;

    final filtered = [
      for (final entry in allEntries)
        if (!matchedLower.contains(entry.key.toLowerCase())) entry,
    ];
    final candidates = filtered.isNotEmpty ? filtered : allEntries;
    if (candidates.length == 1) return '#${candidates.single.value}';

    final parts = <Object>[candidates.first.value!];
    for (final entry in candidates.skip(1)) {
      final distinct = <Object?>{
        for (final sibling in siblings) sibling.keyValues[entry.key],
      };
      if (distinct.length > 1) {
        parts.add(entry.value!);
      }
    }
    return '#${parts.join(':')}';
  }
}
