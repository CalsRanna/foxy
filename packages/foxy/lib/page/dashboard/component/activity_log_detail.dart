import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/model/activity_log_details.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/page/dashboard/component/activity_sql_export_dialog.dart';
import 'package:foxy/use_case/activity_log/rollback_activity_log_use_case.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ActivityLogDetail extends StatefulWidget {
  final ActivityLogEntity activity;

  const ActivityLogDetail({super.key, required this.activity});

  @override
  State<ActivityLogDetail> createState() => _ActivityLogDetailState();

  static String _rowActionLabel(ActivityRowChange row) {
    final before = row.beforeKey;
    final after = row.afterKey;
    if (before == null && after != null) return '新增';
    if (before != null && after == null) return '删除';
    if (before != null &&
        after != null &&
        !const DeepCollectionEquality().equals(before, after)) {
      return '主键变更';
    }
    return '更新';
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
        ? '未命名记录'
        : activity.entityName;
    final eligibility = RollbackActivityLogUseCase.checkEligibility(activity);

    final rollbackButton = ShadButton.destructive(
      enabled: eligibility.canRollback && !_rollingBack,
      onPressed: _rollback,
      child: Text(_rollingBack ? '撤销中…' : '撤销变更'),
    );

    return ShadDialog(
      constraints: DialogUtil.constraints(context),
      title: Text(
        '${activity.actionType.label} $entityName',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      description: Text(_descriptionText()),
      titlePinned: true,
      descriptionPinned: true,
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: [
        if (rows.isNotEmpty) ...[
          ShadButton.outline(
            enabled: !_rollingBack,
            onPressed: _openExportDialog,
            child: const Text('导出 SQL'),
          ),
          const Spacer(),
        ],
        ShadButton.outline(
          enabled: !_rollingBack,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('关闭'),
        ),
        if (eligibility.canRollback)
          rollbackButton
        else
          ShadTooltip(
            builder: (_) => Text(eligibility.reason ?? '该变更不可撤销'),
            child: rollbackButton,
          ),
      ],
      child: SelectionArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            spacing: 16,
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
                        ActivityLogPresentation.tableDisplayName(row.table) !=
                            ActivityLogPresentation.tableDisplayName(
                              activity.module,
                            ),
                    showRowAction:
                        rows.length > 1 ||
                        ActivityLogDetail._rowActionLabel(row) !=
                            activity.actionType.label,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _descriptionText() {
    final details = activity.details;
    final rows = details?.rows ?? const <ActivityRowChange>[];
    final fieldCount = details?.fieldCount ?? 0;
    final moduleLabel =
        ActivityLogPresentation.tableDisplayName(activity.module) ??
        activity.module;
    final parts = <String>[
      moduleLabel,
      ActivityLogPresentation.timestamp(activity.createdAt),
      if (fieldCount > 0)
        '$fieldCount 个字段'
      else if (rows.isNotEmpty)
        '影响 ${rows.length} 条记录',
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
      title: '确认撤销变更',
      description: '确定要撤销这条「${activity.actionType.label}」变更并写回数据库吗？',
      confirmText: '撤销',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    setState(() => _rollingBack = true);
    try {
      await GetIt.instance.get<RollbackActivityLogUseCase>().execute(activity);
      if (!mounted) return;
      DialogUtil.instance.success('已撤销该变更');
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('撤销失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _rollingBack = false);
    }
  }
}

class _CopySourceRow extends StatelessWidget {
  final Map<String, Object?> sourceKey;

  const _CopySourceRow({required this.sourceKey});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final keyText = sourceKey.entries
        .map(
          (entry) =>
              '${entry.key}=${ActivityLogPresentation.formatKeyValue(entry.value)}',
        )
        .join(' · ');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        spacing: 8,
        children: [
          Text(
            '复制来源',
            style: theme.textTheme.muted.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              keyText,
              style: theme.textTheme.small.copyWith(
                fontSize: 12,
                fontFamily: 'monospace',
                fontFamilyFallback: ActivityLogPresentation.monospaceFallback,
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        spacing: 4,
        children: [
          Text(
            '暂无变更明细',
            style: theme.textTheme.small.copyWith(color: colors.foreground),
          ),
          Text(
            '该条动态未记录字段级变更明细',
            style: theme.textTheme.muted.copyWith(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _FieldChangeRow extends StatelessWidget {
  static const _labelWidth = 176.0;

  final String table;
  final String column;
  final ActivityFieldChange change;
  final bool wide;

  const _FieldChangeRow({
    required this.table,
    required this.column,
    required this.change,
    required this.wide,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final semantics = ActivityLogPresentation.columnSemantics(table, column);
    final label = ActivityLogPresentation.fieldLabel(table, column);
    final flagDiff = ActivityLogPresentation.diffFlags(change, semantics);

    final labelWidget = Column(
      spacing: 2,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.small.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (label != column)
          Text(
            column,
            style: theme.textTheme.muted.copyWith(
              fontSize: 11,
              fontFamily: 'monospace',
              fontFamilyFallback: ActivityLogPresentation.monospaceFallback,
            ),
          ),
      ],
    );

    if (flagDiff != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: wide
            ? Row(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: _labelWidth, child: labelWidget),
                  Expanded(child: _FlagDiffView(diff: flagDiff)),
                ],
              )
            : Column(
                spacing: 8,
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
      semantics: semantics,
    );
    final afterText = ActivityLogPresentation.formatValue(
      change.after,
      semantics: semantics,
    );
    final isShortSingleLine =
        !beforeText.contains('\n') &&
        !afterText.contains('\n') &&
        beforeText.length + afterText.length < 140;

    if (!isShortSingleLine) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          spacing: 8,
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          spacing: 12,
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        spacing: 6,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelWidget,
          Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              beforeWidget,
              Text('→', style: theme.textTheme.muted.copyWith(fontSize: 12)),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(fontSize: 12, height: 1.4),
          children: [
            TextSpan(
              text: '$marker ',
              style: TextStyle(color: markerColor, fontWeight: FontWeight.w600),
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final addedColor = ActivityLogPresentation.addedColorFor(brightness);
    final removedColor = ActivityLogPresentation.removedColorFor(brightness);
    final chipAlpha = brightness == Brightness.dark ? 0.14 : 0.08;

    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            ...diff.added.map(
              (item) => _FlagChip(
                marker: '+',
                label: item.label,
                markerColor: addedColor,
                textColor: colors.foreground,
                background: addedColor.withValues(alpha: chipAlpha),
              ),
            ),
            ...diff.removed.map(
              (item) => _FlagChip(
                marker: '-',
                label: item.label,
                markerColor: removedColor,
                textColor: colors.mutedForeground,
                background: removedColor.withValues(alpha: chipAlpha),
              ),
            ),
          ],
        ),
        Text(
          '${diff.before} → ${diff.after}',
          style: theme.textTheme.muted.copyWith(
            fontSize: 11,
            fontFamily: 'monospace',
            fontFamilyFallback: ActivityLogPresentation.monospaceFallback,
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
    final colors = ShadTheme.of(context).colorScheme;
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
      borderRadius: BorderRadius.circular(6),
      child: Container(
        decoration: BoxDecoration(
          color: colors.muted.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: colors.border.withValues(alpha: 0.8)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 4),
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.muted.withValues(alpha: 0.55),
      child: InkWell(
        onTap: () => setState(() => _expandedSections.add(index)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Text(
            '展开 $count 行未变更内容',
            style: theme.textTheme.muted.copyWith(fontSize: 11),
          ),
        ),
      ),
    );
  }

  Widget _buildDiffLine(BuildContext context, ActivityDiffLine line) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final addedColor = ActivityLogPresentation.addedColorFor(brightness);
    final removedColor = ActivityLogPresentation.removedColorFor(brightness);
    final tintAlpha = brightness == Brightness.dark ? 0.14 : 0.08;
    final (background, markerColor, textColor) = switch (line.marker) {
      '-' => (
        removedColor.withValues(alpha: tintAlpha),
        removedColor,
        colors.foreground,
      ),
      '+' => (
        addedColor.withValues(alpha: tintAlpha),
        addedColor,
        colors.foreground,
      ),
      _ => (Colors.transparent, colors.mutedForeground, colors.mutedForeground),
    };
    const monoStyle = TextStyle(
      fontSize: 12,
      height: 1.55,
      fontFamily: 'monospace',
      fontFamilyFallback: ActivityLogPresentation.monospaceFallback,
    );

    return ColoredBox(
      color: background,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
        child: Text.rich(
          TextSpan(
            style: monoStyle,
            children: [
              TextSpan(
                text: '${line.marker} ',
                style: TextStyle(
                  color: markerColor,
                  fontWeight: FontWeight.w600,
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final before = row.beforeKey;
    final after = row.afterKey;
    final isInsert = before == null && after != null;
    final isDelete = before != null && after == null;
    final isKeyRenamed =
        before != null &&
        after != null &&
        !const DeepCollectionEquality().equals(before, after);

    final tableLabel = showTableLabel
        ? ActivityLogPresentation.tableDisplayName(row.table)
        : null;
    final keySummary = _formatKeySummary(before, after, isKeyRenamed);
    final changeEntries = row.changes.entries.toList();

    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (tableLabel != null)
              Text(
                tableLabel,
                style: theme.textTheme.small.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            Text(
              row.table,
              style: theme.textTheme.muted.copyWith(
                fontSize: 12,
                fontFamily: 'monospace',
                fontFamilyFallback: ActivityLogPresentation.monospaceFallback,
              ),
            ),
            if (keySummary.isNotEmpty)
              ShadBadge.secondary(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                child: Text(
                  keySummary,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: colors.secondaryForeground,
                    fontFamily: 'monospace',
                    fontFamilyFallback:
                        ActivityLogPresentation.monospaceFallback,
                  ),
                ),
              ),
            if (showRowAction)
              ShadBadge.outline(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                child: Text(
                  ActivityLogDetail._rowActionLabel(row),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: changeEntries.isEmpty
              ? _buildEmptyChangesBody(
                  context,
                  isInsert: isInsert,
                  isDelete: isDelete,
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 460;
                    final headerStyle = theme.textTheme.muted.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    );
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (wide) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            color: colors.muted.withValues(alpha: 0.35),
                            child: Row(
                              spacing: 12,
                              children: [
                                SizedBox(
                                  width: _FieldChangeRow._labelWidth,
                                  child: Text('字段', style: headerStyle),
                                ),
                                Expanded(
                                  child: Text('变更前', style: headerStyle),
                                ),
                                Expanded(
                                  child: Text('变更后', style: headerStyle),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            height: 1,
                            thickness: 1,
                            color: colors.border,
                          ),
                        ],
                        ..._interleaveDividers(
                          context,
                          changeEntries
                              .map(
                                (entry) => _FieldChangeRow(
                                  table: row.table,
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
    final theme = ShadTheme.of(context);
    final message = switch ((isInsert, isDelete)) {
      (true, _) => '已写入新记录（未记录字段级初始值）',
      (_, true) => '已删除该记录',
      _ => '差异暂不可用',
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Text(message, style: theme.textTheme.muted.copyWith(fontSize: 13)),
    );
  }

  String _formatKey(Map<String, Object?> key) => key.entries
      .map(
        (entry) =>
            '${entry.key}=${ActivityLogPresentation.formatKeyValue(entry.value)}',
      )
      .join(' · ');

  String _formatKeySummary(
    Map<String, Object?>? before,
    Map<String, Object?>? after,
    bool isKeyRenamed,
  ) {
    if (isKeyRenamed && before != null && after != null) {
      return '${_formatKey(before)} → ${_formatKey(after)}';
    }
    final key = after ?? before;
    return key == null ? '' : _formatKey(key);
  }

  List<Widget> _interleaveDividers(BuildContext context, List<Widget> items) {
    final dividerColor = ShadTheme.of(context).colorScheme.border
        .withValues(alpha: 0.6);
    final result = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      if (i > 0) {
        result.add(Divider(height: 1, thickness: 1, color: dividerColor));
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
    final colors = ShadTheme.of(context).colorScheme;
    final color = isEmpty
        ? colors.mutedForeground.withValues(alpha: 0.75)
        : isAfter
        ? colors.foreground
        : colors.mutedForeground;

    return Text(
      text,
      style: TextStyle(
        fontSize: 13,
        height: 1.45,
        fontWeight: isAfter && !isEmpty ? FontWeight.w500 : FontWeight.normal,
        fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
        color: color,
      ),
    );
  }
}
