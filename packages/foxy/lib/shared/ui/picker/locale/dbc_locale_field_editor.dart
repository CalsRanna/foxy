import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
    required String Function() title,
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(e)),
      );
      return null;
    }
    if (!context.mounted) return null;
    return DialogUtil.show<List<DbcLocaleFieldValue>>(
      context: context,
      builder: DialogUtil.localizedPickerBuilder(
        context,
        (_) => DbcLocaleFieldEditor(
          title: title(),
          entry: entry,
          field: field,
          initialValues: values,
          onSave: onSave,
        ),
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
    final theme = FoxyTheme.of(context);
    return FoxyDialog(
      title: widget.title,
      scrollable: false,
      dismissible: !_saving,
      actions: [
        FoxyButton.outline(
          enabled: !_saving,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.cancel),
        ),
        FoxyButton(
          enabled: !_saving,
          onPressed: _save,
          child: Text(
            _saving ? context.t.common.saving : context.t.common.save,
          ),
        ),
      ],
      child: FoxyDialog.panel(
        context,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context),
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

  Widget _buildHeader(BuildContext context) {
    return FoxyDialog.tableHeader(
      context,
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          SizedBox(
            width: _localeColumnWidth,
            child: Text(context.t.shared.dbcLocaleFieldEditor.locale),
          ),
          Expanded(
            child: Text(
              context.t.metadata(widget.field.label),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTable(FoxyThemeData theme) {
    final colors = theme.colors;
    final codeStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeBody,
      fontWeight: FoxyTheme.fontWeightMedium,
      color: colors.foreground,
    );
    final labelStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeSmall,
      color: colors.mutedForeground,
    );
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
      itemCount: DbcLocale.values.length,
      itemBuilder: (context, index) {
        final locale = DbcLocale.values[index];
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FoxyTheme.spacingMd,
            vertical: FoxyTheme.spacingXs,
          ),
          child: Row(
            spacing: FoxyTheme.spacingSm,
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
                      context.t.metadata(locale.label),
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
                  enabled: !_saving,
                  placeholder: Text(context.t.metadata(locale.label)),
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
        DialogUtil.instance.successMessage(FoxyTexts.msg.common.saveSuccess);
        Navigator.of(context).pop(values);
      }
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to save DBC translations for '
        '${widget.field.tableName}.${widget.field.columnPrefix} (entry=${widget.entry})',
        error: e,
        stackTrace: s,
      );
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.saveFailed(FoxyExceptions.describe(e)),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
