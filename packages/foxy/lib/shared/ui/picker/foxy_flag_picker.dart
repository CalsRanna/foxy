import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Editable bit mask with a searchable flag dialog on the trailing button.
/// The dialog starts from the typed value and writes back only on confirmation.
class FoxyFlagPicker extends StatefulWidget {
  final TextBackedFieldController<int> controller;
  final List<FlagItem> flags;
  final String title;
  final String? placeholder;

  const FoxyFlagPicker({
    super.key,
    required this.controller,
    required this.flags,
    required this.title,
    this.placeholder,
  });

  @override
  State<FoxyFlagPicker> createState() => _FoxyFlagPickerState();
}

class _FlagPickerDialog extends StatefulWidget {
  final String title;
  final List<FlagItem> flags;
  final int initialValue;

  const _FlagPickerDialog({
    required this.title,
    required this.flags,
    required this.initialValue,
  });

  @override
  State<_FlagPickerDialog> createState() => _FlagPickerDialogState();
}

class _FlagPickerDialogState extends State<_FlagPickerDialog> {
  final _searchController = TextEditingController();
  late int _currentValue;
  String _query = '';
  int _queryVersion = 0;

  int get _selectedCount {
    return widget.flags
        .where((flag) => (_currentValue & flag.value) != 0)
        .length;
  }

  List<FlagItem> get _visibleFlags {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widget.flags;
    return widget.flags.where((flag) {
      return context.t.resolve(flag.label).toLowerCase().contains(q) ||
          flag.value.toString().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final flags = widget.flags;
    final visibleFlags = _visibleFlags;

    return FoxyDialog(
      scrollable: false,
      title: widget.title,
      actions: [
        FoxyButton.outline(
          onPressed: _selectedCount == flags.length ? _selectNone : _selectAll,
          child: Text(
            _selectedCount == flags.length
                ? context.t.shared.flagPicker.clear
                : context.t.common.selectAll,
          ),
        ),
        const Spacer(),
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.cancel),
        ),
        FoxyButton(
          onPressed: () => Navigator.of(context).pop(_currentValue),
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
                placeholder: context.t.shared.flagPicker.flagNameOrValue,
                onSubmitted: _doSearch,
              ),
            ],
            onSearch: _doSearch,
            onReset: _reset,
          ),
          Flexible(
            child: SizedBox(
              height: DialogUtil.listHeight(flags.length),
              child: FoxyDataTable<FlagItem>(
                queryVersion: _queryVersion,
                rows: visibleFlags,
                emptyText: context.t.shared.flagPicker.noMatchingFlags,
                onRowTap: (flag) => _toggleFlag(flag.value),
                columns: [
                  FoxyTableColumn.selection(
                    cell: (_, flag) => ShadCheckbox(
                      icon: FoxyTheme.checkboxIcon(context),
                      value: (_currentValue & flag.value) != 0,
                      checkboxPadding: EdgeInsets.zero,
                      onChanged: (_) => _toggleFlag(flag.value),
                    ),
                  ),
                  FoxyTableColumn.fixed(
                    label: context.t.shared.flagPicker.flagValue,
                    width: 120,
                    cell: (_, flag) => Text(
                      flag.value.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: context.t.common.fields.name,
                    cell: (_, flag) => Text(
                      context.t.resolve(flag.label),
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
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  void _doSearch() {
    setState(() {
      _query = _searchController.text;
      _queryVersion++;
    });
  }

  void _reset() {
    _searchController.clear();
    _doSearch();
  }

  void _selectAll() {
    setState(() {
      for (final flag in widget.flags) {
        _currentValue |= flag.value;
      }
    });
  }

  void _selectNone() {
    setState(() {
      _currentValue = 0;
    });
  }

  void _toggleFlag(int flag) {
    setState(() {
      if ((_currentValue & flag) != 0) {
        _currentValue &= ~flag;
      } else {
        _currentValue |= flag;
      }
    });
  }
}

class _FoxyFlagPickerState extends State<FoxyFlagPicker> {
  bool _dialogOpen = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return ShadInput(
      controller: widget.controller.controller,
      placeholder: Text(widget.placeholder ?? ''),
      trailing: FoxyIconButton.ghost(
        icon: HugeIcons.strokeRoundedSlidersHorizontal,
        size: FoxyIconButtonSize.xs,
        semanticLabel: context.t.shared.flagPicker.editFlags,
        foregroundColor: colors.mutedForeground,
        onPressed: _openDialog,
      ),
    );
  }

  Future<void> _openDialog() async {
    if (_dialogOpen) return;
    final int currentValue;
    try {
      currentValue = widget.controller.collect();
    } on FormatException catch (error) {
      DialogUtil.instance.errorMessage(FoxyExceptions.describe(error));
      return;
    }
    _dialogOpen = true;
    try {
      final result = await DialogUtil.show<int>(
        context: context,
        builder: DialogUtil.formPickerBuilder(
          context,
          (formTitle) => _FlagPickerDialog(
            title: formTitle ?? widget.title,
            flags: widget.flags,
            initialValue: currentValue,
          ),
        ),
      );
      if (mounted && result != null) {
        widget.controller.init(result);
      }
    } finally {
      _dialogOpen = false;
    }
  }
}
