import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Signed-route picker: single input + search button; the dialog routes by
/// the sign of the input value to the matching data source.
///
/// Encoding convention: positive → [positiveSource] (e.g. creatures),
/// negative → [negativeSource] (e.g. game objects). The dialog opens on the
/// source matching the initial sign (defaulting to [positiveSource] for 0) and
/// lets the user switch between the two sources inside the dialog. The input
/// shows the encoded value itself (sign included).
class FoxySignedEntityPicker extends StatefulWidget {
  final IntFieldController controller;
  final SignedEntitySource positiveSource;
  final SignedEntitySource negativeSource;
  final String? placeholder;

  const FoxySignedEntityPicker({
    super.key,
    required this.controller,
    required this.positiveSource,
    required this.negativeSource,
    this.placeholder,
  });

  @override
  State<FoxySignedEntityPicker> createState() => _FoxySignedEntityPickerState();
}

class _FoxySignedEntityPickerState extends State<FoxySignedEntityPicker> {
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
        semanticLabel: context.t.shared.signedEntityPicker.searchAndSelect,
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
    final int currentValue;
    try {
      currentValue = widget.controller.collect();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shared.signedEntityPicker.invalidInput(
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
          (formTitle) => _SignedEntityDialog(
            formTitle: formTitle,
            positiveSource: widget.positiveSource,
            negativeSource: widget.negativeSource,
            initialValue: currentValue,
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

class _SignedEntityDialog extends StatefulWidget {
  final String? formTitle;
  final SignedEntitySource positiveSource;
  final SignedEntitySource negativeSource;
  final int initialValue;

  const _SignedEntityDialog({
    required this.formTitle,
    required this.positiveSource,
    required this.negativeSource,
    required this.initialValue,
  });

  @override
  State<_SignedEntityDialog> createState() => _SignedEntityDialogState();
}

class _SignedEntityDialogState extends State<_SignedEntityDialog> {
  late final TextEditingController _idController;
  late final TextEditingController _nameController;

  /// Current data source and its encoding direction; positive sources
  /// encode positive, negative sources negative.
  late SignedEntitySource _source;
  late bool _isPositive;
  int _page = 1;
  int _queryVersion = 0;
  List<SignedEntityBrief> _items = [];
  int _total = 0;
  bool _loading = false;
  int? _selectedId;

  /// Whether the user actively clicked a row. Preselected values (an ID
  /// already in the input on open) are not highlighted, consistent with
  /// FoxyEntityPicker and other tables; only user-clicked rows get the
  /// selected background.
  bool _userSelected = false;

  /// Request sequence: under concurrent searches only the latest result is
  /// accepted, so a slow request never overwrites a fast one.
  int _searchSeq = 0;

  bool get _hasSelection =>
      !_loading && _items.any((item) => item.id == _selectedId);

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      title: widget.formTitle ?? context.t.metadata(_source.title),
      titleTrailing: _buildSourceSwitcher(context),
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
    _idController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _idController = TextEditingController();
    _nameController = TextEditingController();
    _isPositive = widget.initialValue >= 0;
    _source = _isPositive ? widget.positiveSource : widget.negativeSource;
    if (widget.initialValue != 0) {
      _idController.text = widget.initialValue.abs().toString();
      _selectedId = widget.initialValue.abs();
    }
    _search();
  }

  Widget _buildFilter() {
    return FoxyDialog.filterBar(
      fields: [
        FoxyDialog.filterInput(
          controller: _idController,
          autofocus: true,
          placeholder: context.t.common.fields.entry,
          onSubmitted: _doSearch,
        ),
        FoxyDialog.filterInput(
          controller: _nameController,
          placeholder: context.t.common.fields.name,
          onSubmitted: _doSearch,
        ),
      ],
      onSearch: _doSearch,
      onReset: _reset,
    );
  }

  Widget _buildSourceSwitcher(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: FoxyTheme.spacingXs,
      spacing: FoxyTheme.spacingSm,
      children: [
        FoxySegmentedControl<bool>(
          value: _isPositive,
          onChanged: _switchSource,
          options: [
            FoxySegmentedOption(
              value: true,
              label: context.t.metadata(widget.positiveSource.title),
            ),
            FoxySegmentedOption(
              value: false,
              label: context.t.metadata(widget.negativeSource.title),
            ),
          ],
        ),
        FoxyDialog.hint(
          context,
          _isPositive
              ? context
                    .t
                    .shared
                    .signedEntityPicker
                    .writePositiveValueAfterSelection
              : context
                    .t
                    .shared
                    .signedEntityPicker
                    .writeNegativeValuesAfterSelection,
        ),
      ],
    );
  }

  Widget _buildTable() {
    return FoxyDataTable<SignedEntityBrief>(
      loading: _loading,
      queryVersion: _queryVersion,
      rows: _items,
      keyOf: (row) => row.id,
      selectedKey: _userSelected ? _selectedId : null,
      onRowTap: (row) {
        setState(() {
          _selectedId = row.id;
          _userSelected = true;
        });
      },
      onRowDoubleTap: (row) {
        _selectedId = row.id;
        _confirm();
      },
      columns: [
        FoxyTableColumn.fixed(
          label: context.t.common.fields.entry,
          width: 120,
          cell: (_, row) => Text(
            row.id.toString(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FoxyTableColumn.flex(
          label: context.t.common.fields.name,
          cell: (_, row) => Text(
            row.displayName(context.t),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  /// Encoded value on confirm: positive sources backfill a positive ID,
  /// negative sources a negative ID.
  void _confirm() {
    if (!_hasSelection) return;
    final id = _selectedId!;
    Navigator.of(context).pop(_isPositive ? id : -id);
  }

  void _doSearch() {
    _page = 1;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  void _paginate(int page) {
    _page = page;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  void _reset() {
    _idController.clear();
    _nameController.clear();
    _page = 1;
    _queryVersion++;
    _selectedId = null;
    _userSelected = false;
    _search();
  }

  Future<void> _search() async {
    final source = _source;
    final isPositive = _isPositive;
    final id = int.tryParse(_idController.text.trim()) ?? 0;
    final name = _nameController.text;
    final seq = ++_searchSeq;
    setState(() => _loading = true);
    try {
      final (result, count) = await (
        source.fetch(_page, id, name),
        source.count(id, name),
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
      LoggerUtil.instance.e(
        'Failed to search signed entities (positive=$isPositive): $e',
      );
      if (!mounted || seq != _searchSeq) return;
      setState(() {
        _loading = false;
        _selectedId = null;
        _userSelected = false;
      });
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shared.entityPicker.searchError(
          label: FoxyTexts.metadataMessage(source.errorLabel),
          reason: FoxyExceptions.describe(e),
        ),
      );
    }
  }

  void _switchSource(bool positive) {
    if (positive == _isPositive) return;
    _idController.clear();
    _nameController.clear();
    setState(() {
      _isPositive = positive;
      _source = positive ? widget.positiveSource : widget.negativeSource;
      _page = 1;
      _queryVersion++;
      _items = [];
      _total = 0;
      _selectedId = null;
      _userSelected = false;
    });
    _search();
  }
}
