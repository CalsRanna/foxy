import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/activity_log/page/activity_sql_export_dialog.dart';
import 'package:foxy/feature/activity_log/use_case/rollback_activity_log_use_case.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

class ActivityLogDetail extends StatefulWidget {
  final ActivityLogEntity activity;

  const ActivityLogDetail({super.key, required this.activity});

  @override
  State<ActivityLogDetail> createState() => _ActivityLogDetailState();

  static String _rowActionLabel(ActivityRowChange row, FoxyTexts texts) {
    final before = row.beforeKey;
    final after = row.afterKey;
    if (before == null && after != null) return texts.common.create;
    if (before != null && after == null) return texts.common.delete;
    if (before != null &&
        after != null &&
        !const DeepCollectionEquality().equals(before, after)) {
      return texts.activity.activityLogDetail.primaryKeyChanged;
    }
    return texts.common.update;
  }
}

class _ActivityLogDetailState extends State<ActivityLogDetail> {
  var _rollingBack = false;

  ActivityLogEntity get activity => widget.activity;

  @override
  Widget build(BuildContext context) {
    final details = activity.details;
    final source = details?.sourceKey;
    final rows = details?.rows ?? const <ActivityRowChange>[];
    final entityName = activity.entityName.trim().isEmpty
        ? context.t.activity.activityLogDetail.untitledRecord
        : activity.entityName;
    final eligibility = RollbackActivityLogUseCase.checkEligibility(activity);

    return FoxyDialog(
      title: '${context.t.resolve(activity.actionType.label)} $entityName',
      description: _descriptionText(),
      dismissible: !_rollingBack,
      actions: [
        if (rows.isNotEmpty) ...[
          FoxyButton.outline(
            enabled: !_rollingBack,
            onPressed: _openExportDialog,
            child: Text(context.t.activity.activityLogDetail.exportSql),
          ),
          const Spacer(),
        ],
        FoxyButton.outline(
          enabled: !_rollingBack,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.close),
        ),
        FoxyButton.destructive(
          enabled: eligibility.canRollback && !_rollingBack,
          disabledTooltip: eligibility.reason == null
              ? null
              : context.t.resolve(eligibility.reason!),
          onPressed: _rollback,
          child: Text(
            _rollingBack
                ? context.t.activity.activityLogDetail.undoing
                : context.t.activity.activityLogDetail.undoChange,
          ),
        ),
      ],
      child: SelectionArea(
        child: Column(
          spacing: FoxyTheme.spacingLg,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (source != null) _CopySourceRow(sourceKey: source),
            if (rows.isEmpty)
              const _EmptyDetailState()
            else
              ...rows.map(
                (row) => _RowSection(
                  row: row,
                  showTableLabel:
                      rows.length > 1 ||
                      ActivityLogPresentation.tableDisplayName(
                            row.table,
                            texts: context.t,
                          ) !=
                          ActivityLogPresentation.tableDisplayName(
                            activity.module,
                            texts: context.t,
                          ),
                  showRowAction:
                      rows.length > 1 ||
                      ActivityLogDetail._rowActionLabel(row, context.t) !=
                          context.t.resolve(activity.actionType.label),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _descriptionText() {
    final details = activity.details;
    final rows = details?.rows ?? const <ActivityRowChange>[];
    final fieldCount = details?.fieldCount ?? 0;
    final moduleLabel =
        ActivityLogPresentation.tableDisplayName(
          activity.module,
          texts: context.t,
        ) ??
        activity.module;
    final parts = <String>[
      moduleLabel,
      activity.worldDatabase ??
          context.t.activity.activityLogDetail.sourceWorldBankUnknown,
      ActivityLogPresentation.timestamp(activity.createdAt),
      if (fieldCount > 0)
        context.t.activity.activityLogDetail.fields('$fieldCount')
      else if (rows.isNotEmpty)
        context.t.activity.activityLogDetail.impactLog('${rows.length}'),
    ];
    return parts.join(' · ');
  }

  void _openExportDialog() {
    DialogUtil.show<void>(
      context: context,
      builder: (_) => ActivitySqlExportDialog(activity: activity),
    );
  }

  Future<void> _rollback() async {
    final confirmed = await DialogUtil.instance.confirm(
      title: context.t.activity.activityLogDetail.confirmUndo,
      description: context.t.activity.activityLogDetail.rollbackDescription(
        context.t.resolve(activity.actionType.label),
      ),
      confirmText: context.t.activity.activityLogDetail.undo,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    setState(() => _rollingBack = true);
    try {
      await GetIt.instance.get<RollbackActivityLogUseCase>().execute(
        activity,
        texts: context.t,
      );
      if (!mounted) return;
      DialogUtil.instance.successMessage(
        FoxyTexts.msg.activity.activityLogDetail.changeUndone,
      );
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.activity.activityLogDetail.undoingFailed(
          FoxyExceptions.describe(error),
        ),
      );
    } finally {
      if (mounted) setState(() => _rollingBack = false);
    }
  }
}

class _CollapsedDiffToggle extends StatefulWidget {
  final int count;
  final VoidCallback onExpand;

  const _CollapsedDiffToggle({required this.count, required this.onExpand});

  @override
  State<_CollapsedDiffToggle> createState() => _CollapsedDiffToggleState();
}

class _CollapsedDiffToggleState extends State<_CollapsedDiffToggle> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final label = context.t.activity.activityLogDetail.expandLineUnchanged(
      '${widget.count}',
    );
    final background = _hovered || _focused
        ? colors.accent
        : colors.muted.withValues(alpha: FoxyTheme.alphaStrong);
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onExpand();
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
          label: label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onExpand,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
                vertical: FoxyTheme.spacingXs,
              ),
              decoration: BoxDecoration(color: background),
              foregroundDecoration: _focused
                  ? BoxDecoration(
                      border: Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                    )
                  : null,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
                  color: _hovered || _focused
                      ? colors.foreground
                      : colors.mutedForeground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CopySourceRow extends StatelessWidget {
  final Map<String, Object?> sourceKey;

  const _CopySourceRow({required this.sourceKey});

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final keyText = sourceKey.entries
        .map(
          (entry) =>
              '${entry.key}=${ActivityLogPresentation.formatKeyValue(entry.value, texts: context.t)}',
        )
        .join(' · ');

    return FoxyDialog.panel(
      context,
      readOnly: true,
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Text(
            context.t.activity.activityLogDetail.copySource,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              fontWeight: FoxyTheme.fontWeightMedium,
              color: colors.mutedForeground,
            ),
          ),
          Expanded(
            child: Text(
              keyText,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeSmall,
                color: colors.foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyDetailState extends StatelessWidget {
  const _EmptyDetailState();

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return FoxyDialog.panel(
      context,
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingLg,
        vertical: FoxyTheme.spacing2xl,
      ),
      child: Column(
        spacing: FoxyTheme.spacingXs,
        children: [
          Text(
            context.t.activity.activityLogDetail.noChanges,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeBody,
              fontWeight: FoxyTheme.fontWeightMedium,
              color: colors.foreground,
            ),
          ),
          Text(
            context.t.activity.activityLogDetail.noFieldLevelDetails,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: colors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _FieldChangeRow extends StatelessWidget {
  static const _labelWidth = 176.0;

  final ActivityRowChange row;
  final String column;
  final ActivityFieldChange change;
  final bool wide;

  const _FieldChangeRow({
    required this.row,
    required this.column,
    required this.change,
    required this.wide,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final (before, after) = ActivityLogPresentation.changeSemantics(
      row,
      column,
    );
    final label = ActivityLogPresentation.fieldLabel(
      row.table,
      column,
      texts: context.t,
    );
    final flagDiff = identical(before, after)
        ? ActivityLogPresentation.diffFlags(change, before)
        : null;

    final labelWidget = Column(
      spacing: FoxyTheme.spacingXs,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: FoxyTheme.fontSizeBody,
            fontWeight: FoxyTheme.fontWeightMedium,
            color: colors.foreground,
          ),
        ),
        if (label != column)
          Text(
            column,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: colors.mutedForeground,
            ),
          ),
      ],
    );

    if (flagDiff != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: wide
            ? Row(
                spacing: FoxyTheme.spacingSm,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: _labelWidth, child: labelWidget),
                  Expanded(child: _FlagDiffView(diff: flagDiff)),
                ],
              )
            : Column(
                spacing: FoxyTheme.spacingSm,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  labelWidget,
                  _FlagDiffView(diff: flagDiff),
                ],
              ),
      );
    }

    final beforeText = ActivityLogPresentation.formatValue(
      change.before,
      texts: context.t,
      semantics: before,
    );
    final afterText = ActivityLogPresentation.formatValue(
      change.after,
      texts: context.t,
      semantics: after,
    );
    final isShortSingleLine =
        !beforeText.contains('\n') &&
        !afterText.contains('\n') &&
        beforeText.length + afterText.length < 140;

    if (!isShortSingleLine) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: Column(
          spacing: FoxyTheme.spacingSm,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            labelWidget,
            _MultilineDiffBlock(before: beforeText, after: afterText),
          ],
        ),
      );
    }

    final beforeWidget = _ValueText(
      text: beforeText,
      isEmpty: ActivityLogPresentation.isEmptySentinel(change.before),
      isAfter: false,
    );
    final afterWidget = _ValueText(
      text: afterText,
      isEmpty: ActivityLogPresentation.isEmptySentinel(change.after),
      isAfter: true,
    );

    if (wide) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: Row(
          spacing: FoxyTheme.spacingSm,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: _labelWidth, child: labelWidget),
            Expanded(child: beforeWidget),
            Expanded(child: afterWidget),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Column(
        spacing: FoxyTheme.spacingXs,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelWidget,
          Wrap(
            spacing: FoxyTheme.spacingXs,
            runSpacing: FoxyTheme.spacingXs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              beforeWidget,
              Text(
                '→',
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
                  color: colors.mutedForeground,
                ),
              ),
              afterWidget,
            ],
          ),
        ],
      ),
    );
  }
}

