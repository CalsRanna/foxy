import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Selects one predefined value in a searchable dialog.
/// Only confirmation writes the dialog's selection back to [controller].
class FoxyEnumPicker<T> extends StatefulWidget {
  final EnumFieldController<T> controller;
  final Map<T, String> options;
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
  final Map<T, String> options;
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
  late List<MapEntry<T, String>> _rows;
  int _queryVersion = 0;

  bool get _hasSelection => _rows.any((row) => row.key == _selectedValue);

  T? get _selectedValue => _selectionController.value;

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      title: widget.title,
      scrollable: false,
      actions: [
        if (widget.nullable) ...[
          ShadButton.outline(
            enabled: widget.initialValue != null || _selectedValue != null,
            onPressed: _clear,
            child: const Text('清空'),
          ),
          const Spacer(),
        ],
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        ShadButton(
          enabled: _hasSelection,
          onPressed: _confirm,
          child: const Text('确定'),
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
                placeholder: '名称或值',
                onSubmitted: _doSearch,
              ),
            ],
            onSearch: _doSearch,
            onReset: _reset,
          ),
          Flexible(
            child: SizedBox(
              height: DialogUtil.listHeight(widget.options.length),
              child: FoxyDataTable<MapEntry<T, String>>(
                rows: _rows,
                pinnedRowCount: 1,
                queryVersion: _queryVersion,
                emptyText: '无匹配选项',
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
                    label: '值',
                    width: 120,
                    cell: (_, row) => Text(
                      row.key.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: '名称',
                    cell: (_, row) => Text(
                      row.value,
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
  void dispose() {
    _searchController.dispose();
    _selectionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _rows = widget.options.entries.toList();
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
    final q = query.trim().toLowerCase();
    setState(() {
      _rows = widget.options.entries
          .where(
            (entry) =>
                entry.key.toString().toLowerCase().contains(q) ||
                entry.value.toLowerCase().contains(q),
          )
          .toList();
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
  final _focusNode = FocusNode();
  bool _dialogOpen = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final openButton = FoxyIconButton.ghost(
      icon: LucideIcons.chevronsUpDown,
      size: FoxyIconButtonSize.xs,
      semanticLabel: '选择',
      foregroundColor: colors.mutedForeground,
      onPressed: _openDialog,
    );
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
        trailing: widget.nullable
            ? ValueListenableBuilder<T?>(
                valueListenable: widget.controller.controller,
                builder: (_, value, _) => Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxyTheme.spacingXs,
                  children: [
                    if (value != null)
                      FoxyIconButton.ghost(
                        icon: LucideIcons.x,
                        size: FoxyIconButtonSize.xs,
                        semanticLabel: '清空',
                        foregroundColor: colors.mutedForeground,
                        onPressed: _clearValue,
                      ),
                    openButton,
                  ],
                ),
              )
            : openButton,
      ),
    );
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

  void _clearValue() {
    widget.controller.controller.value = null;
    _focusNode.requestFocus();
  }

  Future<void> _openDialog() async {
    if (_dialogOpen) return;
    _dialogOpen = true;
    final formTitle = DialogUtil.formPickerTitle(context);
    final result = await DialogUtil.show<_EnumPickerResult<T>>(
      context: context,
      builder: (context) => _EnumPickerDialog<T>(
        title: formTitle ?? widget.title,
        options: widget.options,
        initialValue: widget.controller.controller.value,
        nullable: widget.nullable,
      ),
    );
    if (!mounted) return;
    _dialogOpen = false;
    if (result != null) {
      if (result.cleared) {
        widget.controller.controller.value = null;
      } else {
        widget.controller.init(result.value as T);
      }
    }
    _focusNode.requestFocus();
  }

  void _syncText() {
    final value = widget.controller.controller.value;
    _textController.text = value == null
        ? ''
        : widget.options[value] ?? value.toString();
  }
}
