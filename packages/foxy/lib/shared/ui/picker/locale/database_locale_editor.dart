import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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
  final List<FoxyMessage> fieldLabels;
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
    required String Function() title,
    required int entry,
    required List<String> fields,
    required List<FoxyMessage> fieldLabels,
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(e)),
      );
      return null;
    }
    if (!context.mounted) return null;
    return DialogUtil.show<bool>(
      context: context,
      builder: DialogUtil.localizedPickerBuilder(
        context,
        (_) => DatabaseLocaleEditor(
          title: title(),
          entry: entry,
          fields: fields,
          fieldLabels: fieldLabels,
          initialRows: loadedRows,
          onSave: onSave,
        ),
      ),
    );
  }
}

final class _DatabaseLocaleEditingRow {
  final String? originalLocale;
  final List<TextEditingController> controllers;
  final FocusNode localeFocusNode;

  _DatabaseLocaleEditingRow({
    required this.originalLocale,
    required this.controllers,
    FocusNode? localeFocusNode,
  }) : localeFocusNode = localeFocusNode ?? FocusNode();

  void dispose() {
    localeFocusNode.dispose();
    for (final controller in controllers) {
      controller.dispose();
    }
  }
}

class _DatabaseLocaleEditorState extends State<DatabaseLocaleEditor> {
  static const _localeColumnWidth = 120.0;
  static const _actionColumnWidth = FoxyTheme.buttonSizeLg;

  final _scrollController = ScrollController();
  late List<_DatabaseLocaleEditingRow> _rows;
  late Set<String> _initialLocales;
  _DatabaseLocaleEditingRow? _pendingFocusRow;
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
          onPressed: _addRow,
          child: Text(context.t.common.add),
        ),
        const Spacer(),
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
    _pendingFocusRow = null;
    _scrollController.dispose();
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
    final row = _DatabaseLocaleEditingRow(
      originalLocale: null,
      controllers: widget.fields.map((_) => TextEditingController()).toList(),
    );
    _pendingFocusRow = row;
    setState(() {
      _rows.add(row);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_revealAndFocusRow(row));
    });
  }

  Widget _buildHeader(BuildContext context) {
    return FoxyDialog.tableHeader(
      context,
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          SizedBox(
            width: _localeColumnWidth,
            child: Text(context.t.resolve(widget.fieldLabels[0])),
          ),
          Expanded(
            child: Text(
              context.t.resolve(widget.fieldLabels[1]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: _actionColumnWidth),
        ],
      ),
    );
  }

  Widget _buildTable(FoxyThemeData theme) {
    final colors = theme.colors;
    if (_rows.isEmpty) {
      return SizedBox(
        height: DialogContentHeight.small,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingSm,
            children: [
              Icon(
                HugeIcons.strokeRoundedInbox,
                size: FoxyTheme.iconSizeMd,
                color: colors.mutedForeground.withValues(
                  alpha: FoxyTheme.alphaStrong,
                ),
              ),
              Text(
                context.t.shared.databaseLocaleEditor.buildTableChildren,
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeBody,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      controller: _scrollController,
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
      itemCount: _rows.length,
      itemBuilder: (context, index) {
        final row = _rows[index];
        return Padding(
          key: ObjectKey(row),
          padding: const EdgeInsets.symmetric(
            horizontal: FoxyTheme.spacingMd,
            vertical: FoxyTheme.spacingXs,
          ),
          child: Row(
            spacing: FoxyTheme.spacingSm,
            children: [
              SizedBox(
                width: _localeColumnWidth,
                child: ShadInput(
                  controller: row.controllers[0],
                  focusNode: row.localeFocusNode,
                  enabled: !_saving,
                  placeholder: Text(
                    context.t.shared.databaseLocaleEditor.likeZhcn,
                  ),
                ),
              ),
              Expanded(
                child: ShadInput(
                  controller: row.controllers[1],
                  enabled: !_saving,
                ),
              ),
              SizedBox(
                width: _actionColumnWidth,
                child: Center(
                  child: FoxyIconButton.ghost(
                    icon: HugeIcons.strokeRoundedDelete02,
                    size: FoxyIconButtonSize.md,
                    semanticLabel: context.t.common.delete,
                    enabled: !_saving,
                    foregroundColor: colors.mutedForeground,
                    hoverForegroundColor: colors.destructive,
                    onPressed: () => _removeRow(index),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _focusRowWhenReady(
    _DatabaseLocaleEditingRow row, {
    int remainingFrames = 2,
  }) {
    if (!mounted ||
        _saving ||
        !identical(_pendingFocusRow, row) ||
        !_rows.contains(row)) {
      return;
    }
    if (_scrollController.hasClients) {
      final maxExtent = _scrollController.position.maxScrollExtent;
      if (_scrollController.offset < maxExtent) {
        _scrollController.jumpTo(maxExtent);
        if (remainingFrames > 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _focusRowWhenReady(row, remainingFrames: remainingFrames - 1);
          });
          return;
        }
      }
    }
    if (row.localeFocusNode.context != null) {
      row.localeFocusNode.requestFocus();
      _pendingFocusRow = null;
      return;
    }
    if (remainingFrames > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusRowWhenReady(row, remainingFrames: remainingFrames - 1);
      });
      return;
    }
    _pendingFocusRow = null;
  }

  void _removeRow(int index) {
    final removed = _rows[index];
    if (identical(_pendingFocusRow, removed)) {
      _pendingFocusRow = null;
    }
    setState(() {
      removed.dispose();
      _rows.removeAt(index);
    });
  }

  Future<void> _revealAndFocusRow(_DatabaseLocaleEditingRow row) async {
    if (!mounted ||
        _saving ||
        !identical(_pendingFocusRow, row) ||
        !_rows.contains(row)) {
      return;
    }
    if (_scrollController.hasClients) {
      final maxExtent = _scrollController.position.maxScrollExtent;
      if (_scrollController.offset < maxExtent) {
        final disableAnimations =
            MediaQuery.maybeDisableAnimationsOf(context) ?? false;
        if (disableAnimations) {
          _scrollController.jumpTo(maxExtent);
        } else {
          await _scrollController.animateTo(
            maxExtent,
            duration: FoxyTheme.motionNormal,
            curve: FoxyTheme.motionCurve,
          );
        }
      }
    }
    _focusRowWhenReady(row);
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
        DialogUtil.instance.successMessage(FoxyTexts.msg.common.saveSuccess);
        Navigator.of(context).pop(true);
      }
    } catch (e, s) {
      LoggerUtil.instance.e(
        'Failed to save database translations '
        '(entry=${widget.entry}, fields=${widget.fields.join(', ')})',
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