class _FlagChip extends StatelessWidget {
  final String marker;
  final String label;
  final Color markerColor;
  final Color textColor;
  final Color background;

  const _FlagChip({
    required this.marker,
    required this.label,
    required this.markerColor,
    required this.textColor,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingSm,
        vertical: FoxyTheme.spacingXs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
      ),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            fontSize: FoxyTheme.fontSizeSmall,
            height: FoxyTheme.lineHeightCompact,
          ),
          children: [
            TextSpan(
              text: '$marker ',
              style: TextStyle(
                color: markerColor,
                fontWeight: FoxyTheme.fontWeightSemibold,
              ),
            ),
            TextSpan(
              text: label,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlagDiffView extends StatelessWidget {
  final ActivityFlagDiff diff;

  const _FlagDiffView({required this.diff});

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final addedColor = colors.successAccent;
    final removedColor = colors.destructive;

    return Column(
      spacing: FoxyTheme.spacingXs,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: FoxyTheme.spacingXs,
          runSpacing: FoxyTheme.spacingXs,
          children: [
            ...diff.added.map(
              (item) => _FlagChip(
                marker: '+',
                label: context.t.resolve(item.label),
                markerColor: addedColor,
                textColor: colors.foreground,
                background: addedColor.withValues(alpha: FoxyTheme.alphaSubtle),
              ),
            ),
            ...diff.removed.map(
              (item) => _FlagChip(
                marker: '-',
                label: context.t.resolve(item.label),
                markerColor: removedColor,
                textColor: colors.mutedForeground,
                background: removedColor.withValues(
                  alpha: FoxyTheme.alphaSubtle,
                ),
              ),
            ),
          ],
        ),
        Text(
          '${diff.before} → ${diff.after}',
          style: TextStyle(
            fontSize: FoxyTheme.fontSizeSmall,
            color: colors.mutedForeground,
          ),
        ),
      ],
    );
  }
}

