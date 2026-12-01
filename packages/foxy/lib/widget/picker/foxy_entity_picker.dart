import 'package:flutter/material.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Form field that queries the database by value to pick a record:
/// ShadInput + search button; clicking opens a paginated query dialog, and
/// double-clicking a row (or pressing confirm) backfills the selected id.
/// State is fully managed by the dialog's internal setState, no signals.
class FoxyEntityPicker<T> extends StatefulWidget {
  final IntFieldController controller;
  final FoxyEntityPickerDelegate<T> delegate;
  final String? placeholder;

  const FoxyEntityPicker({
    super.key,
    required this.controller,
    required this.delegate,
    this.placeholder,
  });

  @override
  State<FoxyEntityPicker<T>> createState() => _FoxyEntityPickerState<T>();
}

/// One column of the table. A null [width] means a flexible column
/// (sharing the remaining width with other flexible columns). Use [text]
/// for plain columns or [cell] for custom-styled ones (e.g. colored);
/// provide exactly one of the two.
class FoxyEntityPickerColumn<T> {
  final String header;
  final String Function(T)? text;
  final Widget Function(T)? cell;
  final double? width;
  const FoxyEntityPickerColumn({
    required this.header,
    this.text,
    this.cell,
    this.width,
  }) : assert(
         text != null || cell != null,
         'either text or cell must be provided',
       );
}

/// Query/render config provided per entity. Pure data + closures, holding
/// no mutable state, so one instance can be shared by multiple
/// [FoxyEntityPicker]s.
class FoxyEntityPickerDelegate<T> {
  final String title;
  final String errorLabel;
  final List<FoxyEntityPickerFilter> filters;
  final List<FoxyEntityPickerColumn<T>> columns;
  final int Function(T) idOf;
  final Future<List<T>> Function(int page, List<String> values) fetch;
  final Future<int> Function(List<String> values) count;
  final String? emptyText;

  const FoxyEntityPickerDelegate({
    required this.title,
    required this.errorLabel,
    required this.filters,
    required this.columns,
    required this.idOf,
    required this.fetch,
    required this.count,
    this.emptyText,
  });
}

/// A filter input (for the ID).
class FoxyEntityPickerFilter {
  final String placeholder;
  const FoxyEntityPickerFilter(this.placeholder);
}

class _EntityPickerDialog<T> extends StatefulWidget {
  final FoxyEntityPickerDelegate<T> delegate;
  final int initialValue;

  _EntityPickerDialog({required this.delegate, required this.initialValue})
    : assert(
        delegate.filters.length <= 3,
        'FoxyEntityPickerDelegate.filters supports at most 3 filters',
      );

  @override
  State<_EntityPickerDialog<T>> createState() => _EntityPickerDialogState<T>();
}

class _EntityPickerDialogState<T> extends State<_EntityPickerDialog<T>> {
  late final List<TextEditingController> _filterControllers;
  int _page = 1;
  int _queryVersion = 0;
  List<T> _items = [];
  int _total = 0;
  bool _loading = false;
  int? _selectedId;

  /// Whether the user actively clicked a row. Preselected values (an ID
  /// already in the input on open) are not highlighted, consistent with
  /// other tables; only user-clicked rows get the selected background.
  bool _userSelected = false;

  /// Request sequence: under concurrent searches only the latest result is
  /// accepted, so a slow request never overwrites a fast one.
  int _searchSeq = 0;

  List<String> get _filterValues =>
      _filterControllers.map((c) => c.text).toList();

  bool get _hasSelection =>
      !_loading &&
      _items.any((item) => widget.delegate.idOf(item) == _selectedId);

  @override
  Widget build(BuildContext context) {
    return ShadDialog(
      title: Text(widget.delegate.title),
      scrollable: false,
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: [
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('取消'),
        ),
        ShadButton(
          enabled: _hasSelection,
          onPressed: _confirm,
          child: Text('确定'),
        ),
      ],
      constraints: DialogUtil.constraints(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          _buildFilter(),
          Flexible(
            child: SizedBox(
              height: DialogContentHeight.large.height,
              child: _buildTable(),
            ),
          ),
          if (_total > 0)
            Align(
              alignment: Alignment.centerLeft,
              child: FoxyPagination(
                page: _page,
                pageSize: 50,
                total: _total,
                onChange: _paginate,
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _filterControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _filterControllers = widget.delegate.filters
        .map((_) => TextEditingController())
        .toList();
    if (widget.initialValue != 0 && _filterControllers.isNotEmpty) {
      _filterControllers.first.text = widget.initialValue.toString();
      _selectedId = widget.initialValue;
    }
    _search();
  }

  Widget _buildFilter() {
    return Row(
      spacing: 8,
      children: [
        for (int i = 0; i < _filterControllers.length; i++)
          Expanded(
            child: _buildFilterInput(
              _filterControllers[i],
              widget.delegate.filters[i].placeholder,
            ),
          ),
        ShadButton(
          onPressed: _doSearch,
          size: ShadButtonSize.sm,
          height: 38,
          child: Text('查询'),
        ),
        ShadButton.ghost(
          onPressed: _reset,
          size: ShadButtonSize.sm,
          height: 38,
          child: Text('重置'),
        ),
      ],
    );
  }

  Widget _buildFilterInput(
    TextEditingController controller,
    String placeholder,
  ) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final colors = ShadTheme.of(context).colorScheme;
        return ShadInput(
          controller: controller,
          placeholder: Text(placeholder),
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _doSearch(),
          trailing: value.text.isEmpty
              ? null
              : ShadButton.ghost(
                  height: 20,
                  width: 20,
                  padding: EdgeInsets.zero,
                  onPressed: controller.clear,
                  child: Icon(
                    LucideIcons.x,
                    size: 12,
                    color: colors.mutedForeground,
                  ),
                ),
        );
      },
    );
  }

