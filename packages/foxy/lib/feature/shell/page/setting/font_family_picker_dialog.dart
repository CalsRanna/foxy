import 'package:flutter/material.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Searchable dialog for choosing the application UI font family.
///
/// Returns [defaultOptionValue] (`''`) when the user selects the default font,
/// the exact [SystemFont.family] when an installed font is chosen, or `null`
/// when canceled.
class FontFamilyPickerDialog extends StatefulWidget {
  static const defaultOptionValue = '';
  static const defaultOptionLabel =
      FoxyConstMessages.metadataFontFamilyPickerDialogDefaultFont;
  static const previewSample =
      FoxyConstMessages.metadataFontFamilyPickerDialogPreviewSample;

  final String? initialValue;
  final List<SystemFont> fonts;
  final Future<List<SystemFont>> Function()? loadFonts;

  const FontFamilyPickerDialog({
    super.key,
    required this.initialValue,
    required this.fonts,
    this.loadFonts,
  });

  @override
  State<FontFamilyPickerDialog> createState() => _FontFamilyPickerDialogState();

  /// Returns the display label for the currently configured font [family].
  static String labelFor(
    String? family,
    List<SystemFont> fonts, {
    bool loading = false,
    required FoxyTexts texts,
  }) {
    if (family == null || family.isEmpty) {
      return texts.resolve(defaultOptionLabel);
    }
    final match = fonts.where((font) => font.family == family).firstOrNull;
    if (match != null) return match.displayName;
    return loading
        ? family
        : texts.shell.fontFamilyPickerDialog.installed(family);
  }
}

class _FontFamilyOption {
  final String value;
  final String label;
  final String? previewFontFamily;
  final bool isDefault;

  const _FontFamilyOption({
    required this.value,
    required this.label,
    this.previewFontFamily,
    this.isDefault = false,
  });

  bool matchesQuery(String query, FoxyTexts texts) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (isDefault) {
      return label.toLowerCase().contains(q) ||
          texts.shell.fontFamilyPickerDialog.system.toLowerCase().contains(q) ||
          'default'.contains(q) ||
          'system'.contains(q);
    }
    return label.toLowerCase().contains(q) || value.toLowerCase().contains(q);
  }
}

class _FontFamilyPickerDialogState extends State<FontFamilyPickerDialog> {
  final _searchController = TextEditingController();
  final _selectionController = ShadRadioController<String>();
  List<SystemFont>? _loadedFonts;
  late List<_FontFamilyOption> _allOptions;
  late List<_FontFamilyOption> _rows;
  var _loading = false;
  var _queryVersion = 0;

  bool get _hasSelection => _rows.any((row) => row.value == _selectedValue);

  String? get _selectedValue => _selectionController.value;

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return FoxyDialog(
        title: context.t.shell.fontFamilyPickerDialog.selectInterfaceFont,
        actions: [
          FoxyButton.outline(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.t.common.cancel),
          ),
        ],
        child: FoxyDialog.loadingPanel(
          context,
          label: context.t.shell.fontFamilyPickerDialog.readingSystemFonts,
        ),
      );
    }

    return FoxyDialog(
      title: context.t.shell.fontFamilyPickerDialog.selectInterfaceFont,
      scrollable: false,
      actions: [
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
                placeholder: context.t.shell.fontFamilyPickerDialog.fontName,
                onSubmitted: _doSearch,
              ),
            ],
            onSearch: _doSearch,
            onReset: _reset,
          ),
          Flexible(
            child: SizedBox(
              height: DialogUtil.listHeight(_allOptions.length),
              child: FoxyDataTable<_FontFamilyOption>(
                rows: _rows,
                queryVersion: _queryVersion,
                emptyText:
                    context.t.shell.fontFamilyPickerDialog.noMatchingFonts,
                keyOf: (row) => row.value,
                selectedKey: _selectedValue,
                onRowTap: (row) => _selectionController.value = row.value,
                onRowDoubleTap: (row) => Navigator.of(context).pop(row.value),
                columns: [
                  FoxyTableColumn.selection(
                    cell: (_, row) => ShadRadioGroup<String>(
                      controller: _selectionController,
                      items: [
                        ShadRadio<String>(
                          value: row.value,
                          radioPadding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ),
                  FoxyTableColumn.fixed(
                    label: context.t.shell.fontFamilyPickerDialog.fontName,
                    width: 260,
                    cell: (_, row) => Text(
                      row.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: context.t.shell.fontFamilyPickerDialog.preview,
                    cell: (_, row) => Text(
                      context.t.resolve(FontFamilyPickerDialog.previewSample),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: row.previewFontFamily,
                        fontFamilyFallback: row.previewFontFamily == null
                            ? null
                            : FoxyTheme.cjkFontFallback(),
                      ),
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
    _allOptions = _buildOptions(_loadedFonts ?? widget.fonts);
    final q = _searchController.text.trim().toLowerCase();
    _rows = q.isEmpty
        ? _allOptions
        : _allOptions.where((row) => row.matchesQuery(q, context.t)).toList();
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

    _selectionController.value =
        widget.initialValue ?? FontFamilyPickerDialog.defaultOptionValue;
    _selectionController.addListener(_onSelectionChanged);
    if (widget.loadFonts != null) {
      _loadFonts();
    }
  }

  List<_FontFamilyOption> _buildOptions(List<SystemFont> fonts) {
    final current = widget.initialValue;
    final hasCurrentInInstalled =
        current != null && fonts.any((font) => font.family == current);
    return [
      _FontFamilyOption(
        value: FontFamilyPickerDialog.defaultOptionValue,
        label: context.t.resolve(FontFamilyPickerDialog.defaultOptionLabel),
        previewFontFamily: FoxyTheme.defaultFontFamily,
        isDefault: true,
      ),
      if (current != null && current.isNotEmpty && !hasCurrentInInstalled)
        _FontFamilyOption(
          value: current,
          label: context.t.shell.fontFamilyPickerDialog.notInstalledCurrent(
            current,
          ),
        ),
      ...fonts.map(
        (font) => _FontFamilyOption(
          value: font.family,
          label: font.displayName,
          previewFontFamily: font.family,
        ),
      ),
    ];
  }

  void _confirm() {
    if (_hasSelection) {
      Navigator.of(context).pop(_selectedValue);
    }
  }

  void _doSearch() => _search(_searchController.text);

  Future<void> _loadFonts() async {
    setState(() => _loading = true);
    try {
      final loaded = await widget.loadFonts!();
      if (!mounted) return;
      setState(() {
        _loadedFonts = loaded;
        _allOptions = _buildOptions(loaded);
        _rows = _allOptions;
        _loading = false;
      });
    } catch (_) {
      // Leave the dialog usable with the default font if loading fails.
      if (mounted) setState(() => _loading = false);
    }
  }

  void _onSelectionChanged() => setState(() {});

  void _reset() {
    _searchController.clear();
    _search('');
  }

  void _search(String query) {
    setState(() {
      _rows = _allOptions
          .where((row) => row.matchesQuery(query, context.t))
          .toList();
      _queryVersion++;
    });
  }
}