class _MultilineDiffBlock extends StatefulWidget {
  final String before;
  final String after;

  const _MultilineDiffBlock({required this.before, required this.after});

  @override
  State<_MultilineDiffBlock> createState() => _MultilineDiffBlockState();
}

class _MultilineDiffBlockState extends State<_MultilineDiffBlock> {
  final _expandedSections = <int>{};
  late List<ActivityDiffSection> _sections;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final children = <Widget>[];

    for (var i = 0; i < _sections.length; i++) {
      final section = _sections[i];
      if (section.collapsed && !_expandedSections.contains(i)) {
        children.add(_buildCollapsedToggle(context, i, section.lines.length));
      } else {
        for (var j = 0; j < section.lines.length; j++) {
          children.add(_buildDiffLine(context, section.lines[j]));
        }
      }
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
      child: Container(
        decoration: BoxDecoration(
          color: colors.muted.withValues(alpha: FoxyTheme.alphaMuted),
          borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
          border: Border.all(
            color: colors.border.withValues(alpha: FoxyTheme.alphaStrong),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _MultilineDiffBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.before != widget.before || oldWidget.after != widget.after) {
      _expandedSections.clear();
      _sections = ActivityLogPresentation.diffLines(
        widget.before,
        widget.after,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _sections = ActivityLogPresentation.diffLines(widget.before, widget.after);
  }

  Widget _buildCollapsedToggle(BuildContext context, int index, int count) {
    return _CollapsedDiffToggle(
      count: count,
      onExpand: () => setState(() => _expandedSections.add(index)),
    );
  }

  Widget _buildDiffLine(BuildContext context, ActivityDiffLine line) {
    final colors = FoxyTheme.colorsOf(context);
    final addedColor = colors.successAccent;
    final removedColor = colors.destructive;
    final (background, markerColor, textColor) = switch (line.marker) {
      '-' => (
        removedColor.withValues(alpha: FoxyTheme.alphaSubtle),
        removedColor,
        colors.foreground,
      ),
      '+' => (
        addedColor.withValues(alpha: FoxyTheme.alphaSubtle),
        addedColor,
        colors.foreground,
      ),
      _ => (
        FoxyTheme.transparent,
        colors.mutedForeground,
        colors.mutedForeground,
      ),
    };
    const lineStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeSmall,
      height: FoxyTheme.lineHeightBody,
    );

    return ColoredBox(
      color: background,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingMd),
        child: Text.rich(
          TextSpan(
            style: lineStyle,
            children: [
              TextSpan(
                text: '${line.marker} ',
                style: TextStyle(
                  color: markerColor,
                  fontWeight: FoxyTheme.fontWeightSemibold,
                ),
              ),
              TextSpan(
                text: line.text,
                style: TextStyle(color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RowSection extends StatelessWidget {
  final ActivityRowChange row;
  final bool showTableLabel;
  final bool showRowAction;

  const _RowSection({
    required this.row,
    required this.showTableLabel,
    required this.showRowAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final before = row.beforeKey;
    final after = row.afterKey;
    final isInsert = before == null && after != null;
    final isDelete = before != null && after == null;
    final isKeyRenamed =
        before != null &&
        after != null &&
        !const DeepCollectionEquality().equals(before, after);

    final tableLabel = showTableLabel
        ? ActivityLogPresentation.tableDisplayName(row.table, texts: context.t)
        : null;
    final keySummary = _formatKeySummary(
      before,
      after,
      isKeyRenamed,
      context.t,
    );
    final changeEntries = row.changes.entries.toList();

    return Column(
      spacing: FoxyTheme.spacingSm,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: FoxyTheme.spacingSm,
          runSpacing: FoxyTheme.spacingXs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (tableLabel != null)
              Text(
                tableLabel,
                style: TextStyle(
                  color: colors.foreground,
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightSemibold,
                ),
              ),
            Text(
              row.table,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeSmall,
                color: colors.mutedForeground,
              ),
            ),
            if (keySummary.isNotEmpty)
              FoxyBadge.neutral(keySummary, size: FoxyBadgeSize.compact),
            if (showRowAction)
              FoxyBadge.outline(
                ActivityLogDetail._rowActionLabel(row, context.t),
                size: FoxyBadgeSize.compact,
              ),
          ],
        ),
        FoxyDialog.panel(
          context,
          child: changeEntries.isEmpty
              ? _buildEmptyChangesBody(
                  context,
                  isInsert: isInsert,
                  isDelete: isDelete,
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 460;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (wide)
                          FoxyDialog.tableHeader(
                            context,
                            child: Row(
                              spacing: FoxyTheme.spacingSm,
                              children: [
                                SizedBox(
                                  width: _FieldChangeRow._labelWidth,
                                  child: Text(
                                    context.t.activity.activityLogDetail.field,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    context.t.activity.activityLogDetail.before,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    context.t.activity.activityLogDetail.after,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ..._interleaveDividers(
                          context,
                          changeEntries
                              .map(
                                (entry) => _FieldChangeRow(
                                  row: row,
                                  column: entry.key,
                                  change: entry.value,
                                  wide: wide,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyChangesBody(
    BuildContext context, {
    required bool isInsert,
    required bool isDelete,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    final message = switch ((isInsert, isDelete)) {
      (true, _) =>
        context.t.activity.activityLogDetail.newRecordWithoutInitialValues,
      (_, true) => context.t.activity.activityLogDetail.deleted,
      _ => context.t.activity.activityLogDetail.discrepanciesNotAvailable,
    };
    return Padding(
      padding: const EdgeInsets.all(FoxyTheme.spacingMd),
      child: Text(
        message,
        style: TextStyle(
          fontSize: FoxyTheme.fontSizeBody,
          color: colors.mutedForeground,
        ),
      ),
    );
  }

  String _formatKey(Map<String, Object?> key, FoxyTexts texts) => key.entries
      .map(
        (entry) =>
            '${entry.key}=${ActivityLogPresentation.formatKeyValue(entry.value, texts: texts)}',
      )
      .join(' · ');

  String _formatKeySummary(
    Map<String, Object?>? before,
    Map<String, Object?>? after,
    bool isKeyRenamed,
    FoxyTexts texts,
  ) {
    if (isKeyRenamed && before != null && after != null) {
      return '${_formatKey(before, texts)} → ${_formatKey(after, texts)}';
    }
    final key = after ?? before;
    return key == null ? '' : _formatKey(key, texts);
  }

  List<Widget> _interleaveDividers(BuildContext context, List<Widget> items) {
    final result = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      if (i > 0) {
        result.add(const Divider(height: 1));
      }
      result.add(items[i]);
    }
    return result;
  }
}

class _ValueText extends StatelessWidget {
  final String text;
  final bool isEmpty;
  final bool isAfter;

  const _ValueText({
    required this.text,
    required this.isEmpty,
    required this.isAfter,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final color = isEmpty
        ? colors.mutedForeground.withValues(alpha: FoxyTheme.alphaStrong)
        : isAfter
        ? colors.foreground
        : colors.mutedForeground;

    return Text(
      text,
      style: TextStyle(
        fontSize: FoxyTheme.fontSizeBody,
        height: FoxyTheme.lineHeightBody,
        fontWeight: isAfter && !isEmpty
            ? FoxyTheme.fontWeightMedium
            : FoxyTheme.fontWeightRegular,
        fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
        color: color,
      ),
    );
  }
}
