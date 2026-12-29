import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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

  /// Disable when the first filter searches a different key than [idOf].
  final bool prefillId;
  final List<FoxyEntityPickerFilter> filters;
  final List<FoxyEntityPickerColumn<T>> columns;
  final int Function(T) idOf;
  final Future<List<T>> Function(int page, FoxyEntityPickerValues values) fetch;
  final Future<int> Function(FoxyEntityPickerValues values) count;
  final String? emptyText;

  const FoxyEntityPickerDelegate({
    required this.title,
    required this.errorLabel,
    required this.filters,
    required this.columns,
    required this.idOf,
    required this.fetch,
    required this.count,
    this.prefillId = true,
    this.emptyText,
  }) : assert(
         filters.length >= 1 && filters.length <= 2,
         'FoxyEntityPickerDelegate.filters accepts 1 or 2 filters',
       );
}

/// A filter input in the picker dialog.
///
/// The default constructor is a text filter. [FoxyEntityPickerFilter.integer]
/// declares an integer filter: [FoxyEntityPickerValues.integer] parses its
/// text and falls back to [fallback] for empty or unparsable input.
class FoxyEntityPickerFilter {
  final String placeholder;
  final bool _isInteger;
  final int fallback;

  const FoxyEntityPickerFilter(this.placeholder)
    : _isInteger = false,
      fallback = 0;

  const FoxyEntityPickerFilter.integer(this.placeholder, {this.fallback = 0})
    : _isInteger = true;
}

/// Filter values submitted to [FoxyEntityPickerDelegate.fetch] and
/// [FoxyEntityPickerDelegate.count].
///
/// Parsing lives here so delegates never repeat `int.tryParse(...) ?? default`:
/// [integer] falls back to the descriptor's declared fallback for empty,
/// whitespace-only or unparsable text.
class FoxyEntityPickerValues {
  final List<FoxyEntityPickerFilter> _filters;
  final List<String> _raw;

  const FoxyEntityPickerValues(this._filters, this._raw);

  /// Parsed integer at [index], or the filter's fallback when the text is
  /// empty, whitespace-only or unparsable.
  int integer(int index) {
    assert(
      _filters[index]._isInteger,
      'filter $index is not declared as FoxyEntityPickerFilter.integer',
    );
    return int.tryParse(_raw[index].trim()) ?? _filters[index].fallback;
  }

  /// Raw text at [index]; the repository treats an empty value as unset.
  String text(int index) => _raw[index];
}

class _EntityPickerDialog<T> extends StatefulWidget {
  final String? formTitle;
  final FoxyEntityPickerDelegate<T> delegate;
  final int initialValue;

  _EntityPickerDialog({
    required this.formTitle,
    required this.delegate,
    required this.initialValue,
  }) : assert(
         delegate.filters.isNotEmpty && delegate.filters.length <= 2,
         'FoxyEntityPickerDelegate.filters accepts 1 or 2 filters',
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

  FoxyEntityPickerValues get _filterValues => FoxyEntityPickerValues(
    widget.delegate.filters,
    _filterControllers.map((c) => c.text).toList(),
  );

  bool get _hasSelection =>
      !_loading &&
      _items.any((item) => widget.delegate.idOf(item) == _selectedId);

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      title: widget.formTitle ?? context.t.metadata(widget.delegate.title),
      scrollable: false,
      actions: [
        if (_total > 0) ...[
          FoxyPagination(
            page: _page,
            pageSize: 50,
            total: _total,
            compact: true,
            onChange: _paginate,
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
          _buildFilter(),
          Flexible(
            child: SizedBox(
              height: DialogContentHeight.large,
              child: _buildTable(),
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
    return FoxyDialog.filterBar(
      fields: _filterControllers.indexed
          .map(
            (entry) => FoxyDialog.filterInput(
              controller: entry.$2,
              autofocus: entry.$1 == 0,
              placeholder: context.t.metadata(
                widget.delegate.filters[entry.$1].placeholder,
              ),
              onSubmitted: _doSearch,
            ),
          )
          .toList(),
      onSearch: _doSearch,
      onReset: _reset,
    );
  }

  Widget _buildTable() {
    final columns = widget.delegate.columns;
    return FoxyDataTable<T>(
      loading: _loading,
      queryVersion: _queryVersion,
      rows: _items,
      emptyText: widget.delegate.emptyText == null
          ? context.t.common.noData
          : context.t.metadata(widget.delegate.emptyText!),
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
              label: context.t.metadata(columns[i].header),
              width: columns[i].width!,
              cell: (context, item) => _columnCell(columns[i], item),
            )
          else
            FoxyTableColumn<T>.flex(
              label: context.t.metadata(columns[i].header),
              cell: (context, item) => _columnCell(columns[i], item),
            ),
      ],
    );
  }

  Widget _columnCell(FoxyEntityPickerColumn<T> col, T item) {
    if (col.cell != null) return col.cell!(item);
    return Text(col.text!(item), maxLines: 1, overflow: TextOverflow.ellipsis);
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
      // The UI only shows user copy mapped by FoxyExceptions.describe; raw
      // exception strings go to the log.
      setState(() {
        _loading = false;
        _selectedId = null;
        _userSelected = false;
      });
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shared.entityPicker.searchError(
          label: FoxyTexts.metadataMessage(widget.delegate.errorLabel),
          reason: FoxyExceptions.describe(e),
        ),
      );
    }
  }
}

class _FoxyEntityPickerState<T> extends State<FoxyEntityPicker<T>> {
  var _dialogOpen = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return ShadInput(
      controller: widget.controller.controller,
      placeholder: Text(widget.placeholder ?? ''),
      trailing: FoxyIconButton.ghost(
        icon: HugeIcons.strokeRoundedSearch01,
        size: FoxyIconButtonSize.xs,
        semanticLabel: context.t.shared.entityPicker.searchAndSelect,
        foregroundColor: colors.mutedForeground,
        onPressed: _openDialog,
      ),
    );
  }

  Future<void> _openDialog() async {
    if (_dialogOpen) return;
    // The input accepts free text; invalid text makes collect() throw
    // FormatException. Catch it and prompt the user instead of letting the
    // search button silently fail.
    final int currentId;
    try {
      currentId = widget.controller.collect();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shared.entityPicker.invalidInput(
          FoxyExceptions.describe(error),
        ),
      );
      return;
    }
    if (!mounted) return;
    _dialogOpen = true;
    try {
      final result = await DialogUtil.show<int>(
        context: context,
        builder: DialogUtil.formPickerBuilder(
          context,
          (formTitle) => _EntityPickerDialog<T>(
            formTitle: formTitle,
            delegate: widget.delegate,
            initialValue: widget.delegate.prefillId ? currentId : 0,
          ),
        ),
      );
      if (!mounted) return;
      if (result != null) {
        widget.controller.init(result);
      }
    } finally {
      _dialogOpen = false;
    }
  }
}
