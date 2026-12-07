import 'package:flutter/material.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy/app/theme/system_font.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Searchable dialog for choosing the application UI font family.
///
/// Returns [defaultOptionValue] (`''`) when the user selects the default font,
/// the exact [SystemFont.family] when an installed font is chosen, or `null`
/// when canceled.
class FontFamilyPickerDialog extends StatefulWidget {
  static const defaultOptionValue = '';
  static const defaultOptionLabel = '默认字体';
  static const previewSample = 'Foxy 界面预览 0123';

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
  }) {
    if (family == null || family.isEmpty) return defaultOptionLabel;
    final match = fonts.where((font) => font.family == family).firstOrNull;
    if (match != null) return match.displayName;
    return loading ? family : '$family（未安装）';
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

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (isDefault) {
      return label.toLowerCase().contains(q) ||
          '跟随系统'.contains(q) ||
          'default'.contains(q) ||
          'system'.contains(q);
    }
    return label.toLowerCase().contains(q) || value.toLowerCase().contains(q);
  }
}

class _FontFamilyPickerDialogState extends State<FontFamilyPickerDialog> {
  final _searchController = TextEditingController();
  final _selectionController = ShadRadioController<String>();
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
        title: '选择界面字体',
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
        ],
        child: FoxyDialog.loadingPanel(context, label: '正在读取系统字体'),
      );
    }

    return FoxyDialog(
      title: '选择界面字体',
      scrollable: false,
      actions: [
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
        spacing: FoxySpacing.sm,
        children: [
          FoxyDialog.filterBar(
            fields: [
              FoxyDialog.filterInput(
                controller: _searchController,
                autofocus: true,
                placeholder: '字体名称',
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
                pinnedRowCount: 1,
                queryVersion: _queryVersion,
                emptyText: '未找到匹配字体',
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
                    label: '字体名称',
                    width: 260,
                    cell: (_, row) => Text(
                      row.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  FoxyTableColumn.flex(
                    label: '效果预览',
                    cell: (_, row) => Text(
                      FontFamilyPickerDialog.previewSample,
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
  void dispose() {
    _searchController.dispose();
    _selectionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _allOptions = _buildOptions(widget.fonts);
    _rows = _allOptions;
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
        label: FontFamilyPickerDialog.defaultOptionLabel,
        previewFontFamily: FoxyTheme.defaultFontFamily,
        isDefault: true,
      ),
      if (current != null && current.isNotEmpty && !hasCurrentInInstalled)
        _FontFamilyOption(value: current, label: '$current（未安装）'),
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
      _rows = _allOptions.where((row) => row.matchesQuery(query)).toList();
      _queryVersion++;
    });
    if (!_hasSelection) _selectionController.value = null;
  }
}