  Widget _buildTable() {
    final columns = widget.delegate.columns;
    return FoxyDataTable<T>(
      loading: _loading,
      queryVersion: _queryVersion,
      pinnedRowCount: 1,
      rows: _items,
      emptyText: widget.delegate.emptyText ?? '暂无数据',
      keyOf: widget.delegate.idOf,
      selectedKey: _userSelected ? _selectedId : null,
      onRowTap: (item) {
        setState(() {
          _selectedId = widget.delegate.idOf(item);
          _userSelected = true;
        });
      },
      onRowDoubleTap: (item) {
        _selectedId = widget.delegate.idOf(item);
        _confirm();
      },
      columns: [
        for (int i = 0; i < columns.length; i++)
          if (columns[i].width != null)
            FoxyTableColumn<T>.fixed(
              label: columns[i].header,
              width: columns[i].width!,
              cell: (context, item) =>
                  _columnCell(columns[i], item, isIdColumn: i == 0),
            )
          else
            FoxyTableColumn<T>.flex(
              label: columns[i].header,
              cell: (context, item) =>
                  _columnCell(columns[i], item, isIdColumn: i == 0),
            ),
      ],
    );
  }

  Widget _columnCell(
    FoxyEntityPickerColumn<T> col,
    T item, {
    required bool isIdColumn,
  }) {
    if (col.cell != null) return col.cell!(item);
    return Text(
      col.text!(item),
      style: isIdColumn ? FoxyTheme.monoStyle : null,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  void _confirm() {
    if (_hasSelection) Navigator.of(context).pop(_selectedId);
  }

  void _doSearch() {
    _page = 1;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  void _paginate(int p) {
    _page = p;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  void _reset() {
    for (final c in _filterControllers) {
      c.clear();
    }
    _page = 1;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  Future<void> _search() async {
    final values = _filterValues;
    final seq = ++_searchSeq;
    setState(() => _loading = true);
    try {
      final (result, count) = await (
        widget.delegate.fetch(_page, values),
        widget.delegate.count(values),
      ).wait;
      if (!mounted || seq != _searchSeq) return;
      setState(() {
        _loading = false;
        _items = result;
        _total = count;
        if (!_hasSelection) {
          _selectedId = null;
          _userSelected = false;
        }
      });
    } catch (e) {
      LoggerUtil.instance.e('Failed to search entities of type $T: $e');
      if (!mounted || seq != _searchSeq) return;
      // The UI only shows user copy mapped by FoxyExceptions.message; raw
      // exception strings go to the log.
      setState(() {
        _loading = false;
        _selectedId = null;
        _userSelected = false;
      });
      DialogUtil.instance.error(
        '${widget.delegate.errorLabel}：${FoxyExceptions.message(e)}',
      );
    }
  }
}

class _FoxyEntityPickerState<T> extends State<FoxyEntityPicker<T>> {
  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return ShadInput(
      controller: widget.controller.controller,
      placeholder: Text(widget.placeholder ?? ''),
      trailing: ShadButton.ghost(
        height: 20,
        width: 20,
        padding: EdgeInsets.zero,
        onPressed: _openDialog,
        child: Icon(
          LucideIcons.search,
          size: 14,
          color: colors.mutedForeground,
        ),
      ),
    );
  }

  Future<void> _openDialog() async {
    // The input accepts free text; invalid text makes collect() throw
    // FormatException. Catch it and prompt the user instead of letting the
    // search button silently fail.
    final int currentId;
    try {
      currentId = widget.controller.collect();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('输入错误：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    final result = await DialogUtil.show<int>(
      context: context,
      builder: (context) => _EntityPickerDialog<T>(
        delegate: widget.delegate,
        initialValue: currentId,
      ),
    );
    if (result != null) {
      widget.controller.init(result);
    }
  }
}
