import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// DBC single-field locale editor: fixed 16 rows of "language code +
/// current field".
///
/// No add/remove of languages, no editing of language codes, but field
/// values may be cleared.
class DbcLocaleFieldEditor extends StatefulWidget {
  final String title;
  final int entry;
  final DbcLocaleFieldDefinition field;
  final List<DbcLocaleFieldValue> initialValues;
  final Future<void> Function(List<DbcLocaleFieldValue> values) onSave;

  const DbcLocaleFieldEditor({
    super.key,
    required this.title,
    required this.entry,
    required this.field,
    required this.initialValues,
    required this.onSave,
  });

  @override
  State<DbcLocaleFieldEditor> createState() => _DbcLocaleFieldEditorState();

  /// Opens the DBC locale-field edit dialog.
  ///
  /// Returns the edited 16 rows on successful save; null on cancel or
  /// load failure.
  static Future<List<DbcLocaleFieldValue>?> show(
    BuildContext context, {
    required String title,
    required int entry,
    required DbcLocaleFieldDefinition field,
    required Future<List<DbcLocaleFieldValue>> Function() onLoad,
    required Future<void> Function(List<DbcLocaleFieldValue> values) onSave,
  }) async {
    late final List<DbcLocaleFieldValue> values;
    try {
      values = await onLoad();
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to load DBC translations for ${field.tableName}.${field.columnPrefix} (entry=$entry)',
        error: e,
        stackTrace: s,
      );
      if (!context.mounted) return null;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(e)}');
      return null;
    }
    if (!context.mounted) return null;
    return DialogUtil.show<List<DbcLocaleFieldValue>>(
      context: context,
      builder: (_) => DbcLocaleFieldEditor(
        title: title,
        entry: entry,
        field: field,
        initialValues: values,
        onSave: onSave,
      ),
    );
  }
}

class _DbcLocaleFieldEditorState extends State<DbcLocaleFieldEditor> {
  static const _localeColumnWidth = 148.0;

  late final List<TextEditingController> _controllers;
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
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    assert(
      widget.initialValues.length == DbcLocale.values.length,
      'DBC locale editor must have exactly 16 rows',
    );
    _controllers = [
      for (final item in widget.initialValues)
        TextEditingController(text: item.value),
    ];
  }

  Widget _buildHeader(ShadThemeData theme) {
    final colors = theme.colorScheme;
    final headerStyle = TextStyle(
      color: colors.mutedForeground,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.72),
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Row(
        spacing: 12,
        children: [
          SizedBox(
            width: _localeColumnWidth,
            child: Text('语言编号', style: headerStyle),
          ),
          Expanded(
            child: Text(
              widget.field.label,
              style: headerStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTable(ShadThemeData theme) {
    final colors = theme.colorScheme;
    final codeStyle = FoxyTheme.monoStyle.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: colors.foreground,
    );
    final labelStyle = TextStyle(fontSize: 11, color: colors.mutedForeground);
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 4),
      itemCount: DbcLocale.values.length,
      itemBuilder: (context, index) {
        final locale = DbcLocale.values[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2.5),
          child: Row(
            spacing: 12,
            children: [
              SizedBox(
                width: _localeColumnWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      locale.code,
                      style: codeStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      locale.label,
                      style: labelStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ShadInput(
                  controller: _controllers[index],
                  placeholder: Text(locale.label),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final values = [
        for (var i = 0; i < DbcLocale.values.length; i++)
          DbcLocaleFieldValue(
            locale: DbcLocale.values[i],
            value: _controllers[i].text,
          ),
      ];
      await widget.onSave(values);
      if (mounted) {
        DialogUtil.instance.success('保存成功');
        Navigator.of(context).pop(values);
      }
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to save DBC translations for '
        '${widget.field.tableName}.${widget.field.columnPrefix} (entry=${widget.entry})',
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
