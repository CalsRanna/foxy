import 'package:flutter/material.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Flag picker: shows the decimal value; clicking the input or the
/// trailing button opens the searchable edit dialog.
///
/// `ShadInput.readOnly` prevents hand-editing the value; all editing goes
/// through the dialog.
///
/// [controller] is initialized by the ViewModel
/// ([FlagFieldController.init]); after the dialog confirms, the formatted
/// text is written back. The VM reads it with
/// [FlagFieldController.collect] on save.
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
      return flag.label.toLowerCase().contains(q) ||
          flag.value.toString().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final flags = widget.flags;
    final visibleFlags = _visibleFlags;

    return ShadDialog(
      scrollable: false,
      constraints: DialogUtil.constraints(context),
      title: Text(widget.title),
      description: Text('当前值：$_currentValue  |  已选：$_selectedCount 项'),
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: [
        ShadButton.outline(
          onPressed: _selectedCount == flags.length ? _selectNone : _selectAll,
          child: Text(_selectedCount == flags.length ? '清空' : '全选'),
        ),
        const Spacer(),
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        ShadButton(
          onPressed: () => Navigator.of(context).pop(_currentValue),
          child: const Text('确定'),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchController,
            builder: (context, value, _) {
              return ShadInput(
                controller: _searchController,
                autofocus: true,
                placeholder: const Text('搜索标志名称或值'),
                leading: Icon(
                  LucideIcons.search,
                  size: 14,
                  color: colors.mutedForeground,
                ),
                trailing: value.text.isEmpty
                    ? null
                    : ShadButton.ghost(
                        height: 20,
                        width: 20,
                        padding: EdgeInsets.zero,
                        onPressed: _clearQuery,
                        child: Icon(
                          LucideIcons.x,
                          size: 12,
                          color: colors.mutedForeground,
                        ),
                      ),
                onChanged: _onQueryChanged,
              );
            },
          ),
          Flexible(
            child: SizedBox(
              height: DialogUtil.listHeight(flags.length),
              child: FoxyDataTable<FlagItem>(
                pinnedRowCount: 1,
                queryVersion: _queryVersion,
                rows: visibleFlags,
                emptyText: '无匹配标志',
                onRowTap: (flag) => _toggleFlag(flag.value),
                onRowDoubleTap: (flag) => Navigator.of(context).pop(flag.value),
                columns: [
                  FoxyTableColumn.selection(
                    cell: (_, flag) => ShadCheckbox(
                      value: (_currentValue & flag.value) != 0,
                      checkboxPadding: EdgeInsets.zero,
                      onChanged: (_) => _toggleFlag(flag.value),
                    ),
                  ),
                  FoxyTableColumn.fixed(
                    label: '标志值',
                    width: 120,
                    cell: (_, flag) => Text(
                      flag.value.toString(),
                      style: FoxyTheme.monoStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: '名称',
                    cell: (_, flag) => Text(
                      flag.label,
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

  void _clearQuery() {
    _searchController.clear();
    _onQueryChanged('');
  }

  void _onQueryChanged(String value) {
    setState(() {
      _query = value;
      _queryVersion++;
    });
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
  final _focusNode = FocusNode();
  bool _dialogOpen = false;

  int get _currentValue => widget.controller.collect();

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    // Look matches the editable input; the outer MouseRegion guarantees the
    // hand cursor (with readOnly, ShadInput's internal AbsorbPointer kills
    // mouseCursor).
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: ShadInput(
        controller: widget.controller.controller,
        focusNode: _focusNode,
        placeholder: Text(widget.placeholder ?? ''),
        readOnly: true,
        showCursor: false,
        enableInteractiveSelection: false,
        onPressed: _openDialog,
        trailing: ShadButton.ghost(
          height: 20,
          width: 20,
          padding: EdgeInsets.zero,
          onPressed: _openDialog,
          child: Icon(
            LucideIcons.settings2,
            size: 14,
            color: colors.mutedForeground,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _openDialog() async {
    if (_dialogOpen) return;
    _dialogOpen = true;
    final result = await DialogUtil.show<int>(
      context: context,
      builder: (context) {
        return _FlagPickerDialog(
          title: widget.title,
          flags: widget.flags,
          initialValue: _currentValue,
        );
      },
    );
    if (!mounted) return;
    _dialogOpen = false;
    if (result != null) {
      widget.controller.init(result);
    }
    _focusNode.requestFocus();
  }
}
