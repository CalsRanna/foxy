import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/model/locale/database_locale_changes.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Legacy name kept for compatibility.

/// Dynamic-row editor for regular database `*_locale` sub-tables.
///
/// Single-field two-column table: column 1 is the language, column 2 the
/// field's value. Locale rows can be added/deleted per actual data;
/// `fields` is fixed to `['locale', <field name>]`.
class DatabaseLocaleEditor extends StatefulWidget {
  final String title;
  final int entry;
  final List<String> fields;
  final List<String> fieldLabels;
  final List<DatabaseLocaleRow> initialRows;
  final Future<void> Function(DatabaseLocaleChanges changes) onSave;

  const DatabaseLocaleEditor({
    super.key,
    required this.title,
    required this.entry,
    required this.fields,
    required this.fieldLabels,
    required this.initialRows,
    required this.onSave,
  }) : assert(
         fields.length == fieldLabels.length,
         'fields and fieldLabels must have the same length',
       ),
       assert(
         fields.length == 2,
         'DatabaseLocaleEditor supports exactly two columns: language + single field',
       );

  @override
  State<DatabaseLocaleEditor> createState() => _DatabaseLocaleEditorState();

  /// Opens the multi-language edit dialog.
  ///
  /// [onLoad] returns existing rows with their original locale identity.
  /// [onSave] receives the explicit row changes; callers convert them into
  /// domain strongly-typed Keys and persist.
  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required int entry,
    required List<String> fields,
    required List<String> fieldLabels,
    required Future<List<DatabaseLocaleRow>> Function() onLoad,
    required Future<void> Function(DatabaseLocaleChanges changes) onSave,
  }) async {
    late final List<DatabaseLocaleRow> loadedRows;
    try {
      loadedRows = await onLoad();
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to load database translations (entry=$entry, fields=${fields.join(', ')})',
        error: e,
        stackTrace: s,
      );
      if (!context.mounted) return null;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(e)}');
      return null;
    }
    if (!context.mounted) return null;
    return DialogUtil.show<bool>(
      context: context,
      builder: (_) => DatabaseLocaleEditor(
        title: title,
        entry: entry,
        fields: fields,
        fieldLabels: fieldLabels,
        initialRows: loadedRows,
        onSave: onSave,
      ),
    );
  }
}

final class _DatabaseLocaleEditingRow {
  final String? originalLocale;
  final List<TextEditingController> controllers;

  _DatabaseLocaleEditingRow({
    required this.originalLocale,
    required this.controllers,
  });

  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
  }
}

class _DatabaseLocaleEditorState extends State<DatabaseLocaleEditor> {
  static const _localeColumnWidth = 120.0;
  static const _actionColumnWidth = 38.0;

  late List<_DatabaseLocaleEditingRow> _rows;
  late Set<String> _initialLocales;
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return ShadDialog(
      title: Text(widget.title),
      scrollable: false,
      constraints: DialogUtil.constraints(context),
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: [
        ShadButton.outline(onPressed: _addRow, child: const Text('添加')),
        const Spacer(),
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        ShadButton(
          enabled: !_saving,
          onPressed: _save,
          child: Text(_saving ? '保存中…' : '保存'),
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(theme),
            Flexible(child: _buildTable(theme)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var row in _rows) {
      row.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialLocales = widget.initialRows
        .map((row) => row.originalLocale)
        .whereType<String>()
        .toSet();
    _rows = widget.initialRows.map((row) {
      return _DatabaseLocaleEditingRow(
        originalLocale: row.originalLocale,
        controllers: widget.fields
            .map(
              (field) => TextEditingController(text: row.values[field] ?? ''),
            )
            .toList(),
      );
    }).toList();
  }

  void _addRow() {
    setState(() {
      _rows.add(
        _DatabaseLocaleEditingRow(
          originalLocale: null,
          controllers: widget.fields
              .map((_) => TextEditingController())
              .toList(),
        ),
      );
    });
  }

  Widget _buildHeader(ShadThemeData theme) {
    final colors = theme.colorScheme;
    final headerStyle = TextStyle(
      color: colors.mutedForeground,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.72),
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Row(
        spacing: 12,
        children: [
          SizedBox(
            width: _localeColumnWidth,
            child: Text(widget.fieldLabels[0], style: headerStyle),
          ),
          Expanded(
            child: Text(
              widget.fieldLabels[1],
              style: headerStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: _actionColumnWidth),
        ],
      ),
    );
  }

  Widget _buildTable(ShadThemeData theme) {
    final colors = theme.colorScheme;
    if (_rows.isEmpty) {
      return SizedBox(
        height: DialogContentHeight.small.height,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Icon(
                LucideIcons.inbox,
                size: 15,
                color: colors.mutedForeground.withValues(alpha: 0.75),
              ),
              Text(
                '暂无多语言数据，点击添加按钮新增',
                style: TextStyle(color: colors.mutedForeground, fontSize: 13),
              ),
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 4),
      itemCount: _rows.length,
      itemBuilder: (context, index) {
        final row = _rows[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            spacing: 12,
            children: [
              SizedBox(
                width: _localeColumnWidth,
                child: ShadInput(
                  controller: row.controllers[0],
                  placeholder: const Text('如 zhCN'),
                ),
              ),
              Expanded(child: ShadInput(controller: row.controllers[1])),
              SizedBox(
                width: _actionColumnWidth,
                height: _actionColumnWidth,
                child: ShadButton.ghost(
                  height: _actionColumnWidth,
                  width: _actionColumnWidth,
                  padding: EdgeInsets.zero,
                  foregroundColor: colors.mutedForeground,
                  hoverForegroundColor: colors.destructive,
                  onPressed: () => _removeRow(index),
                  child: const Icon(LucideIcons.trash, size: 15),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _removeRow(int index) {
    setState(() {
      _rows[index].dispose();
      _rows.removeAt(index);
    });
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final rows = _rows.map((row) {
        final map = <String, String>{};
        for (var i = 0; i < widget.fields.length; i++) {
          map[widget.fields[i]] = row.controllers[i].text;
        }
        return DatabaseLocaleRow(
          originalLocale: row.originalLocale,
          values: Map.unmodifiable(map),
        );
      }).toList();
      final retainedLocales = rows
          .map((row) => row.originalLocale)
          .whereType<String>()
          .toSet();
      final changes = DatabaseLocaleChanges(
        rows: List.unmodifiable(rows),
        deletedLocales: List.unmodifiable(
          _initialLocales.difference(retainedLocales),
        ),
      );
      await widget.onSave(changes);
      if (mounted) {
        DialogUtil.instance.success('保存成功');
        Navigator.of(context).pop(true);
      }
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to save database translations '
        '(entry=${widget.entry}, fields=${widget.fields.join(', ')})',
        error: e,
        stackTrace: s,
      );
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(e)}');
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
