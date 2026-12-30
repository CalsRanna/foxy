import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Selects one predefined value in a searchable dialog.
/// Only confirmation writes the dialog's selection back to [controller].
class FoxyEnumPicker<T> extends StatefulWidget {
  final EnumFieldController<T> controller;
  final Map<T, FoxyMessage> options;
  final String title;
  final String? placeholder;
  final bool nullable;

  const FoxyEnumPicker({
    super.key,
    required this.controller,
    required this.options,
    required this.title,
    this.placeholder,
    this.nullable = false,
  });

  @override
  State<FoxyEnumPicker<T>> createState() => _FoxyEnumPickerState<T>();
}

class _EnumPickerDialog<T> extends StatefulWidget {
  final String title;
  final Map<T, FoxyMessage> options;
  final T? initialValue;
  final bool nullable;

  const _EnumPickerDialog({
    required this.title,
    required this.options,
    required this.initialValue,
    required this.nullable,
  });

  @override
  State<_EnumPickerDialog<T>> createState() => _EnumPickerDialogState<T>();
}

class _EnumPickerDialogState<T> extends State<_EnumPickerDialog<T>> {
  final _searchController = TextEditingController();
  final _selectionController = ShadRadioController<T>();
  String _query = '';
  late List<MapEntry<T, FoxyMessage>> _rows;

  int _queryVersion = 0;
  bool get _hasSelection => _rows.any((row) => row.key == _selectedValue);

  Iterable<MapEntry<T, FoxyMessage>> get _matches {
    if (_query.isEmpty) return widget.options.entries;
    final texts = context.t;
    return widget.options.entries.where(
      (entry) =>
          entry.key.toString().toLowerCase().contains(_query) ||
          texts.resolve(entry.value).toLowerCase().contains(_query),
    );
  }

  T? get _selectedValue => _selectionController.value;

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      title: widget.title,
      scrollable: false,
      actions: [
        if (widget.nullable) ...[
          FoxyButton.outline(
            enabled: widget.initialValue != null || _selectedValue != null,
            onPressed: _clear,
            child: Text(context.t.shared.enumPicker.clear),
          ),
          const Spacer(),
        ],
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.cancel),
        ),
        FoxyButton(
          enabled: _hasSelection,
          onPressed: _confirm,
          child: Text(context.t.common.confirm),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingSm,
        children: [
          FoxyDialog.filterBar(
            fields: [
              FoxyDialog.filterInput(
                controller: _searchController,
                autofocus: true,
                placeholder: context.t.shared.enumPicker.nameOrValue,
                onSubmitted: _doSearch,
              ),
            ],
            onSearch: _doSearch,
            onReset: _reset,
          ),
          Flexible(
            child: SizedBox(
              height: DialogUtil.listHeight(widget.options.length),
              child: FoxyDataTable<MapEntry<T, FoxyMessage>>(
                rows: _rows,
                queryVersion: _queryVersion,
                emptyText: context.t.shared.enumPicker.noMatchingOptions,
                keyOf: (row) => row.key,
                selectedKey: _selectedValue,
                onRowTap: (row) => _selectionController.value = row.key,
                onRowDoubleTap: (row) =>
                    Navigator.of(context)
                        .pop(_EnumPickerResult<T>.value(row.key)),
                columns: [
                  FoxyTableColumn.selection(
                    cell: (_, row) => ShadRadioGroup<T>(
                      controller: _selectionController,
                      items: [
                        ShadRadio<T>(
                          value: row.key,
                          radioPadding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ),
                  FoxyTableColumn.fixed(
                    label: context.t.shared.enumPicker.value,
                    width: 120,
                    cell: (_, row) => Text(
                      row.key.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: context.t.common.fields.name,
                    cell: (_, row) => Text(
                      context.t.resolve(row.value),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _rows = _matches.toList();
  }

  @override
  void didUpdateWidget(_EnumPickerDialog<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options) _rows = _matches.toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _selectionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.options.containsKey(widget.initialValue)) {
      _selectionController.value = widget.initialValue;
    }
    _selectionController.addListener(_onSelectionChanged);
  }

  void _clear() {
    Navigator.of(context).pop(_EnumPickerResult<T>.cleared());
  }

  void _confirm() {
    if (_hasSelection) {
      Navigator.of(context)
          .pop(_EnumPickerResult<T>.value(_selectedValue as T));
    }
  }

  void _doSearch() => _search(_searchController.text);

  void _onSelectionChanged() => setState(() {});

  void _reset() {
    _searchController.clear();
    _search('');
  }

  void _search(String query) {
    setState(() {
      _query = query.trim().toLowerCase();
      _rows = _matches.toList();
      _queryVersion++;
    });
  }
}

class _EnumPickerResult<T> {
  final T? value;
  final bool cleared;

  const _EnumPickerResult.cleared() : value = null, cleared = true;

  const _EnumPickerResult.value(T this.value) : cleared = false;
}

class _FoxyEnumPickerState<T> extends State<FoxyEnumPicker<T>> {
  final _textController = TextEditingController();
  FoxyTexts? _texts;
  late final _focusNode = FocusNode(onKeyEvent: _handleKeyEvent);
  bool _dialogOpen = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: ShadInput(
        controller: _textController,
        focusNode: _focusNode,
        placeholder: Text(widget.placeholder ?? ''),
        readOnly: true,
        showCursor: false,
        enableInteractiveSelection: false,
        onPressed: _openDialog,
        trailing: FoxyIconButton.ghost(
          icon: HugeIcons.strokeRoundedUnfoldMore,
          size: FoxyIconButtonSize.xs,
          semanticLabel: context.t.common.select,
          foregroundColor: colors.mutedForeground,
          onPressed: _openDialog,
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _texts = context.t;
    _syncText();
  }

  @override
  void didUpdateWidget(FoxyEnumPicker<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_syncText);
      widget.controller.addListener(_syncText);
    }
    _syncText();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncText);
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_syncText);
    _syncText();
  }

  KeyEventResult _handleKeyEvent(FocusNode _, KeyEvent event) {
    if (event is KeyDownEvent &&
        (event.logicalKey == LogicalKeyboardKey.enter ||
            event.logicalKey == LogicalKeyboardKey.numpadEnter ||
            event.logicalKey == LogicalKeyboardKey.space)) {
      _openDialog();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Future<void> _openDialog() async {
    if (_dialogOpen) return;
    _dialogOpen = true;
    try {
      final result = await DialogUtil.show<_EnumPickerResult<T>>(
        context: context,
        builder: DialogUtil.formPickerBuilder(
          context,
          (formTitle) => _EnumPickerDialog<T>(
            title: formTitle ?? widget.title,
            options: widget.options,
            initialValue: widget.controller.controller.value,
            nullable: widget.nullable,
          ),
        ),
      );
      if (!mounted) return;
      if (result != null) {
        if (result.cleared) {
          widget.controller.controller.value = null;
        } else {
          widget.controller.init(result.value as T);
        }
      }
      _focusNode.requestFocus();
    } finally {
      _dialogOpen = false;
    }
  }

  void _syncText() {
    final texts = _texts;
    if (texts == null) return;
    final value = widget.controller.controller.value;
    _textController.text = value == null
        ? ''
        : widget.options[value] == null
        ? value.toString()
        : texts.resolve(widget.options[value]!);
  }
}
